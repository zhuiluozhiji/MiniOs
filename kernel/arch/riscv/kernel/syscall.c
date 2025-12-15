#include <private_kdefs.h>
#include <trap.h>
#include <stdnoreturn.h>
#include <log.h>
#include <stdint.h>
#include <mm.h>
#include <string.h>
#include <vm.h>
#include <syscall.h>
#include <syscall_table.h>
#include <proc.h>
#include <sbi.h>
#include <printk.h>
#include <csr.h>


#define PTE_GET_PA(pte) (((uint64_t)(pte) >> 10) << 12)

void ret_from_trap(void);

size_t copy_from_user(void *dst, const void *src, size_t len)
{
    if(!user_address(src))
        PANIC("%p is not user address\n", src);
    csr_set(sstatus, SSTATUS_SUM);
    // src 指向的用户态内存可能未映射，可能触发缺页异常
    memcpy(dst, src, len);
    csr_clear(sstatus, SSTATUS_SUM);
    return len;
}

long sys_ni_syscall(const struct pt_regs *regs)
{
    (void)regs;
    PANIC("syscall: unsupported syscall\n");
}

long sys_write(const struct pt_regs *regs)
{
    unsigned fd = regs->a0;
    const char *buf = (const char *)regs->a1;
    size_t count = regs->a2;
    if (fd != 1) {
        PANIC("sys_write: unsupported file descriptor: %u\n", fd);
    }

    char *kbuf = alloc_page();
    if (!kbuf) return -1; // Allocation check

    size_t remain = count;
    const char *uptr = buf;

    while (remain > 0) {
        size_t chunk_size = (remain > PGSIZE) ? PGSIZE : remain;
        // copy_from_user 会处理跨页和缺页异常
        size_t copied = copy_from_user(kbuf, uptr, chunk_size);
        if (copied != chunk_size) {
            break;
        }

        // Lab5 中不再使用 UVA2PA，而是先拷贝到内核页 kbuf，再用 kbuf 的物理地址调用 SBI
        sbi_debug_console_write(chunk_size, VA2PA((uint64_t)kbuf), 0);

        remain -= chunk_size;
        uptr += chunk_size;
    }

    put_page(kbuf);

    return count - remain;
}

noreturn long sys_exit(const struct pt_regs *regs)
{
    int status = (int)regs->a0;
    do_exit(status);
    PANIC("should not be here!\n");
    __builtin_unreachable();
}

long sys_getpid(const struct pt_regs *regs)
{
    (void)regs;
    return current->pid;
}

/* Task 3: 实现 Fork 机制 */
long sys_clone(const struct pt_regs *regs)
{
    // 1. 创建新进程 (深拷贝 task_struct, stack, pgd, vma 等)
    struct task_struct *new_task = copy_process(current);
    if (!new_task) {
        LOG_ERR("sys_clone: copy_process failed\n");
        return -1;
    }

    // 2. 获取子进程内核栈顶的 pt_regs 指针
    // task_pt_regs 宏定义在 proc.h 中
    struct pt_regs *child_regs = task_pt_regs(new_task);

    // 3. 设置子进程的返回值 (a0 = 0)
    child_regs->a0 = 0;

    // 4. 设置子进程的 sepc
    // 父进程的 sepc 指向 ecall 指令。
    // 子进程返回用户态后，应该执行 ecall 的下一条指令，否则会死循环调用 sys_clone。
    child_regs->sepc = regs->sepc + 4;

    // 5. 设置子进程的线程上下文 (用于调度器切换)
    // 当调度器切换到子进程时，跳转到 ret_from_trap
    new_task->thread.ra = (uint64_t)ret_from_trap;
    // 栈指针指向子进程的 pt_regs，ret_from_trap 会从中恢复上下文
    new_task->thread.sp = (uint64_t)child_regs;

    LOG_INFO("fork new process [pid = %" PRIu64 "]\n", new_task->pid);

    // 6. 父进程返回子进程的 PID
    return new_task->pid;
}

long sys_clock_gettime(const struct pt_regs *regs)
{
    (void)regs;
    return current->se.sum_exec_runtime;
}

void syscall_handler(struct pt_regs *regs, uint64_t syscall_num)
{
    LOG_DEBUG("syscall num: %" PRIu64 "\n", syscall_num);
    syscall_t fn;
    
    if (syscall_num < NR_syscalls)
        fn = sys_call_table[syscall_num];
    else
        fn = sys_ni_syscall;

    regs->a0 = fn(regs);
}

syscall_t const sys_call_table[NR_syscalls] = {
    [0 ... NR_syscalls - 1] = sys_ni_syscall,
    [__NR_write] = sys_write,
    [__NR_exit] = sys_exit,
    [__NR_getpid] = sys_getpid,
    [__NR_clone] = sys_clone,
    [__NR_clock_gettime] = sys_clock_gettime,
};