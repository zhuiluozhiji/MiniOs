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
#include <vma.h>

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



extern pgd_t swapper_pg_dir[]; // new added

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

    /* Lab2 Task2s */
    // 分配第一个内核进程（init 进程）的 task_struct
    struct task_struct *init_task = kmem_cache_alloc(task_cache);
    memset(init_task, 0, sizeof(struct task_struct)); // 至于 pid，se.run_time 等字段，已经被 memset() 处理。

    // 初始化各项字段
	init_task->stack = alloc_page(); // 独立栈 满足 16B 对齐 用于保存中断帧、寄存器等
	init_task->state = TASK_RUNNING;

    // [Task 1 修改点：设置 PGD]
    /* Lab4 Task1s */
    init_task->pgd = (pgd_t *)swapper_pg_dir;
    /* Lab4 Task1e */
    // [Lab4 Task 2 修改点：初始化栈指针]
    // 1. kernel_sp 指向内核栈顶 (栈从高地址向下增长，所以是 stack + PGSIZE)
    init_task->kernel_sp = (uint8_t *)init_task->stack + PGSIZE;
    // 2. 内核线程没有用户栈
    init_task->user_sp = 0;

	current = init_task;
	list_add(&init_task->list, &task_list);

	return;
	/* Lab2 Task2e */

<<<<<<< HEAD
=======
	/* Lab2 Task2 */
	/* Lab4 Task1 */
	/* Lab5 Task1 */
>>>>>>> upstream/lab5
}


void switch_to(struct task_struct *next)
{
	struct task_struct *prev = current;

	LOG_DEBUG("Switch to [PID = %" PRIu64 "]\n", next->pid);
	__switch_to(prev, next);
	LOG_DEBUG("Switch done\n");

}



//为新进程分配独立资源。通过判断 old 是否为 NULL，决定是共享全局页表（内核线程）还是调用 copy_pgd() 进行用户空间的深拷贝（用户进程）。
struct task_struct *copy_process(struct task_struct *old)
{
<<<<<<< HEAD
    // 1 申请 task_struct 空间
    struct task_struct *new_task = kmem_cache_alloc(task_cache);
    if (!new_task)
        return NULL;
    
    // [Lab4 Task 1/4 修改点：页表拷贝和错误处理]
    pgd_t *new_pgd = NULL;
    if (old == NULL) {
        // 如果 old == NULL，说明是第一个内核线程/“干净”线程，使用内核页表
        new_pgd = (pgd_t *)swapper_pg_dir;
        memset(new_task, 0, sizeof(struct task_struct));
    } else {
        // 深拷贝父进程的 task_struct 内容
        memcpy(new_task, old, sizeof(struct task_struct));
        
        // Lab 4 阶段：深拷贝页表（Task 1）
        new_pgd = copy_pgd(old->pgd);
        if (new_pgd == NULL) {
            // 拷贝失败，必须清理 new_task
            kmem_cache_free(task_cache, new_task);
            return NULL;
        }
    }
    
    // 3 为新进程分配独立内核栈
    new_task->stack = alloc_page();
    if (!new_task->stack) {
        // 如果栈分配失败，需要清理 new_task 和刚刚分配的页表
        if (new_pgd != (pgd_t *)swapper_pg_dir) {
            free_pgd(new_pgd);
        }
        kmem_cache_free(task_cache, new_task);
        return NULL;
    }
=======
	/* Lab2 Task3 */
	/* Lab4 Task1 */
	/* Lab5 Task1 */
>>>>>>> upstream/lab5

    // 设置新进程的 PGD
    new_task->pgd = new_pgd;

    // [Lab4 Task 2 修改点：维护栈指针]
    // 1. kernel_sp 始终指向自己的内核栈顶
    new_task->kernel_sp = (uint64_t *)new_task->stack + PGSIZE;
    // 2. user_sp：如果是 fork (拷贝 old)，memcpy 已经拷贝了 old->user_sp，这里无需额外操作
    // 如果是新创建的（old==NULL），memset 已经将其清零。

    //  生成唯一进程号
    new_task->pid = create_pid();

    //  初始化调度与状态信息
    new_task->state = TASK_RUNNING;
    new_task->se.runtime = TIME_SLICE;
    new_task->thread.sp = 0;
    new_task->thread.ra = 0;

    //  将进程挂入全局任务链表末尾
    list_add_tail(&new_task->list, &task_list);
    

    LOG_DEBUG("New task created [PID = %d]\n", new_task->pid);

    return new_task;
}




