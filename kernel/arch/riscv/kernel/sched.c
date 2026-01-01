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

    const uint64_t delta_exec = now_timestamp - prev_timestamp;
    current->se.sum_exec_runtime += delta_exec;

    // 如果当前进程变成了 TASK_DEAD (僵尸进程)
    if (current->state == TASK_DEAD) {
        // 当前进程已死，直接遍历寻找下一个 RUNNING 状态的进程
        // 注意：这里我们不再调用 release_task(current)，
        // 因为 release_task 必须由父进程在 wait 系统调用中执行。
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
        // [Task 3 关键修改]
        // 移除了此处遍历链表并自动 release_task(TASK_DEAD) 的逻辑。
        // 必须保留僵尸进程供父进程 wait。

        /* * 原有逻辑已删除：
         * list_for_each_safe(...) {
         * if (iter_task->state == TASK_DEAD) release_task(iter_task);
         * }
         */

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
            // 时间片未用完，继续运行当前进程
            current->se.runtime -= delta_exec;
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
        // 这里进入死循环，等待中断唤醒
        for (;;)
            asm volatile("wfi");
    }
    interrupt_restore(&irq_flags);
}