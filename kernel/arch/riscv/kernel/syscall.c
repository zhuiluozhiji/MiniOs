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
#include <fs.h>
#include <vfs.h>

void ret_from_trap(void);

long sys_ni_syscall(const struct pt_regs *regs)
{
	(void)regs;
	PANIC("syscall: unsupported syscall\n");
}

long sys_openat(const struct pt_regs *regs)
{
	(void)regs;
	/* Bonus A */
	return 0;
}

long sys_close(const struct pt_regs *regs)
{
	(void)regs;
	/* Bonus A */
	return 0;
}

long sys_read(const struct pt_regs *regs)
{
	(void)regs;
	/* Bonus A */
	return 0;
}

long sys_write(const struct pt_regs *regs)
{
	(void)regs;
	/* Bonus A */
	return 0;
}

long sys_lseek(const struct pt_regs *regs)
{
	(void)regs;
	/* Bonus A */
	return 0;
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


	new_task->parent = current;
	init_completion(&new_task->child_exit_comp);
	new_task->exit_code = 0;

	LOG_INFO("fork new process [pid = %" PRIu64 "]\n", new_task->pid);

	return new_task->pid;
}

long sys_execve(const struct pt_regs *regs)
{
	(void)regs;
	/* Bonus A */
	return 0;
}

long sys_wait(const struct pt_regs *regs)
{
	// 没有使用 copy_from_user，你可能需要根据实际情况修改这里
	int *status_ptr = (int *)regs->a0;
	long ret_pid;

	while (1) {
		bool has_children = false;
		struct task_struct *child = NULL;
		struct list_head *pos;

		list_for_each(pos, &task_list)
		{
			struct task_struct *t =
				list_entry(pos, struct task_struct, list);
			if (t->parent == current) {
				has_children = true;
				if (t->state == TASK_DEAD) {
					child = t;
					break;
				}
			}
		}

		if (child) {
			ret_pid = child->pid;
			if (status_ptr != NULL) {
				*status_ptr = child->exit_code;
			}
			release_task(child);
			return ret_pid;
		}

		if (!has_children) {
			LOG_DEBUG("no child processes\n");
			return -1;
		}

		wait_for_completion(&current->child_exit_comp);
	}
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
	[__NR_read] = sys_read,
	[__NR_openat] = sys_openat,
	[__NR_close] = sys_close,
	[__NR_lseek] = sys_lseek,
	[__NR_exit] = sys_exit,
	[__NR_getpid] = sys_getpid,
	[__NR_clone] = sys_clone,
	[__NR_execve] = sys_execve,
	[__NR_wait] = sys_wait,
	[__NR_clock_gettime] = sys_clock_gettime,
};
