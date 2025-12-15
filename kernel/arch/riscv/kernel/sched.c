#include <csr.h>
#include <sched.h>
#include <list.h>
#include <proc.h>
#include <printk.h>
#include <stdint.h>
#include <time.h>
#include <log.h>

void schedule(void)
{
    uint64_t irq_flags;
    interrupt_save(&irq_flags);
    struct task_struct *next_process = NULL;

    struct list_head *safe_node;
    struct list_head *curr_node;
    static uint64_t prev_timestamp = 0;
    const uint64_t now_timestamp = clock();
    LOG_DEBUG("current_time: %zu\n", now_timestamp);
    /* Lab2 Task4 */

    // 首先要考虑 current_task 已经 DEAD 的情况
    const uint64_t delta_exec = now_timestamp - prev_timestamp;
    current->se.sum_exec_runtime += delta_exec;
    if (current->state == TASK_DEAD) {
        // release_task(current);
        list_for_each(curr_node, &task_list)
        {
            struct task_struct *iter_task =
                list_entry(curr_node, struct task_struct, list);
            if (iter_task->state == TASK_RUNNING) {
                next_process = iter_task;
                break;
            }
        }
    } else {
        list_for_each_safe(curr_node, safe_node, &task_list)
        {
            struct task_struct *iter_task =
                list_entry(curr_node, struct task_struct, list);
            if (iter_task->state == TASK_DEAD) {
                release_task(iter_task);
            }
        }

        // 检查当前任务时间片是否耗尽
        if (current->se.runtime <= delta_exec) {
            // 分配新的时间片，并将当前任务移到队列尾部
            current->se.runtime = TIME_SLICE;
            list_del(&current->list);
            list_add_tail(&current->list, &task_list);
            // 选择下一个任务
            list_for_each(curr_node, &task_list)
            {
                struct task_struct *iter_task = list_entry(
                    curr_node, struct task_struct, list);
                if (iter_task->state == TASK_RUNNING) {
                    next_process = iter_task;

                    break;
                }
            }
        } else {
            current->se.runtime -= delta_exec;
            // 其实保险起见，应该在 next_process 初始化的时候就赋 current。这里这么写，是 debug 起见。
            next_process = current;
        }
    }

    prev_timestamp = now_timestamp;

    if (next_process) {
        if (next_process != current) {
            LOG_DEBUG("Schedule to [PID = %" PRIu64 "]\n",
                  next_process->pid);
            switch_to(next_process);
        }
    } else {
        LOG_ERR("No suitable task found.\n");
        for (;;)
            ;
    }
    interrupt_restore(&irq_flags);
}
	if (next_task) {
		if (next_task != current) {
			LOG_DEBUG("Schedule to [PID = %" PRIu64 "]\n",
				  next_task->pid);
			switch_to(next_task);
		}
	} else {
		PANIC("No suitable task found.\n");
	}
	interrupt_restore(&flags);
}
