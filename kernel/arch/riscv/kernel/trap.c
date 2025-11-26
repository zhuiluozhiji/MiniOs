#include <proc.h>
#include <printk.h>
#include <sbi.h>
#include <csr.h>
#include <private_kdefs.h>
#include <log.h>
#include <sched.h>
#include <syscall.h>
#include <vma.h>
#include <trap.h>
#include <mm.h>
#include <string.h>

const char *scause_str(uint64_t scause)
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

void do_stip(void) {
	/* Lab1 Task4 */
};

void do_ssip(void)
{
	/* Lab1 Task3 */
}

void do_ecall_u(struct pt_regs *regs)
{
	syscall_handler(regs, regs->a7);
	regs->sepc += 4;
}

uint64_t *walk_pgd(uint64_t *pgd, uint64_t va)
{
	uint64_t vpn2 = VA2VPN2(va);
	uint64_t vpn1 = VA2VPN1(va);
	uint64_t vpn0 = VA2VPN0(va);

	if (pgd[vpn2] & PTE_V) {
		uint64_t *pmd = (uint64_t *)PA2VA(PTE2PA(pgd[vpn2]));

		if (pmd[vpn1] & PTE_V) {
			uint64_t *pte_table =
				(uint64_t *)PA2VA(PTE2PA(pmd[vpn1]));

			return &pte_table[vpn0];
		}
	}

	return NULL;
}

void do_page_fault(struct pt_regs *regs)
{
	struct task_struct *curr = current;

	uint64_t scause = regs->scause;
	uint64_t bad_addr = regs->stval;

	struct vm_area_struct *vma = find_vma(&curr->mm, bad_addr);
	pgd_t *pgtbl = curr->mm.pgd;
	uint64_t *ptep = walk_pgd(pgtbl, bad_addr);

	// 检查 VMA 存在且权限正确
	if (!vma) {
		LOG_WARNING("VMA not found error: va 0x%lx\n", bad_addr);
		goto bad;
	}
	if (scause == SCAUSE_SPF && !(vma->vm_flags & VM_WRITE)) {
		LOG_WARNING("VMA permission error: Write to NO area 0x%lx\n",
			    bad_addr);
		goto bad;
	}
	if (scause == SCAUSE_IPF && !(vma->vm_flags & VM_EXEC)) {
		LOG_WARNING("VMA permission error: Exec NX area 0x%lx\n",
			    bad_addr);
		goto bad;
	}
	if (scause == SCAUSE_LPF && !(vma->vm_flags & VM_READ)) {
		LOG_WARNING("VMA permission error: Read to NO area 0x%lx\n",
			    bad_addr);
		goto bad;
	}

	if (ptep && (*ptep & PTE_V)) {
		if (scause == SCAUSE_SPF) { // CoW：PTE 存在且有效，写缺页错误
			// 没必要检查 W 了，肯定是没有的
			LOG_DEBUG("CoW at 0x%lx\n", bad_addr);
			/* Lab5 Task4 */

		} else {
			LOG_WARNING("PTE permission error: va 0x%lx\n",
				    bad_addr);
			goto bad;
		}
	} else { // Demand Paging：PTE 不存在或无效
		LOG_DEBUG("Demand Paging at 0x%lx\n", bad_addr);
		/* Lab5 Task2 */

	}
	return;

bad:
	PANIC("Unhandled trap: scause = %s (0x%" PRIx64 "), sepc = 0x%" PRIx64
	      ", stval = 0x%" PRIx64 "\n",
	      scause_str(regs->scause), regs->scause, regs->sepc, regs->stval);
}

void trap_handler(struct pt_regs *regs)
{
	switch (regs->scause) {
	/* Lab1 Task4 */
	case SCAUSE_SSI:
		do_ssip();
		break;
	case SCAUSE_STI:
		do_stip();
		break;
	case SCAUSE_ECALL_U:
		do_ecall_u(regs);
		break;
	case SCAUSE_IPF:
	case SCAUSE_LPF:
	case SCAUSE_SPF:
		do_page_fault(regs);
		break;
	default:
		PANIC("Unhandled trap: scause = %s (0x%" PRIx64
		      "), sepc = 0x%" PRIx64 ", stval = 0x%" PRIx64 "\n",
		      scause_str(regs->scause), regs->scause, regs->sepc,
		      regs->stval);
	}
	/* Lab2 Task4 */
}
