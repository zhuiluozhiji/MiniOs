#include <proc.h>
#include <stdint.h>
#include <printk.h>
#include <sbi.h>
#include <csr.h>
#include <private_kdefs.h>
#include <log.h>
#include <sched.h>
#include <syscall.h>

// convenient macro to generate scause
#define __SCAUSE(is_intr, code) \
	((uint64_t)(is_intr) << (8 * sizeof(uint64_t) - 1) | (code))

// Supervisor software interrupt
#define SCAUSE_SSI __SCAUSE(1, 1)
// Supervisor timer interrupt
#define SCAUSE_STI __SCAUSE(1, 5)
// Supervisor external interrupt
#define SCAUSE_SEI __SCAUSE(1, 9)

// Instruction address misaligned
#define SCAUSE_IADDR_MISALIGNED __SCAUSE(0, 0)
// Instruction access fault
#define SCAUSE_IADDR_FAULT __SCAUSE(0, 1)
// Illegal instruction
#define SCAUSE_II __SCAUSE(0, 2)
// Breakpoint
#define SCAUSE_BREAKPOINT __SCAUSE(0, 3)
// Load address misaligned
#define SCAUSE_LADDR_MISALIGNED __SCAUSE(0, 4)
// Load access fault
#define SCAUSE_LADDR_FAULT __SCAUSE(0, 5)
// Store/AMO address misaligned
#define SCAUSE_SADDR_MISALIGNED __SCAUSE(0, 6)
// Store/AMO access fault
#define SCAUSE_SADDR_FAULT __SCAUSE(0, 7)
// Environment call from U-mode
#define SCAUSE_ECALL_U __SCAUSE(0, 8)
// Environment call from S-mode
#define SCAUSE_ECALL_S __SCAUSE(0, 9)
// Instruction page fault
#define SCAUSE_IPF __SCAUSE(0, 12)
// Load page fault
#define SCAUSE_LPF __SCAUSE(0, 13)
// Store/AMO page fault
#define SCAUSE_SPF __SCAUSE(0, 15)

static const char *scause_str(uint64_t scause)
{
	switch (scause) {
	case SCAUSE_SSI:
		return "Supervisor software interrupt";
	case SCAUSE_STI:
		return "Supervisor timer interrupt";
	case SCAUSE_SEI:
		return "Supervisor external interrupt";
	case SCAUSE_IADDR_MISALIGNED:
		return "Instruction address misaligned";
	case SCAUSE_IADDR_FAULT:
		return "Instruction access fault";
	case SCAUSE_II:
		return "Illegal instruction";
	case SCAUSE_BREAKPOINT:
		return "Breakpoint";
	case SCAUSE_LADDR_MISALIGNED:
		return "Load address misaligned";
	case SCAUSE_LADDR_FAULT:
		return "Load access fault";
	case SCAUSE_SADDR_MISALIGNED:
		return "Store/AMO address misaligned";
	case SCAUSE_SADDR_FAULT:
		return "Store/AMO access fault";
	case SCAUSE_ECALL_U:
		return "Environment call from U-mode";
	case SCAUSE_ECALL_S:
		return "Environment call from S-mode";
	case SCAUSE_IPF:
		return "Instruction page fault";
	case SCAUSE_LPF:
		return "Load page fault";
	case SCAUSE_SPF:
		return "Store/AMO page fault";
	default:
		return "Unknown";
	}
}

void do_stip(void)
{
	/* Lab1 Task4 */

	uint64_t __v;
	asm volatile("csrr %0, time" : "=r"(__v));
	sbi_set_timer(__v + TIMER_INTERVAL);
	schedule();
};

void do_ssip(void)
{
	/* Lab1 Task3 */
	csr_clear(sip, SIP_SSIP);
}


void do_ecall_u(struct pt_regs *regs)
{
	syscall_handler(regs, regs->a7);
	regs->sepc += 4;
}

//trap_handler 的主要职责是作为 S-Mode（内核态）的通用异常和中断入口，根据硬件提供的异常码 (scause)，将控制权精确地分发给相应的处理函数。
void trap_handler(struct pt_regs *regs)
// 仅接受一个参数 struct pt_regs *regs，表示本次 Trap 的上下文。相关的参数如 scause、sepc 等均从 regs 中获取。

{
/*
这要求 entry.S 必须先在内核栈上完整保存 CPU 现场，并将栈顶指针 (sp) 作为 regs 参数传入。
这意味着 trap_handler 无需再进行任何寄存器保存或恢复，它通过 regs->scause、regs->sepc 等字段直接获取所有上下文信息。

*/
    // 根据 scause 寄存器的值，判断是哪种异常或中断
    switch (regs->scause) {
        
        /* Supervisor Timer Interrupt (时钟中断) */
        case SCAUSE_STI:
            // 处理时钟中断，设置下一个时钟中断，并触发调度
            do_stip();
            break;
            
        /* Environment call from user mode (系统调用) */
        case SCAUSE_ECALL_U:
            // 处理来自用户态的 ecall 异常
            // 内部会调用 syscall_handler，并执行 regs->sepc += 4 跳过 ecall 指令
            do_ecall_u(regs);
            break;
            
        /* Supervisor software interrupt (软中断) */
        case SCAUSE_SSI:
            // 处理软中断，通常用于 IPI 或进程间通信
            do_ssip();
            break;
            
        default:
            // 捕获所有未处理的异常，通常是致命错误
            // 打印错误信息，然后进入死循环
            LOG_ERR("existing trap is unhandled! : scause = %s (0x%" PRIx64
                "), sepc = 0x%" PRIx64 ", stval = 0x%" PRIx64 "\n",
                scause_str(regs->scause), regs->scause, regs->sepc,
                regs->stval);
            // 致命错误，进入死循环等待 GDB 介入或重启
            for (;;)
                ;
    }

}