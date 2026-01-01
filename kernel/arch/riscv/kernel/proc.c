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
#include <fs.h>


extern char _sstack[], _estack[], _sramdisk[];
void __switch_to(struct task_struct *prev, struct task_struct *next);
void ret_from_trap(void);

LIST_HEAD(task_list);
static struct kmem_cache *task_cache;
static unsigned pm_nr_tasks = 1;

extern pgd_t swapper_pg_dir[]; 
extern pgd_t *copy_pgd(pgd_t *old_pgd);
extern void free_pgd(pgd_t *pgtbl);
extern void copy_vma(struct mm_struct *to, struct mm_struct *from);
extern void free_vma(struct mm_struct *mm);
// 确保声明了修改后的 load_elf_binary
extern int load_elf_binary(const char *path, struct task_struct *task);

int create_pid(void)
{
    return pm_nr_tasks++;
}

void task_init(void)
{
    task_cache = kmem_cache_create("task_struct", sizeof(struct task_struct));

    struct task_struct *init_task = kmem_cache_alloc(task_cache);
    memset(init_task, 0, sizeof(struct task_struct));

    init_task->stack = alloc_page();
    init_task->state = TASK_RUNNING;

    // Task 1 ：设置 PGD
    /* Lab4 Task1s */
    /* pgd 移动到了 mm 结构体中，且需要初始化 mmap 链表 */
    init_task->mm.pgd = (pgd_t *)swapper_pg_dir;
    INIT_LIST_HEAD(&init_task->mm.mmap);
    //初始化 VMA 链表：调用 INIT_LIST_HEAD(&init_task->mm.mmap) 
    // 来初始化该进程的虚拟内存区域链表，确保它是一个空的循环链表。


// 1. kernel_sp 指向内核栈顶 (栈从高地址向下增长，所以是 stack + PGSIZE)
    /* [修改] 增加 (void *) 和 (uint64_t) 转换，修复编译错误 */
    init_task->kernel_sp = (void *)((uint64_t)init_task->stack + PGSIZE);
// 2. 内核线程没有用户栈
    init_task->user_sp = 0;

    current = init_task;
    list_add(&init_task->list, &task_list);

	/* Bonus A */
    // 初始化 init_task 的文件描述符表（创建 0, 1, 2）
    file_init(&init_task->files);
    // 初始化子进程退出完成量
    init_completion(&init_task->child_exit_comp);
}

void switch_to(struct task_struct *next)
{
    struct task_struct *prev = current;
    __switch_to(prev, next);
}

// 进程复制（Fork）
struct task_struct *copy_process(struct task_struct *cntxt)
{
    /* 尝试从缓存池中分配一个新的进程控制块 */
    struct task_struct *p = kmem_cache_alloc(task_cache);
    if (!p) {
        LOG_ERR("Failed to allocate memory for new task\n");
        return NULL;
    }

    
	/* Bonus A */

    /* * 初始化进程上下文：
     * 如果存在父进程(cntxt)，则继承其状态；
     * 否则(如创建首个内核线程时)，清空结构体。
     */
    if (cntxt) {
        memcpy(p, cntxt, sizeof(*p));
        /* Bonus A */
        // 关键：memcpy 后 p->files 里的链表头是指向 cntxt 的，必须重新初始化并深拷贝
        copy_files(&p->files, &cntxt->files);
    } else {
        memset(p, 0, sizeof(*p));
        /* Bonus A */
        // 如果没有父进程上下文，初始化空的 fd_list (通常只有 init_task 会走到这之前的逻辑)
        INIT_LIST_HEAD(&p->files.fd_list);
    }

    /* 重置特定的链表节点和指针，避免野指针 */
    p->wait_comp = NULL;
    INIT_LIST_HEAD(&p->list);
    INIT_LIST_HEAD(&p->mm.mmap); // 链表初始化：为新进程 p 初始化其自身的 VMA 链表头

    /* 获取一个新的进程ID */
    p->pid = create_pid();
    if ((int)p->pid < 0) {
        goto err_release_task;
    }

    /* 分配一页物理内存作为内核栈 */
    void *kstack = alloc_page();
    if (!kstack) {
        goto err_release_task;
    }
    // 栈空间必须清零，防止残留数据影响
    memset(kstack, 0, PGSIZE);
    p->stack = kstack;

    /* * 设置内核栈布局：
     * thread.sp 指向栈顶预留给 pt_regs 的位置（上下文切换时恢复寄存器用）
     * kernel_sp 指向内核栈的物理顶端（Trap 处理时使用）
     */
    uint64_t stack_top = (uint64_t)kstack + PGSIZE;
    p->thread.sp = stack_top - PT_SIZE_ON_STACK;
    p->kernel_sp = (void *)stack_top;
    p->thread.ra = (uint64_t)ret_from_trap; // 设置返回地址为中断返回入口

