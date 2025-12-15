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

int create_pid(void)
{
	return pm_nr_tasks++;
}



void task_init(void)
{
	task_cache =
		kmem_cache_create("task_struct", sizeof(struct task_struct));

    struct task_struct *init_task = kmem_cache_alloc(task_cache);


    void *stack = alloc_page();
    memset(stack, 0, PGSIZE);  // 清零栈页

    init_task->pid = 0;
    init_task->state = TASK_RUNNING;
    init_task->stack = stack; // 不使用 _sbss
    memset(&init_task->se, 0, sizeof(struct sched_entity));
    init_task->wait_comp = NULL;

    memset(&init_task->thread, 0, sizeof(struct thread_struct));
    /* 让 thread.sp 指向 pt_regs 基址（stack + PGSIZE - PT_SIZE_ON_STACK）,
       这样在切换到该进程时，entry.S 中的恢复代码能按偏移正确读取 sepc 等字段 */
    init_task->thread.sp = (uint64_t)stack + PGSIZE - PT_SIZE_ON_STACK;
    init_task->kernel_sp = (void *)((uint64_t)stack + PGSIZE);
    init_task->thread.ra = 0;
    memset(init_task->thread.s, 0, sizeof(init_task->thread.s));

    INIT_LIST_HEAD(&task_list);            // 全局任务链表
    INIT_LIST_HEAD(&init_task->list);      // init_task 链表节点
    list_add_tail(&init_task->list, &task_list);

    current = init_task;

    /* Lab4 Task1 */
    /* 设置 init 进程使用内核全局页表（swapper_pg_dir） */
    init_task->mm.pgd = (pgd_t *)swapper_pg_dir;
    INIT_LIST_HEAD(&init_task->mm.mmap);

    /* 初始化进程的 Trap 上下文（pt_regs）区域，确保 user_sp/kernel_sp 被清零 */

        extern void start_kernel(void);
        struct pt_regs *regs = task_pt_regs(init_task);
        memset(regs, 0, sizeof(*regs));
        /* 内核初始进程没有用户栈，user-sp 保持 0；kernel_sp 由 thread.sp 提供 */
        /* 为了确保若 init_task 被调度其 sepc 为合法地址，设置为 start_kernel */
        regs->sp = init_task->thread.sp;
        regs->sepc = (uint64_t)start_kernel;
        regs->sstatus = SSTATUS_SPP | SSTATUS_SPIE;


    printk("Init process created [PID = %ld, stack=%p]\n", init_task->pid, stack);

	
}

void switch_to(struct task_struct *next)
{
    struct task_struct *prev = current;

    LOG_DEBUG("Switch to [PID = %" PRIu64 "]\n", next->pid);
    __switch_to(prev, next);

    /* 更新 current */
    /* current = next; */
}
struct task_struct *copy_process(struct task_struct *old)
{
	/* Lab2 Task3 */
    struct task_struct *new_task = kmem_cache_alloc(task_cache);
    if (!new_task) {
            LOG_ERR("kmem_cache_alloc FAILED\n");
            return NULL;
    }
    if (old != NULL) {
        memcpy(new_task, old, sizeof(struct task_struct));
    } else {
        memset(new_task, 0, sizeof(struct task_struct)); // 初始化所有字段
    }
    new_task->wait_comp = NULL;

    INIT_LIST_HEAD(&new_task->list);
    INIT_LIST_HEAD(&new_task->mm.mmap);


    int pid = create_pid();  // 为新进程创建一个 PID
    if (pid < 0) 
        goto free_task;


    /* 分配并初始化内核栈（kernel_sp）和 Trap 上下文区 */
    void *stk = alloc_page();
    if (!stk)
        goto free_task;
    memset(stk, 0, PGSIZE);
    new_task->stack = stk;
    /* 同上：thread.sp 指向 pt_regs 基址 */
    new_task->thread.sp = (uint64_t)stk + PGSIZE - PT_SIZE_ON_STACK;
    new_task->kernel_sp = (void *)((uint64_t)stk + PGSIZE);
    new_task->thread.ra = (uint64_t)ret_from_trap;

    new_task->pid = pid;
    new_task->state = TASK_RUNNING;
    new_task->se.sum_exec_runtime = 0;
    new_task->se.runtime = TIME_SLICE; // 设置新进程的时间片、执行时间和状态


