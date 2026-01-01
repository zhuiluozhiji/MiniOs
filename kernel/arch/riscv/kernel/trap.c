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
// 确保包含 fs.h
#include <fs.h>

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

	// 1. 检查 VMA 存在且权限正确
	if (!vma) {
		LOG_ERR("VMA not found error: va 0x%lx\n", bad_addr);
		do_exit(-1);
	}
	if (scause == SCAUSE_SPF && !(vma->vm_flags & VM_WRITE)) {
		LOG_WARNING("VMA permission error: Write to NO area 0x%lx\n", bad_addr);
		goto bad;
	}
	if (scause == SCAUSE_IPF && !(vma->vm_flags & VM_EXEC)) {
		LOG_WARNING("VMA permission error: Exec NX area 0x%lx\n", bad_addr);
		goto bad;
	}
	if (scause == SCAUSE_LPF && !(vma->vm_flags & VM_READ)) {
		LOG_WARNING("VMA permission error: Read to NO area 0x%lx\n", bad_addr);
		goto bad;
	}

    // 2. 检查页表项是否存在 (PTE_V)
	if (ptep && (*ptep & PTE_V)) {
        // === Copy On Write (CoW) 处理 ===
		if (scause == SCAUSE_SPF) { 
			// LOG_DEBUG("CoW at 0x%lx\n", bad_addr);
            
            // a. 获取原物理页的内核虚拟地址
            void *pa_kva = (void *)PA2VA(PTE2PA(*ptep));

            // b. 检查引用计数
            if (refcnt_page(pa_kva) > 1) {
                // Case 1: 共享页面 (RefCnt > 1)，需要复制
                void *new_page_kva = alloc_page();
                if (!new_page_kva) {
                    LOG_ERR("COW: failed to allocate new page\n");
                    goto bad;
                }

                memcpy(new_page_kva, pa_kva, PGSIZE);
                put_page(pa_kva); // 减少原页引用计数

                // 构造新权限
                uint64_t perm = PTE_V | PTE_U | PTE_A | PTE_D;
                if (vma->vm_flags & VM_READ) perm |= PTE_R;
                if (vma->vm_flags & VM_WRITE) perm |= PTE_W;
                if (vma->vm_flags & VM_EXEC) perm |= PTE_X;

                // 更新 PTE 指向新页
                *ptep = PTE_PA2PPN(VA2PA(new_page_kva)) | perm;
            } else {
                // Case 2: 独占页面 (RefCnt == 1)，直接恢复写权限
                if (vma->vm_flags & VM_WRITE) {
                    *ptep |= PTE_W;
                    *ptep |= PTE_D;
                } else {
                    goto bad;
                }
            }

            // c. 刷新 TLB
            asm volatile("sfence.vma");
            return;
		} else { 
            // 权限错误 (如尝试写只读页面但不是 CoW 场景)
            LOG_WARNING("PTE permission error: va 0x%lx\n", bad_addr);
			goto bad;
		}
	} else { 
        // === Demand Paging (缺页加载) 处理 ===
		// LOG_DEBUG("Demand Paging at 0x%lx\n", bad_addr);
        
        // a. 分配新物理页
        void *new_page_kva = alloc_page();
        if (!new_page_kva) {
            LOG_ERR("Out of memory during demand paging\n");
            goto bad;
        }
        
        // b. 先清零页面 (处理 BSS 段、匿名页或文件不足一页的情况)
        memset(new_page_kva, 0, PGSIZE);

        // c. 如果 VMA 关联了文件，从文件系统读取数据
        if (vma->vm_file) {
            struct file *f = (struct file *)vma->vm_file;

            // 计算缺页地址对应的页起始地址
            uint64_t page_start_va = PGROUNDDOWN(bad_addr);
            // 计算该页在 VMA 中的偏移
            uint64_t page_offset_in_vma = page_start_va - vma->vm_start;
            
            // 确保没有越界访问文件 (vm_filesz 是文件大小)
            if (page_offset_in_vma < vma->vm_filesz) {
                // 计算需要读取的长度 (最多一页)
                uint64_t copy_len = vma->vm_filesz - page_offset_in_vma;
                if (copy_len > PGSIZE) copy_len = PGSIZE;
                
                // 计算文件中的绝对偏移 = 段在文件中的偏移 + 页在段中的偏移
                uint64_t file_offset = vma->vm_pgoff + page_offset_in_vma;

                // [关键修改] 调用文件系统接口读取
                if (f->lseek && f->read) {
                    f->lseek(f, file_offset, SEEK_SET);
                    // 读取到内核缓冲区 (new_page_kva)
                    f->read(f, new_page_kva, copy_len);
                }
            }
        } else {
            // 如果没有文件 (匿名映射)，前面 memset 已经置 0 了
        }
        
        // d. 构造 PTE 权限
        uint64_t pte_flags = PTE_V | PTE_U | PTE_A | PTE_D;
        if (vma->vm_flags & VM_READ) pte_flags |= PTE_R;
        if (vma->vm_flags & VM_WRITE) pte_flags |= PTE_W;
        if (vma->vm_flags & VM_EXEC) pte_flags |= PTE_X;

        // e. 建立映射
        create_mapping(pgtbl, (void *)PGROUNDDOWN(bad_addr), 
                       (void *)VA2PA(new_page_kva), PGSIZE, pte_flags);
        
        // f. 刷新 TLB
        asm volatile("sfence.vma");
        return;
    }

bad:
	PANIC("Unhandled trap: scause = %s (0x%" PRIx64 "), sepc = 0x%" PRIx64
	      ", stval = 0x%" PRIx64 "\n",
	      scause_str(regs->scause), regs->scause, regs->sepc, regs->stval);
}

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
            // 捕获所有未处理的异常，通常是致命错误
            // 打印错误信息，然后进入死循环
            // LOG_ERR("existing trap is unhandled! : scause = %s (0x%" PRIx64
            //     "), sepc = 0x%" PRIx64 ", stval = 0x%" PRIx64 "\n",
            //     scause_str(regs->scause), regs->scause, regs->sepc,
            //     regs->stval);
            // // 致命错误，进入死循环等待 GDB 介入或重启
            // for (;;)
            //     ;
    }

}
