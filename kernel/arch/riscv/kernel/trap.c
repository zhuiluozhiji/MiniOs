#include "vm.h"
#include <proc.h>
#include <printk.h>
#include <sbi.h>
#include <csr.h>
#include <private_kdefs.h>
#include <log.h>
#include <sched.h>
#include <stdint.h>
#include <syscall.h>
#include <vma.h>
#include <trap.h>
#include <mm.h>
#include <string.h>


#define PA2PPN(pa) ((uint64_t)(pa) >> 12)
#define INTO_PTE(ppn, perm) ((((uint64_t)(ppn)) << 10) | (perm))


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

void do_stip(void)
{
	/* Lab1 Task4 */
	// 处理：把下次时钟中断设置到一秒后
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
	uint64_t sepc = regs->sepc;
	LOG_DEBUG(
		"do_page_fault ENTRY: scause=%lu (%s) stval=0x%lx sepc=0x%lx pid=%" PRIu64,
		scause, scause_str(scause), bad_addr, sepc, current->pid);

	struct vm_area_struct *vma = find_vma(&curr->mm, bad_addr);
	pgd_t *pgtbl = curr->mm.pgd;
	uint64_t *ptep = walk_pgd(pgtbl, bad_addr);

	// 检查 VMA 存在且权限正确
	if (!vma) {
		LOG_ERR("VMA not found error: va 0x%lx\n", bad_addr);
		// VMA 不存在，运行时错误，直接杀死进程
		do_exit(-1);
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
			// 获取物理页
			void *old_page = (void *)PA2VA(PTE2PA(*ptep));
			int ref_cnt = refcnt_page(old_page);

			// 判断引用计数
			if (ref_cnt < 0) {
				LOG_WARNING("Invalid page ref_cnt: va 0x%lx\n",
					    bad_addr);
				goto bad;
			}

			if (ref_cnt > 1) {
				// 多个引用，需要分配新页并拷贝内容
				void *new_page = alloc_page();
				memcpy(new_page, old_page, PGSIZE);

				// 更新页表项
				uint64_t flags = (*ptep & 0x3FF) | PTE_W;
				*ptep = INTO_PTE(PA2PPN(VA2PA(new_page)), flags);
				asm volatile("sfence.vma %0" ::"r"(bad_addr)
					     : "memory");

				// 释放旧页引用
				put_page(old_page);
			} else {
				// 仅当前进程使用，直接设置可写
				*ptep |= PTE_W;
				asm volatile("sfence.vma %0" ::"r"(bad_addr)
					     : "memory");
			}
		} else {
			LOG_WARNING("PTE permission error: va 0x%lx\n",
				    bad_addr);
			uint64_t pte = *ptep;
			LOG_ERR("Dump PTE: 0x%lx, VMA [0x%lx,0x%lx) flags=0x%lx\n",
				pte, vma->vm_start, vma->vm_end, vma->vm_flags);
			LOG_ERR("vm_start: 0x%lx\n", vma->vm_start);
			LOG_ERR("vm_end: 0x%lx\n", vma->vm_end);
			LOG_ERR("vm_flags: 0x%lx\n", vma->vm_flags);
			LOG_ERR("vm_pgoff: 0x%lx\n", vma->vm_pgoff);
			LOG_ERR("vm_filesz: 0x%lx\n", vma->vm_filesz);
			LOG_ERR("vm_file: 0x%lx\n", vma->vm_file);

			LOG_ERR("PTE bits: U=%d R=%d W=%d X=%d V=%d\n",
				(pte & PTE_U) ? 1 : 0, (pte & PTE_R) ? 1 : 0,
				(pte & PTE_W) ? 1 : 0, (pte & PTE_X) ? 1 : 0,
				(pte & PTE_V) ? 1 : 0);
			// 具体检查 PTE 权限
			if (scause == SCAUSE_IPF && !(*ptep & PTE_X)) {
				LOG_ERR("Instruction fetch from non-executable page at 0x%lx\n",
					bad_addr);
			} else if (scause == SCAUSE_LPF && !(*ptep & PTE_R)) {
				LOG_ERR("Load from non-readable page at 0x%lx\n",
					bad_addr);
			} else if (scause == SCAUSE_SPF && !(*ptep & PTE_W)) {
				LOG_ERR("Store to non-writable page at 0x%lx\n",
					bad_addr);
			} else {
				LOG_ERR("Unknown page fault at 0x%lx with scause %lu\n",
					bad_addr, scause);
			}
			goto bad;
		}
	} else { // Demand Paging：PTE 不存在或无效
		LOG_DEBUG("Demand Paging at 0x%lx\n", bad_addr);
		/* Lab5 Task2 */
		// 分配一页物理内存
		void *virtual_address_of_alloced_physical_memory = alloc_page();
		if (!virtual_address_of_alloced_physical_memory) {
			LOG_ERR("Out of memory when alloc_page for va 0x%lx\n",
				bad_addr);
			do_exit(-1);
		}

		memset(virtual_address_of_alloced_physical_memory, 0, PGSIZE);

		/* 如果该 VMA 来自文件映射，从 vm_file/vm_pgoff/vm_filesz 拷贝数据到新页 */
		if (vma->vm_file) {
			const uint64_t page_va = PGROUNDDOWN(bad_addr);
			const uint64_t page_off_in_seg =
				page_va - vma->vm_start;
			const uint64_t file_off =
				vma->vm_pgoff + page_off_in_seg;
			const uint8_t *file_base =
				(const uint8_t *)vma->vm_file;
			uint64_t bytes_left_in_file = 0;
			if (vma->vm_filesz > page_off_in_seg)
				bytes_left_in_file =
					vma->vm_filesz - page_off_in_seg;
			uint64_t copy_bytes = bytes_left_in_file > PGSIZE ?
						      PGSIZE :
						      bytes_left_in_file;
			if (copy_bytes > 0) {
				memcpy(virtual_address_of_alloced_physical_memory,
				       file_base + file_off, copy_bytes);
			}
			/* 超出 filesz 的部分已经由上面的 memset 清零 */
			LOG_DEBUG(
				"page fill from file: va=0x%lx file_off=0x%lx copy=%lu\n",
				page_va, file_off, copy_bytes);
		}

		// 更新页表项
		uint64_t perm = PTE_V | PTE_U | PTE_A | PTE_D;
		if (vma->vm_flags & VM_READ)
			perm |= PTE_R;
		if (vma->vm_flags & VM_WRITE)
			perm |= PTE_W;
		if (vma->vm_flags & VM_EXEC)
			perm |= PTE_X;

		const uint64_t start_va = PGROUNDDOWN(bad_addr);

		create_mapping(
			pgtbl, (void *)start_va,
			(void *)VA2PA(
				virtual_address_of_alloced_physical_memory),
			PGSIZE, perm);
		asm volatile("sfence.vma %0, zero" ::"r"(start_va) : "memory");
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