    /* Lab4 Task1 */
    /* 复制或共享页表：
     * - 如果 old 有自己的 pgd（非内核全局页表），做深拷贝；
     * - 否则直接指向内核全局页表 swapper_pg_dir。
     */
    if (old && old->mm.pgd && old->mm.pgd != (pgd_t *)swapper_pg_dir) {
        new_task->mm.pgd = copy_pgd(old->mm.pgd);
        if (!new_task->mm.pgd)
            goto free_stack;
        copy_vma(&new_task->mm, &old->mm);
    } else {
        new_task->mm.pgd = (pgd_t *)swapper_pg_dir;
    }
    /* 复制 Trap 上下文（包括 user_sp/kernel_sp），若 old 为 NULL 则清零 */
    {
        struct pt_regs *nregs = task_pt_regs(new_task);
        if (old) {
            struct pt_regs *oregs = task_pt_regs(old);
            memcpy(nregs, oregs, sizeof(*nregs));
        } else {
            memset(nregs, 0, sizeof(*nregs));
        }
        /* 保证内核栈指针同步到上下文（若需要）*/
        /* 内核实际使用的 kernel_sp 存在 thread.sp，pt_regs 中的字段已复制/初始化 */
    }
    list_add_tail(&new_task->list, &task_list); // 将新进程添加到任务列表中

    return new_task;

free_stack:
    free_pages(stk);
free_task:
    kmem_cache_free(task_cache, new_task);
    return NULL;
	
}

noreturn void do_exit(int exit_code)
{
	LOG_DEBUG("Exit\n", current->pid);
	if (current->wait_comp) {
		complete(current->wait_comp);
	}

	/* Lab2 Task4 */

    LOG_DEBUG("Exit\n", current->pid);
    current->state = TASK_DEAD;
    (void)exit_code;
    LOG_DEBUG("Exit Done\n", current->pid);

    // 释放当前进程占用的资源 (例如，内存，文件等)  目前先不释放，在release_task中释放

    // 调度其他进程执行
    schedule();

	PANIC("should not be here!\n");
	__builtin_unreachable();
}

void release_task(struct task_struct *task)
{
	int pid = task->pid;
	LOG_DEBUG("Release [PID = %" PRIu64 "]\n", pid);

	/* Lab2 Task4 */
    list_del(&task->list);
    if (task->stack) {
            free_pages(task->stack);
            task->stack = NULL;
    }
    free_vma(&task->mm);
    /* 释放用户进程的页表：如果不是指向内核全局页表则释放 */
    if (task->mm.pgd && task->mm.pgd != (pgd_t *)swapper_pg_dir) {
        free_pgd(task->mm.pgd);
        task->mm.pgd = NULL;
    }
    kmem_cache_free(task_cache, task);
	/* Lab4 Task1 */
	/* Lab5 Task1 */

	LOG_DEBUG("Release [PID = %" PRIu64 "] Done\n", pid);
}

struct task_struct *kernel_thread(int (*fn)(void *), void *arg)
{
	struct task_struct *new_task = copy_process(current);

	/* Lab2 Task3 */
    if (!new_task) {
            return NULL;
    }

    LOG_INFO("created [pid = %" PRIu64 ", fn = %p, arg = %p, task = %p]\n",
         new_task->pid, fn, arg, (void *)new_task);
    new_task->thread.s[0] = (uint64_t)fn;
    new_task->thread.s[1] = (uint64_t)arg;
    new_task->thread.ra = (uint64_t)__kthread;
	return new_task;
}

struct task_struct *user_mode_thread(void *file)
{
	/* Lab4 Task4 */
	struct task_struct *new_task = copy_process(current);
	if (!new_task)
		return NULL;

    if (new_task->mm.pgd == (pgd_t *)swapper_pg_dir) {
        pgd_t *user_pgd = copy_pgd((pgd_t *)swapper_pg_dir);
        if (!user_pgd) {
            release_task(new_task);
            return NULL;
        }
        new_task->mm.pgd = user_pgd;
        INIT_LIST_HEAD(&new_task->mm.mmap);
    }

	/* 加载 ELF 二进制文件到新进程的地址空间，并设置 Trap 上下文 */
	if (load_elf_binary(file, new_task) != 0) {
		release_task(new_task);
		return NULL;
	}

	/* 
	 * copy_process() 已将 thread.ra 设置为 ret_from_trap，
	 * thread.sp 设置为指向 pt_regs。
	 * load_elf_binary() -> start_thread() 已初始化 pt_regs。
	 */

	LOG_INFO("user process created [pid = %" PRIu64 "]\n", new_task->pid);
	return new_task;
}
