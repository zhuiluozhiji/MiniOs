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

	/* Lab2 Task2 */
	/* Lab4 Task1 */
	/* Lab5 Task1 */
	/* Bonus A */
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
	/* Lab2 Task3 */
	/* Lab4 Task1 */
	/* Lab5 Task1 */
	/* Bonus A */

	return NULL;
}

noreturn void do_exit(int exit_code)
{
	LOG_DEBUG("Exit\n", current->pid);
	if (current->parent) {
		complete(&current->parent->child_exit_comp);
	}
	if (current->wait_comp) {
		complete(current->wait_comp);
	}

	/* Lab2 Task4 */

	(void)exit_code;

	schedule();
	PANIC("should not be here!\n");
	__builtin_unreachable();
}

void release_task(struct task_struct *task)
{
	int pid = task->pid;
	LOG_DEBUG("Release [PID = %" PRIu64 "]\n", pid);

	/* Lab2 Task4 */
	/* Lab4 Task1 */
	/* Lab5 Task1 */
	/* Bonus A */

	LOG_DEBUG("Release [PID = %" PRIu64 "] Done\n", pid);
}

struct task_struct *kernel_thread(int (*fn)(void *), void *arg)
{
	struct task_struct *new_task = copy_process(current);

	/* Lab2 Task3 */

	LOG_INFO("created [pid = %" PRIu64 ", fn = %p, arg = %p, task = %p]\n",
		 new_task->pid, fn, arg, (void *)new_task);
	return new_task;
}

struct task_struct *user_mode_thread(void *file)
{
	/* Lab4 Task4 */
	struct task_struct *new_task = copy_process(current);

	LOG_INFO("user process created [pid = %" PRIu64 "]\n", new_task->pid);
	return new_task;
}
