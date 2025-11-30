#include <binfmts.h>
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
#include <vm.h>

#ifndef __MAX
#define __MAX(a, b)                 \
	({                          \
		typeof(a) _a = (a); \
		typeof(b) _b = (b); \
		_a > _b ? _a : _b;  \
	})
#endif

// 外部符号
extern char _sstack[], _estack[], _sramdisk[];
void __switch_to(struct task_struct *prev, struct task_struct *next);
void ret_from_trap(void);
// 全局变量
LIST_HEAD(task_list);
// 本地变量
static struct kmem_cache *task_cache;

static unsigned pm_nr_tasks = 1;

int create_pid(void)
{
	return pm_nr_tasks++;
}

// 实现初始化第一个内核进程（init 进程）的功能
void task_init(void)
{
    task_cache =
        kmem_cache_create("task_struct", sizeof(struct task_struct));
// 创建 task_struct 的 slab 缓存: 每次创建新任务，就用这个缓存来分配 task_struct

<<<<<<< HEAD
    /* Lab2 Task2 */
    // 分配第一个内核进程（init 进程）的 task_struct
    struct task_struct *init_task = kmem_cache_alloc(task_cache);
    memset(init_task, 0, sizeof(struct task_struct)); // 至于 pid，se.run_time 等字段，已经被 memset() 处理。

    // 初始化各项字段
	init_task->stack = alloc_page(); // 独立栈 满足 16B 对齐 用于保存中断帧、寄存器等
	init_task->state = TASK_RUNNING;

	current = init_task;
	list_add(&init_task->list, &task_list);

	return;
=======
	/* Lab2 Task2 */
	/* Lab4 Task1 */
>>>>>>> upstream/lab4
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
<<<<<<< HEAD
    // 1 申请 task_struct 空间
    struct task_struct *new_task = kmem_cache_alloc(task_cache);
    if (!new_task)
        return NULL;
=======
	/* Lab2 Task3 */
	/* Lab4 Task1 */
>>>>>>> upstream/lab4

    if (old == NULL) { // 主要是kernel_thread只用到了为0的情况
    memset(new_task, 0, sizeof(struct task_struct)); // 在这里允许 new_task 变成全 0 的任务
    } else {
    memcpy(new_task, old, sizeof(struct task_struct));
    }

// 3 为新进程分配独立内核栈
    new_task->stack = alloc_page();
    // if (!new_task->stack) {
    //     kmem_cache_free(task_cache, new_task);
    //     return NULL;
    // }

    //  生成唯一进程号
    new_task->pid = create_pid();

    //  初始化调度与状态信息
    new_task->state = TASK_RUNNING;      // 设置为就绪态
    new_task->se.runtime = TIME_SLICE;   // 分配一个时间片
    new_task->thread.sp = 0;             // 清空线程上下文寄存器信息
    new_task->thread.ra = 0;            // 寄存器这两行似乎不需要

    //  将进程挂入全局任务链表末尾
    list_add_tail(&new_task->list, &task_list); // 把新的进程也加入进程链表。

    LOG_DEBUG("New task created [PID = %d]\n", new_task->pid);

    return new_task;
}




// 内核线程的退出
noreturn void do_exit(int exit_code)
{
    /* Lab2 Task4 */
	current->state = TASK_DEAD;
	(void)exit_code; // 避免编译警告
	schedule();
    __builtin_unreachable(); //   // 告诉编译器这之后的代码不会被执行（确保函数无返回）
}

// 内核线程的销毁
void release_task(struct task_struct *task)
{
    int pid = task->pid;
    LOG_DEBUG("Release [PID = %" PRIu64 "]\n", pid);

<<<<<<< HEAD
    /* Lab2 Task4 */
    // 从全局任务链表中移除该进程节点
    list_del(&task->list);
=======
	/* Lab2 Task4 */
	/* Lab4 Task1 */
>>>>>>> upstream/lab4

    // 释放该进程的内核栈内存 回收物理内存资源。
    free_pages(task->stack);

    // 回收 task_struct 结构体到 slab 缓存池
    kmem_cache_free(task_cache, task);

    LOG_DEBUG("Release [PID = %" PRIu64 "] Done\n", pid);
}

// 创建一个新的内核线程，并让它从 __kthread(fn, arg) 开始执行”的全部必要工作。
struct task_struct *kernel_thread(int (*fn)(void *), void *arg)
{
<<<<<<< HEAD
    // 创建一个新的内核线程任务结构体
    struct task_struct *task = copy_process(NULL);  // 返回的 task 是一个“干净”的内核线程任务结构体，等待进一步上下文设置。
    if (!task)
        return NULL;

    // 设置线程的初始上下文， 内核线程的“蹦床”函数，负责调用 fn(arg)。
    extern void __kthread(void); // 声明外部的 __kthread 启动函数
    /*
    switch_to() 恢复任务时，会把寄存器 ra 设为这个值,然后执行 ret,因此 CPU 会跳转到 __kthread 执行
    */
    // 声明外部符号，说明这个函数实现存在于别的地方，内核调度会把线程“跳转”到这里开始运行。
=======
	struct task_struct *new_task = copy_process(current);

	/* Lab2 Task3 */
	return new_task;
}

struct task_struct *user_mode_thread(void *file)
{
	/* Lab4 Task4 */
	struct task_struct *new_task = copy_process(current);
>>>>>>> upstream/lab4

    // 配置线程上下文寄存器
    task->thread.ra = (uint64_t)__kthread;      // 返回地址设为 __kthread
    // 约定 s0 和 s1 是保存调用者寄存器 __kthread 函数内部会取出这两个寄存器的值，调用 fn(arg)。
    task->thread.s[0] = (uint64_t)fn;           // s0 传递线程函数指针
    task->thread.s[1] = (uint64_t)arg;          // s1 传递参数
    task->thread.sp = (uint64_t)task->stack + PGSIZE; // 栈顶,线程栈顶设置为分配的内核栈页的顶端（假设栈向下增长），使得线程有自己的独立内核栈空间。
    // 设置栈顶地址.内核栈是 1 页（4KB）：,栈顶设为最高地址，栈向下生长。
    return task;
}
