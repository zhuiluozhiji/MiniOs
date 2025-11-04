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
    static uint64_t sched_timestamp = 0;
    uint64_t now = clock();
    uint64_t interval = sched_timestamp ? (now - sched_timestamp) : 0;
    sched_timestamp = now;

    uint64_t irq_state;
    interrupt_save(&irq_state);

    struct task_struct *candidate = NULL;
    struct list_head *node, *tmp;

    // 步骤1：移除所有非当前的死亡进程
    list_for_each_safe(node, tmp, &task_list) {
        struct task_struct *tsk = list_entry(node, struct task_struct, list);
        if (tsk->state == TASK_DEAD && tsk != current) {
            list_del(&tsk->list);
            release_task(tsk);
        }
    }

    // 步骤2：如果当前进程已死亡，直接切换到下一个可运行进程
    if (current->state == TASK_DEAD) {
        release_task(current);
        list_for_each(node, &task_list) {
            struct task_struct *tsk = list_entry(node, struct task_struct, list);
            if (tsk->state == TASK_RUNNING) {
                candidate = tsk;
                break;
            }
        }
        if (candidate) {
            LOG_DEBUG("Switching to [PID = %" PRIu64 "]\n", candidate->pid);
            switch_to(candidate);
        }
        interrupt_restore(&irq_state);
        return;
    }

    // 步骤3：时间片消耗与累计运行时间
    if (current->state == TASK_RUNNING) {
        if (current->se.runtime > interval) {
            current->se.runtime -= interval;
            current->se.sum_exec_runtime += interval;
            interrupt_restore(&irq_state);
            return;
        } else {
            current->se.sum_exec_runtime += current->se.runtime;
            current->se.runtime = 0;
        }
    }

    // 步骤4：查找下一个可运行进程（从当前进程后开始）
    struct list_head *scan = current->list.next;
    while (scan != &task_list) {
        struct task_struct *tsk = list_entry(scan, struct task_struct, list);
        if (tsk->state == TASK_RUNNING) {
            candidate = tsk;
            break;
        }
        scan = scan->next;
    }
    // 若未找到，从头遍历
    if (!candidate) {
        list_for_each(scan, &task_list) {
            struct task_struct *tsk = list_entry(scan, struct task_struct, list);
            if (tsk->state == TASK_RUNNING) {
                candidate = tsk;
                break;
            }
        }
    }

    // 步骤5：切换进程并维护队列
    if (candidate && candidate != current) {
        if (current->state == TASK_RUNNING) {
            list_del(&current->list);
            list_add_tail(&current->list, &task_list);
        }
        candidate->se.runtime = TIME_SLICE;
        LOG_DEBUG("Switching to [PID = %" PRIu64 "]\n", candidate->pid);
        switch_to(candidate);
    }

    interrupt_restore(&irq_state);
}