#ifndef __PROC_H__	
#define __PROC_H__

/** task_struct 字段偏移 */
#define TASK_THREAD 24
#define TASK_KERNEL_SP 152
#define TASK_USER_SP 160
#define TASK_PGD 168
/** 中断上下文大小和偏移 */
#define PT_SIZE_ON_STACK (35 * 8)
#define PT_SP 8
#define PT_SEPC 248
#define PT_SSTATUS 256
#define PT_STVAL 264
#define PT_SCAUSE 272

#define OFFSETOF_TS_THREAD 24





#ifndef __ASSEMBLER__

#include <stdint.h>
#include <stddef.h>
#include <private_kdefs.h>
#include <list.h>
#include <sched.h>
#include <stdnoreturn.h>
#include <vm.h>
#include <csr.h>
#include <completion.h>
#include <log.h>
#include <fs.h>

register struct task_struct *current asm("tp");
extern struct list_head task_list;

/**
 * @brief Trap 上下文结构体
 *
 * _traps() 使用的格式应当与此结构体一致
 *
 */
struct pt_regs {
	uint64_t ra;
	uint64_t sp;
	uint64_t gp;
	uint64_t tp;
	uint64_t t0;
	uint64_t t1;
	uint64_t t2;
	uint64_t s0;
	uint64_t s1;
	uint64_t a0;
	uint64_t a1;
	uint64_t a2;
	uint64_t a3;
	uint64_t a4;
	uint64_t a5;
	uint64_t a6;
	uint64_t a7;
	uint64_t s2;
	uint64_t s3;
	uint64_t s4;
	uint64_t s5;
	uint64_t s6;
	uint64_t s7;
	uint64_t s8;
	uint64_t s9;
	uint64_t s10;
	uint64_t s11;
	uint64_t t3;
	uint64_t t4;
	uint64_t t5;
	uint64_t t6;
	/* CSR */
	uint64_t sepc;
	uint64_t sstatus;
	uint64_t stval;
	uint64_t scause;
};

_Static_assert(sizeof(struct pt_regs) == PT_SIZE_ON_STACK,
	       "struct pt_regs wrong size");
_Static_assert(offsetof(struct pt_regs, sp) == PT_SP,
	       "struct pt_regs sp offset error");
_Static_assert(offsetof(struct pt_regs, sepc) == PT_SEPC,
	       "struct pt_regs sepc offset error");
_Static_assert(offsetof(struct pt_regs, sstatus) == PT_SSTATUS,
	       "struct pt_regs sstatus offset error");
_Static_assert(offsetof(struct pt_regs, stval) == PT_STVAL,
	       "struct pt_regs stval offset error");
_Static_assert(offsetof(struct pt_regs, scause) == PT_SCAUSE,
	       "struct pt_regs scause offset error");

/**
 * @brief 获取进程的内核栈顶部的 Trap 上下文
 * @param tsk 进程
 * @return Trap 上下文指针
 */
#define task_pt_regs(tsk)                                     \
	((struct pt_regs *)((void *)((tsk)->stack) + PGSIZE - \
			    sizeof(struct pt_regs)))

/**
 * @brief 判断是否为用户态
 * @param regs Trap 上下文
 * @return 是用户态返回 true，否则返回 false
 */
static inline int user_mode(struct pt_regs *regs)
{
	return (regs->sstatus & SSTATUS_SPP) == 0;
}




//mm_struct 的全称是 Memory Management Structure（内存管理结构体）。它是对一个进程虚拟地址空间的完整抽象和描述。
//内核需要一个专门的结构来整合所有与内存相关的元数据。mm_struct 就是这个整合者，它代表了进程看到的整个虚拟世界。
/**
 * @brief 内存管理结构体
 */



struct mm_struct {
	pgd_t *pgd; /**< 根页表 */
	
	struct list_head mmap; /**< 虚拟内存区域链表 */
	// 它记录了该进程申请了哪些内存块（如代码段、堆、栈），这些内存块有什么权限（读/写/执行），以及它们是否关联了文件。
};


/**
 * @brief 线程上下文结构体
 */
struct thread_struct {
	uint64_t ra;
	uint64_t sp;
	uint64_t s[12];
};

/**
 * @brief 进程结构体
 */
struct task_struct {
	struct list_head list; /**< 进程链表 */
	uint64_t pid; /**< 进程 ID */
	struct thread_struct thread; /**< 线程上下文 */
	void *stack; /**< 内核栈 */
	uint64_t state; /**< 进程状态 */
	void *kernel_sp;
	void *user_sp;
	struct mm_struct mm; /**< 内存管理结构体 */
	struct sched_entity se; /**< 调度实体 */
	struct completion *wait_comp; /**< 进程等待的 completion */
	struct files_struct files; /**< 进程的文件描述符表 */

	struct task_struct *parent; /**< 父进程 */
	struct completion child_exit_comp; /**< 子进程退出的 completion */
	int exit_code; /**< 退出码 */
};

_Static_assert(offsetof(struct task_struct, thread) == TASK_THREAD,
	       "struct task_struct thread offset error");
_Static_assert(offsetof(struct task_struct, kernel_sp) == TASK_KERNEL_SP,
	       "struct task_struct kernel_sp offset error");
_Static_assert(offsetof(struct task_struct, user_sp) == TASK_USER_SP,
	       "struct task_struct user_sp offset error");
_Static_assert(offsetof(struct task_struct, mm) +
			       offsetof(struct mm_struct, pgd) ==
		       TASK_PGD,
	       "struct task_struct pgd offset error");

/**
 * @brief 进程初始化
 */
void task_init(void);

/**
 * @brief 切换到下一个进程
 * @param next 下一个进程
 */
void switch_to(struct task_struct *next);

/**
 * @brief 创建内核线程
 * @param fn 线程函数
 * @param arg 参数
 * @return 新线程
 */
struct task_struct *kernel_thread(int (*fn)(void *), void *arg);

/**
 * @brief 创建用户态线程
 *
 * @file 待加载的用户态程序
 */
struct task_struct *user_mode_thread(const char *path);

/**
 * @brief 克隆进程
 * @param to_copy 要克隆的进程
 * @return 新进程
 */
struct task_struct *copy_process(struct task_struct *to_copy);

/**
 * @brief 进程退出
 * @param exit_code 退出码
 */
noreturn void do_exit(int exit_code);

/**
 * @brief 释放进程
 * @param task 要释放的进程
 */
void release_task(struct task_struct *task);

static inline void kill(struct task_struct *task)
{
	if (task == current) {
		LOG_WARNING("killing self\n");
		do_exit(0);
	}
	task->state = TASK_DEAD;
	if (task->wait_comp) {
		complete(task->wait_comp);
	}
}

#endif /* __ASSEMBLER__ */

#endif
