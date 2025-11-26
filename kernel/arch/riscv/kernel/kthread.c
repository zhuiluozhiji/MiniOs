#include <completion.h>
#include <csr.h>
#include <kthread.h>
#include <proc.h>
#include <printk.h>
#include <cache.h>
#include <log.h>
#include <stdint.h>

static LIST_HEAD(kthread_create_list);
static struct kmem_cache *kthread_create_info_cache;

noreturn int kthread(void *arg)
{
	struct kthread_create_info *info = arg;
	int (*threadfn)(void *) = info->threadfn;
	void *data = info->data;
	complete(&info->done);

	LOG_INFO("started: pid = %" PRIu64 ", fn = %p, data = %p\n",
		 current->pid, threadfn, data);

	int ret = threadfn(data);

	LOG_INFO("finished: pid = %" PRIu64 ", ret = %d\n", current->pid, ret);

	do_exit(ret);
}

int kthreadd(void *unused)
{
	uint64_t flags;
	(void)unused;
	for (;;) {
		interrupt_save(&flags);
		while (!list_empty(&kthread_create_list)) {
			struct kthread_create_info *info =
				list_entry(kthread_create_list.next,
					   struct kthread_create_info, list);
			list_del(&info->list);
			info->result = kernel_thread(kthread, info);
		}
		interrupt_restore(&flags);
		//	不再占用时间片，让出 CPU 给其他线程
		current->se.runtime = 0;
		schedule();
	}
}

struct task_struct *kthread_create(int (*threadfn)(void *data), void *data)
{
	LOG_DEBUG("Request create [threadfn = %p, data = %p]\n", threadfn,
		  data);
	if (!kthread_create_info_cache) {
		kthread_create_info_cache =
			kmem_cache_create("kthread_create_info",
					  sizeof(struct kthread_create_info));
	}

	struct kthread_create_info *info =
		kmem_cache_alloc(kthread_create_info_cache);

	info->threadfn = threadfn;
	info->data = data;
	init_completion(&info->done);

	list_add_tail(&info->list, &kthread_create_list);

	wait_for_completion(&info->done); // kthread 已启动，info 使用完毕
	struct task_struct *result = info->result;
	kmem_cache_free(kthread_create_info_cache, info);
	return result;
}
