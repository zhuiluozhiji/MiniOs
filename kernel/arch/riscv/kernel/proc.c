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

extern pgd_t swapper_pg_dir[]; 
extern pgd_t *copy_pgd(pgd_t *old_pgd);
extern void free_pgd(pgd_t *pgtbl);
// Lab5: 引入 VMA 相关函数声明
extern void copy_vma(struct mm_struct *to, struct mm_struct *from);
extern void free_vma(struct mm_struct *mm);
extern int load_elf_binary(void *file, struct task_struct *task);

int create_pid(void)
{
    return pm_nr_tasks++;
}

// 实现初始化第一个内核进程（init 进程）的功能
void task_init(void)
{
    task_cache =
        kmem_cache_create("task_struct", sizeof(struct task_struct));

    /* Lab2 Task2s */
    struct task_struct *init_task = kmem_cache_alloc(task_cache);
    memset(init_task, 0, sizeof(struct task_struct));

    init_task->stack = alloc_page();
    init_task->state = TASK_RUNNING;

    /* Lab5 Task1: 初始化 mm_struct */
    // 1. 初始化 VMA 链表头
    INIT_LIST_HEAD(&init_task->mm.mmap);
    // 2. 设置 PGD (从 task->pgd 移到了 task->mm.pgd)
    init_task->mm.pgd = (pgd_t *)swapper_pg_dir;

    /* Lab4 Task 2: 初始化栈指针 */
    init_task->kernel_sp = (uint64_t)init_task->stack + PGSIZE;
    init_task->user_sp = 0;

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
    struct task_struct *new_task = kmem_cache_alloc(task_cache);
    if (!new_task) return NULL;

    // 复制当前进程的数据结构
    if (old == NULL) {
        memset(new_task, 0, sizeof(struct task_struct));
    } else {
        memcpy(new_task, old, sizeof(struct task_struct));
    }

    // 分配新的内核栈
    new_task->stack = alloc_page();
    if (!new_task->stack) {
        kmem_cache_free(task_cache, new_task);
        return NULL;
    }

    new_task->pid = create_pid();

    new_task->state = TASK_RUNNING;
    new_task->se.runtime = TIME_SLICE;
    new_task->thread.ra = 0;
    new_task->thread.sp = 0;

    /* Lab5 Task 1: 初始化新进程的 mm_struct */
    INIT_LIST_HEAD(&new_task->mm.mmap); // 初始化新进程的 VMA 链表

    if (old == NULL) {
        // 内核线程：共享内核页表，没有 VMA
        new_task->mm.pgd = (pgd_t *)swapper_pg_dir;
        new_task->user_sp = 0;
    } else {
        // 用户进程/子进程
        new_task->user_sp = old->user_sp;

        // 页表拷贝逻辑 (修改为访问 mm.pgd)
        if (old->mm.pgd == (pgd_t *)swapper_pg_dir) {
            new_task->mm.pgd = old->mm.pgd;
        } else {
            new_task->mm.pgd = copy_pgd(old->mm.pgd);
            if (!new_task->mm.pgd) {
                free_pages(new_task->stack);
                kmem_cache_free(task_cache, new_task);
                return NULL;
            }
        }

        // VMA 拷贝 (Lab5 新增)
        // 复制父进程的 VMA 信息到新进程
        copy_vma(&new_task->mm, &old->mm);
    }

    // 初始化 kernel_sp
    new_task->kernel_sp = (uint64_t)new_task->stack + PGSIZE;

    list_add_tail(&new_task->list, &task_list);

    LOG_DEBUG("new task added: [PID = %" PRIu64 "]\n", new_task->pid);
    return new_task;
}

noreturn void do_exit(int exit_code)
{
    current->state = TASK_DEAD;
    (void)exit_code;
    schedule();
    __builtin_unreachable();
    
    // 注意：Lab5 文档提到的 Completion 机制可能需要在 struct task_struct 定义和这里体现
    // 但此处仅展示 Task1 相关修改
    /*
    if (current->wait_comp) {
        complete(current->wait_comp);
    }
    */
    
    PANIC("should not be here!\n");
    __builtin_unreachable();
}

void release_task(struct task_struct *task)
{
    int pid = task->pid;
    LOG_DEBUG("Release [PID = %" PRIu64 "]\n", pid);

    list_del(&task->list);

    /* Lab5 Task1: 释放资源 */
    
    // 1. 释放 VMA 链表
    free_vma(&task->mm);

    // 2. 释放页表 (修改为访问 mm.pgd)
    if (task->mm.pgd && task->mm.pgd != (pgd_t *)swapper_pg_dir) {
        free_pgd(task->mm.pgd);
        task->mm.pgd = NULL;
    }

    free_pages(task->stack);
    kmem_cache_free(task_cache, task);

    LOG_DEBUG("Release [PID = %" PRIu64 "] Done\n", pid);
}

struct task_struct *kernel_thread(int (*fn)(void *), void *arg)
{
    struct task_struct *task = copy_process(NULL);
    if (!task) return NULL;

    extern void __kthread(void);
    task->thread.ra = (uint64_t)__kthread;
    task->thread.s[0] = (uint64_t)fn;
    task->thread.s[1] = (uint64_t)arg;
    task->thread.sp = (uint64_t)task->stack + PGSIZE;
    
    return task;
}

struct task_struct *user_mode_thread(void *file)
{
    struct task_struct *tsk_new = copy_process(current);
    if (!tsk_new) return NULL;

    load_elf_binary(file, tsk_new);

    tsk_new->thread.ra = (uint64_t)ret_from_trap; 
    tsk_new->thread.sp = (uint64_t)task_pt_regs(tsk_new);
    
    return tsk_new;
}