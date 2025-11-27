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

void ret_from_trap(void);

size_t copy_from_user(void *dst, const void *src, size_t len)
{
	if(!user_address(src))
		PANIC("%p is not user address\n", src);
	csr_set(sstatus, SSTATUS_SUM);
	// src 指向的用户态内存可能未映射，可能触发缺页异常，未正确实现时这里也会炸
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
	size_t remain = count;
	const char *uptr = buf;

	while (remain > 0) {
		size_t chunk_size = (remain > PGSIZE) ? PGSIZE : remain;
		size_t copied = copy_from_user(kbuf, uptr, chunk_size);
		if (copied != chunk_size) {
			break;
		}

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

long sys_clone(const struct pt_regs *regs)
{
	struct task_struct *new_task = copy_process(current);

	/* Lab5 Task3 */

	LOG_INFO("fork new process [pid = %" PRIu64 "]\n", new_task->pid);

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
	fn = sys_call_table[syscall_num];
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
