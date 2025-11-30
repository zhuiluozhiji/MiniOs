#include <log.h>
#include <vm.h>
#include <syscall.h>
#include <syscall_table.h>
#include <proc.h>
#include <sbi.h>
#include <printk.h>

static uint64_t UVA2PA(const void *va)
{
	/* Lab4 Task5 */
	return 0;
}

long sys_ni_syscall(const struct pt_regs *regs)
{
	(void)regs;
	LOG_ERR("syscall: unsupported syscall\n");
	return -1;
}

long sys_write(const struct pt_regs *regs)
{
	unsigned fd = regs->a0;
	const char *buf = (const char *)regs->a1;
	size_t count = regs->a2;
	if (fd != 1) {
		LOG_ERR("sys_write: unsupported file descriptor: %u\n", fd);
		return -1;
	}

	// or implement copy_from_user
	sbi_debug_console_write(/* Lab4 Task5 */ count, UVA2PA(buf), 0);

	return count;
}

long sys_getpid(const struct pt_regs *regs)
{
	(void)regs;
	return current->pid;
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
	[__NR_getpid] = sys_getpid,
};
