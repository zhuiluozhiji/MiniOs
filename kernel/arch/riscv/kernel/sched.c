#include <csr.h>
#include <sched.h>
#include <list.h>
#include <proc.h>
#include <printk.h>
#include <stdint.h>
#include <time.h>
#include <log.h>

// 实现是一个基于时间片轮转的简单抢占式调度器
void schedule(void)
{
    static uint64_t sched_timestamp = 0; // 用于记录上次调度的时间。
    uint64_t now = clock();
    uint64_t interval = sched_timestamp ? (now - sched_timestamp) : 0; 
    // 计算本次调度距离上次调度的时间差 interval，用于更新当前任务运行的时间片消耗。
    
    sched_timestamp = now;

    // 保存当前中断状态并关闭中断，保证调度过程的原子性，防止调度过程中被中断打断导致链表损坏（删一半、移一半） 时间片计算错误等等
    uint64_t irq_state;
    interrupt_save(&irq_state); // schedule 开头关闭了中断

    struct task_struct *candidate = NULL;
    struct list_head *node, *tmp;

    // 遍历task_list 全局列表 清理死亡进程并查找下一个可运行进程
    list_for_each_safe(node, tmp, &task_list) { // 遍历全局的task列表（有可能删除所以采用安全遍历）
        struct task_struct *tsk = list_entry(node, struct task_struct, list); 
        // list_entry 宏的作用是：从已知的 链表节点指针 struct list_head *，反推回 包含该链表节点的结构体指针（这里是 struct task_struct *）。
        if (tsk->state == TASK_DEAD && tsk != current) { // 清理所以已经死了的死亡进程：释放已经结束的进程资源
            list_del(&tsk->list);
            release_task(tsk);
        } else if (!candidate && tsk->state == TASK_RUNNING) { // 找到可运行进程：选出下一个有可能调度的进程候选。
            candidate = tsk;
        }
    }


// 对于当前进程current的讨论

    // current1: 如果当前进程死亡，直接切换 (若有 candidate 则切过去)
    if (current->state == TASK_DEAD) {
        release_task(current);// 1. 从 task_list 删掉 2. 回收内核栈 3. 回收 task_struct 到 slab
        if (candidate) {// 若有 candidate 则切过去
        // 之前的 list_for_each_safe 已经找出了队列中的第一个 TASK_RUNNING 的进程作为 candidate。
            LOG_DEBUG("Switching to [PID = %" PRIu64 "]\n", candidate->pid);
            switch_to(candidate);
        }
        interrupt_restore(&irq_state); // 
        return;
    }

    // current2: 如果当前进程还活着 更新当前任务的时间片、判断是否继续运行
    if (current->state == TASK_RUNNING) {// 以下讨论：“当前任务的时间片是否已经用完？”
        if (current->se.runtime > interval) {// 时间片没用完 → 继续运行
            current->se.runtime -= interval;// 减掉本次用掉的 CPU 时间
            current->se.sum_exec_runtime += interval;
            interrupt_restore(&irq_state);// → 然后不需要调度，直接返回（让当前任务继续运行）
            return;
        } 
        else {//  时间片用完了 → 为后续切换做准备
            current->se.sum_exec_runtime += current->se.runtime;
            current->se.runtime = 0;


        }
    }

// ---------------------------------------------------- 这段应该是可以省略的。因为做的就是查找下一个可被调度task_running的进程，list_for_each从全局task_list头部开始遍历,这是一个环形队列！！所以不用current再add_tail队尾了
// 查找下一个可运行(可被调度的)进程

    //A. 查找下一个可运行进程（从当前进程后开始）
    struct list_head *scan = current->list.next;
    while (scan != &task_list) {
        struct task_struct *tsk = list_entry(scan, struct task_struct, list);
        if (tsk->state == TASK_RUNNING) {
            candidate = tsk;
            break;
        }
        scan = scan->next;
    }
    // B. 若未找到，从头遍历 
    if (!candidate) {
        list_for_each(scan, &task_list) {
            struct task_struct *tsk = list_entry(scan, struct task_struct, list);
            if (tsk->state == TASK_RUNNING) {
                candidate = tsk;
                break;
            }
        }
    }
// ---------------------------------------------------------
    // 执行真正的切换
    if (candidate && candidate != current) {
        if (current->state == TASK_RUNNING) { // 把 current 移到队尾（RR 队列维护）
            list_del(&current->list);
            list_add_tail(&current->list, &task_list);
        }
        candidate->se.runtime = TIME_SLICE; // 为新进程重置时间片
        LOG_DEBUG("Switching to [PID = %" PRIu64 "]\n", candidate->pid);
        switch_to(candidate); // 将 CPU 寄存器、内核栈、线程上下文切换到 candidate。
    }

    interrupt_restore(&irq_state); // 把之前 interrupt_save() 保存的中断开关状态恢复回去。
}