// 内核线程的退出
noreturn void do_exit(int exit_code)
{
<<<<<<< HEAD
    /* Lab2 Task4 */
	current->state = TASK_DEAD;
	(void)exit_code; // 避免编译警告
	schedule();
    __builtin_unreachable(); //   // 告诉编译器这之后的代码不会被执行（确保函数无返回）
=======
	LOG_DEBUG("Exit\n", current->pid);
	if (current->wait_comp) {
		complete(current->wait_comp);
	}

	/* Lab2 Task4 */

	(void)exit_code;

	PANIC("should not be here!\n");
	__builtin_unreachable();
>>>>>>> upstream/lab5
}

// 内核线程的销毁
void release_task(struct task_struct *task)
{
    int pid = task->pid;
    LOG_DEBUG("Release [PID = %" PRIu64 "]\n", pid);

    /* Lab2 Task4 */
    // 从全局任务链表中移除该进程节点
    list_del(&task->list);
	/* Lab2 Task4 */
<<<<<<< HEAD
=======
	/* Lab4 Task1 */
	/* Lab5 Task1 */
>>>>>>> upstream/lab5

	/* Lab4 Task1s */
    // [Task 1 修改点：释放 PGD]
    // 只有当 PGD 不为 NULL 且不指向内核全局页表时，才释放。
    if (task->pgd && task->pgd != (pgd_t *)swapper_pg_dir) {
        free_pgd(task->pgd);
        task->pgd = NULL;
    }
        free_pages(task->stack);
    
    /* Lab4 Task1e */ 

    // 释放该进程的内核栈内存 回收物理内存资源。
    free_pages(task->stack);

    // 回收 task_struct 结构体到 slab 缓存池
    kmem_cache_free(task_cache, task);

    LOG_DEBUG("Release [PID = %" PRIu64 "] Done\n", pid);
}

// 创建一个新的内核线程，并让它从 __kthread(fn, arg) 开始执行”的全部必要工作。
struct task_struct *kernel_thread(int (*fn)(void *), void *arg)
{
    // 创建一个新的内核线程任务结构体
    struct task_struct *task = copy_process(NULL);  // 返回的 task 是一个“干净”的内核线程任务结构体，等待进一步上下文设置。
    if (!task)
        return NULL;

<<<<<<< HEAD
    // 设置线程的初始上下文， 内核线程的“蹦床”函数，负责调用 fn(arg)。
    extern void __kthread(void); // 声明外部的 __kthread 启动函数
    /*
    switch_to() 恢复任务时，会把寄存器 ra 设为这个值,然后执行 ret,因此 CPU 会跳转到 __kthread 执行
    */
    // 声明外部符号，说明这个函数实现存在于别的地方，内核调度会把线程“跳转”到这里开始运行。

    // 配置线程上下文寄存器
    task->thread.ra = (uint64_t)__kthread;      // 返回地址设为 __kthread
    // 约定 s0 和 s1 是保存调用者寄存器 __kthread 函数内部会取出这两个寄存器的值，调用 fn(arg)。
    task->thread.s[0] = (uint64_t)fn;           // s0 传递线程函数指针
    task->thread.s[1] = (uint64_t)arg;          // s1 传递参数
    task->thread.sp = (uint64_t)task->stack + PGSIZE; // 栈顶,线程栈顶设置为分配的内核栈页的顶端（假设栈向下增长），使得线程有自己的独立内核栈空间。
    // 设置栈顶地址.内核栈是 1 页（4KB）：,栈顶设为最高地址，栈向下生长。
    return task;
=======
	/* Lab2 Task3 */

	LOG_INFO("created [pid = %" PRIu64 ", fn = %p, arg = %p, task = %p]\n",
		 new_task->pid, fn, arg, (void *)new_task);
	return new_task;
>>>>>>> upstream/lab5
}



struct task_struct *user_mode_thread(void *file)
{
	// 调用 copy_process() 从当前进程拷贝一个新进程
	struct task_struct *tsk_new = copy_process(current);
    //调用 load_elf_binary() 加载用户态程序到新进程的内存空间
	load_elf_binary(file, tsk_new);

<<<<<<< HEAD
	tsk_new->thread.ra = (uint64_t)ret_from_trap;  
    //在调度器调用 __switch_to 时，执行 ret 指令后，程序流会直接跳转到 ret_from_trap 汇编代码，
    // 而不是像内核线程那样跳转到 __kthread。
    
	tsk_new->thread.sp = (uint64_t)task_pt_regs(tsk_new);
    //该宏指向 tsk_new 内核栈顶部事先构造好的 struct pt_regs 结构体。
    // ret_from_trap 汇编代码会以这个地址为起点，恢复所有通用寄存器和 CSR 的值。
	return tsk_new;
}
=======
	LOG_INFO("user process created [pid = %" PRIu64 "]\n", new_task->pid);
	return new_task;
}
>>>>>>> upstream/lab5