    /* 初始化调度相关的统计信息 */
    p->se.runtime = TIME_SLICE;
    p->se.sum_exec_runtime = 0;
    
    p->state = TASK_RUNNING;
    
    

    /* * 内存管理 (Memory Management) 处理：
     * 判断父进程是否拥有独立的用户态页表。
     */
     // 判断父进程是否拥有自己的“用户态地址空间”。
    pgd_t *parent_pgd = (cntxt) ? cntxt->mm.pgd : NULL;

    // 如果父进程的页表指针 pgd 不等于全局内核页表 swapper_pg_dir，则说明它是一个用户进程。
    // 如果是创建首个内核线程，cntxt 为空，则不会进入用户进程的处理分支。
    bool has_user_pgd = (parent_pgd && parent_pgd != (pgd_t *)swapper_pg_dir);

    if (has_user_pgd) {// 说明父进程是一个用户态程序，子进程需要继承其完整的地址空间：
        /* 如果父进程有独立页表，执行深拷贝 */
        p->mm.pgd = copy_pgd(parent_pgd);
        if (!p->mm.pgd) {
            goto err_free_stack;
        }
        /* 同时复制虚拟内存区域 (VMA) 链表 */
        copy_vma(&p->mm, &cntxt->mm);
    } else {
        /* 如果是内核线程，直接共享内核全局页表 */
        p->mm.pgd = (pgd_t *)swapper_pg_dir;
    }

    /* * 设置 Trap 上下文 (pt_regs)：
     * 位于内核栈顶端，用于保存用户态寄存器状态。
     */
    struct pt_regs *child_regs = task_pt_regs(p);
    if (cntxt) {
        /* 复制父进程的寄存器状态 */
        struct pt_regs *parent_regs = task_pt_regs(cntxt);
        *child_regs = *parent_regs; // 结构体复制
    } else {
        /* 初始进程无父进程，上下文全零 */
        memset(child_regs, 0, sizeof(*child_regs));
    }

    /* 将新进程加入全局任务调度链表 */
    list_add_tail(&p->list, &task_list);

    return p;

err_free_stack:
    free_pages(kstack);
err_release_task:
    kmem_cache_free(task_cache, p);
    return NULL;
}

noreturn void do_exit(int exit_code)
{
    // [Task 3 新增] 1. 保存退出码 (文档要求：将退出码存储在 exit_code 字段中)
    current->exit_code = exit_code;

    // [保留原有逻辑] Lab5 / Lab2 Task4
    if (current->wait_comp) {
        complete(current->wait_comp);
    }

    // [Task 3 新增] 2. 唤醒父进程 (文档要求：通过 complete() 唤醒等待的父进程)
    // 对应 sys_wait 中的 wait_for_completion(&current->child_exit_comp)
    if (current->parent) {
        complete(&current->parent->child_exit_comp);
    }

    /* Lab2 Task4 */
    current->state = TASK_DEAD;
    
    // (void)exit_code; // 这行可以去掉了，因为 exit_code 已经赋值给了 current->exit_code

    // 实现进程调度
    schedule();
    PANIC("should not be here!\n");
    __builtin_unreachable();
}

// 增加了回收内存管理元数据的逻辑：
void release_task(struct task_struct *task)
{

    int pid = task->pid;
    LOG_DEBUG("Release [PID = %" PRIu64 "]\n", pid);
    list_del(&task->list);

	/* Bonus A */
    free_files(&task->files);

    // Lab5: 释放 VMA
    free_vma(&task->mm);//该函数会遍历并销毁链表中的所有 vm_area_struct 实例，释放 Slab 缓存。


    //释放页表：
// 检查 task->mm.pgd 是否存在且是否为独立的用户页表。
// 调用 free_pgd(task->mm.pgd) 递归释放多级页表所占用的物理页，并将指针置为 NULL。
    
// Lab5: 释放页表 (访问 mm.pgd)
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

// [修改] 参数类型变更为 const char *path
struct task_struct *user_mode_thread(const char *path)
{
    struct task_struct *tsk_new = copy_process(current);
    if (!tsk_new) return NULL;

    // [修改] 传入路径
    load_elf_binary(path, tsk_new);

    tsk_new->thread.ra = (uint64_t)ret_from_trap; 
    tsk_new->thread.sp = (uint64_t)task_pt_regs(tsk_new);
    
    return tsk_new;
}