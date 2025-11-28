#include <completion.h>
#include <limits.h>
#include <log.h>
#include <proc.h>
#include <sched.h>
#include <csr.h>
#include <stdint.h>

void init_completion(struct completion *comp)
{
	comp->done = 0;
	comp->waiter = NULL;
}

void reinit_completion(struct completion *comp)
{
	uint64_t flags;

	interrupt_save(&flags);
	if (comp->waiter != NULL) {
		PANIC("reinit completion with active waiter\n");
	}
	comp->done = 0;
	comp->waiter = NULL;
	interrupt_restore(&flags);
}

void wait_for_completion(struct completion *comp)
{
	uint64_t flags;
	LOG_DEBUG("waiting for completion %p\n", (void *)comp);

	for (;;) {
		interrupt_save(&flags);

		if (comp->done > 0) {
			comp->done--;
			comp->waiter = NULL;
			current->state = TASK_RUNNING;
			interrupt_restore(&flags);
			return;
		}

		if (comp->waiter && comp->waiter != current) {
			PANIC("multiple waiters on completion %p (waiter=%lu)\n",
			      (void *)comp, comp->waiter->pid);
		}
		comp->waiter = current;
		current->state = TASK_SLEEPING;
		interrupt_restore(&flags);
		schedule();
	}
}

void complete(struct completion *comp)
{
	uint64_t flags;
	struct task_struct *waiter;
	LOG_DEBUG("completing completion %p\n", (void *)comp);

	interrupt_save(&flags);
	if (comp->done != UINT_MAX) {
		comp->done++;
	}
	waiter = comp->waiter;
	if (waiter) {
		comp->waiter = NULL;
		waiter->state = TASK_RUNNING;
	}
	interrupt_restore(&flags);
}

bool completion_done(struct completion *comp)
{
	uint64_t flags;
	bool ret;

	interrupt_save(&flags);
	ret = comp->done > 0;
	interrupt_restore(&flags);
	return ret;
}
