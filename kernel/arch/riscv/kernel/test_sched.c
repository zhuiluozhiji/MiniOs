#include <csr.h>
#include <list.h>
#include <printk.h>
#include <proc.h>
#include <stdint.h>
#include <time.h>
#include <stdlib.h>
#include <log.h>
#include <stdbool.h>
#include <kthread.h>
#include <string.h>
#include <completion.h>

#define LOG_PREFIX "\x1b[34m[Lab2 Task4]\x1b[0m "
#define PROC_COUNT 5

struct process {
	uint64_t arrival_time;
	uint64_t burst_time;
	bool created;
	struct completion comp;
};

static struct process processes[PROC_COUNT] = { { 0, 10, false, { 0, NULL } },
						{ 1, 1, false, { 0, NULL } },
						{ 4, 2, false, { 0, NULL } },
						{ 5, 1, false, { 0, NULL } },
						{ 8, 5, false, { 0, NULL } } };
static uint64_t initial_clock;
static struct task_struct snapshot[PROC_COUNT];

static int process(void *data)
{
	uint64_t flags;
	struct process *proc = (struct process *)data;
	uint64_t current_time = clock() - initial_clock;
	printk("\n" LOG_PREFIX "Process %lu started at %lu, burst %lu\n",
	       current->pid, current_time / CLOCKS_PER_SEC, proc->burst_time);

	proc->created = true;

	uint64_t last_print_time = 0;
	while (current->se.sum_exec_runtime <
	       proc->burst_time * CLOCKS_PER_SEC) {
		uint64_t now = current->se.sum_exec_runtime;
		if (now >= last_print_time + (CLOCKS_PER_SEC / 10)) {
			printk("%lu", current->pid);
			last_print_time = now;
		}
		// 检查新任务
		interrupt_save(&flags);
		for (size_t i = 0; i < PROC_COUNT; i++) {
			if (!processes[i].created &&
			    processes[i].arrival_time * CLOCKS_PER_SEC <=
				    (clock() - initial_clock)) {
				processes[i].created = true;
				kthread_create(process, &processes[i]);
			}
		}
		interrupt_restore(&flags);
	}
	current_time = clock() - initial_clock;
	printk("\n" LOG_PREFIX "Process %lu finished at %lu\n", current->pid,
	       current_time / CLOCKS_PER_SEC);

	uint64_t index = (proc - processes);
	memcpy(&snapshot[index], current, sizeof(struct task_struct));
	complete(&proc->comp);
	return 0;
}

int test_sched(void *arg)
{
	printk("\n" LOG_PREFIX "Priority-based Scheduling Test\n");

	initial_clock = clock();
	kthread_create(process, &processes[0]);

	for (int i = 0; i < PROC_COUNT; i++) {
		LOG_DEBUG("Waiting for process %d completion\n", i);
		wait_for_completion(&processes[i].comp);
	}

	printk("\n" LOG_PREFIX "Priority-based Scheduling Test Completed\n");
	complete((struct completion *)arg);
	return 0;
}
