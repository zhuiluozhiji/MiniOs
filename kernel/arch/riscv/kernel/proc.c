#include <sched.h>
#include <stdnoreturn.h>
#include <mm.h>
#include <proc.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <printk.h>
#include <sbi.h>
#include <private_kdefs.h>
#include <time.h>
#include <list.h>
#include <cache.h>
#include <log.h>
#include <csr.h>
#include <kthread.h>

#ifndef __MAX
#define __MAX(a, b)                 \
	({                          \
		typeof(a) _a = (a); \
		typeof(b) _b = (b); \
		_a > _b ? _a : _b;  \
	})
#endif

// 外部符号
extern char _sbss[]; /* kernel stack bottom */
void __switch_to(struct task_struct *prev, struct task_struct *next);
// 全局变量
LIST_HEAD(task_list);
struct task_struct *idle_task;
// 本地变量
static struct kmem_cache *task_cache;

static unsigned pm_nr_tasks = 1;

int create_pid(void)
{
	return pm_nr_tasks++;
}

void task_init(void)
{
    task_cache =
        kmem_cache_create("task_struct", sizeof(struct task_struct));

    /* Lab2 Task2 */
    // 分配第一个内核进程（init 进程）的 task_struct
    struct task_struct *init_task = kmem_cache_alloc(task_cache);
    memset(init_task, 0, sizeof(struct task_struct));

    // 初始化各项字段
	init_task->stack = alloc_page();
	init_task->state = TASK_RUNNING;


	current = init_task;
	list_add(&init_task->list, &task_list);

	return;
}


void switch_to(struct task_struct *next)
{
	struct task_struct *prev = current;

	LOG_DEBUG("Switch to [PID = %" PRIu64 "]\n", next->pid);
	__switch_to(prev, next);
	LOG_DEBUG("Switch done\n");

}

struct task_struct *copy_process(struct task_struct *old)
{
    // 1️⃣ 申请 task_struct 空间
    struct task_struct *new_task = kmem_cache_alloc(task_cache);
    if (!new_task)
        return NULL;

    // 2️⃣ 初始化结构体
    if (old == NULL) {
        // 创建新进程（如 init 或内核线程）
        memset(new_task, 0, sizeof(struct task_struct));
    } else {
        // 复制父进程的任务信息
        memcpy(new_task, old, sizeof(struct task_struct));
    }

    // 3️⃣ 为新进程分配独立内核栈
    new_task->stack = alloc_page();
    if (!new_task->stack) {
        kmem_cache_free(task_cache, new_task);
        return NULL;
    }

    // 4️⃣ 生成唯一进程号
    new_task->pid = create_pid();

    // 5️⃣ 初始化调度与状态信息
    new_task->state = TASK_RUNNING;      // 设置为就绪态
    new_task->se.runtime = TIME_SLICE;   // 分配一个时间片
    new_task->thread.sp = 0;             // 清空线程上下文寄存器信息
    new_task->thread.ra = 0;

    // 6️⃣ 将进程挂入全局任务链表末尾
    list_add_tail(&new_task->list, &task_list);

    LOG_DEBUG("New task created [PID = %d]\n", new_task->pid);

    return new_task;
}



noreturn void do_exit(int exit_code)
{
    /* Lab2 Task4 */
	current->state = TASK_DEAD;
	(void)exit_code;
	schedule();
    __builtin_unreachable();
}

void release_task(struct task_struct *task)
{
    int pid = task->pid;
    LOG_DEBUG("Release [PID = %" PRIu64 "]\n", pid);

    /* Lab2 Task4 */
    // 从全局任务链表中移除该进程节点
    list_del(&task->list);

    // 释放该进程的内核栈内存
    free_pages(task->stack);

    // 回收 task_struct 结构体到 slab 缓存池
    kmem_cache_free(task_cache, task);

    LOG_DEBUG("Release [PID = %" PRIu64 "] Done\n", pid);
}

struct task_struct *kernel_thread(int (*fn)(void *), void *arg)
{
    // 创建一个新的内核线程任务结构体
    struct task_struct *task = copy_process(NULL);
    if (!task)
        return NULL;

    // 设置线程的初始上下文，使其启动后会调用 __kthread(fn, arg)
    extern void __kthread(void); // 声明外部的 __kthread 启动函数

    // 配置线程上下文寄存器
    task->thread.ra = (uint64_t)__kthread;      // 返回地址设为 __kthread
    task->thread.s[0] = (uint64_t)fn;           // s0 传递线程函数指针
    task->thread.s[1] = (uint64_t)arg;          // s1 传递参数
    task->thread.sp = (uint64_t)task->stack + PGSIZE; // 栈顶

    return task;
}
