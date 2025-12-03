#include <csr.h>
#include <proc.h>
#include <binfmts.h>
#include <elf.h>
#include <private_kdefs.h>
#include <mm.h>
#include <printk.h>
#include <string.h>
#include <vm.h>
#include <log.h>

void start_thread(struct pt_regs *regs, unsigned long pc, unsigned long sp)
{
	LOG_DEBUG("pt_regs at %p\n", regs);
	regs->sstatus = SSTATUS_SPIE | SSTATUS_UXL_64;
	regs->sepc = pc;
	regs->sp = sp;
}

static inline uint64_t flags_phdr_to_pte(Elf64_Word p_flags)
{
	uint64_t perm = 0;

	if (p_flags & PF_X)
		perm |= PTE_X;
	if (p_flags & PF_W)
		perm |= PTE_W;
	if (p_flags & PF_R)
		perm |= PTE_R;

	return perm;
}

// int load_elf_binary(void *file, struct task_struct *task)
// {
// 	Elf64_Ehdr *ehdr = (Elf64_Ehdr *)file;

// 	/* Lab4 Task3 */

// 	// user stack
// 	void *user_stack = alloc_page();
// 	create_mapping(/* Lab4 Task3 */ NULL, NULL, NULL, 0, 0);

// 	start_thread(/* Lab4 Task3 */ NULL, 0, 0);

// 	LOG_DEBUG("ELF loaded: entry = %p, PID = %d\n", (void *)ehdr->e_entry,
// 		  task->pid);
// 	return 0;
// }





int load_elf_binary(void *file, struct task_struct *task)
{
    Elf64_Ehdr *eheader = (Elf64_Ehdr *)file;

    /* 1. 确保独立的页表 (Task 1) */
    if (task->pgd == swapper_pg_dir) {
        task->pgd = copy_pgd(swapper_pg_dir);
    }

    /* 2. 遍历 Program eHeader Table */
    for (int k = 0; k < eheader->e_phnum; k++) {
        // 定位当前段头
        Elf64_Phdr *seg = (Elf64_Phdr *)((uint8_t *)file + eheader->e_phoff + k * eheader->e_phentsize);

        // 过滤：只加载 PT_LOAD 且大小有效的段
        if (seg->p_type != PT_LOAD || seg->p_memsz <= 0) {
            continue;
        }

        // 计算页内偏移
        uint64_t offset_in_page = seg->p_vaddr - PGROUNDDOWN(seg->p_vaddr);

        // 计算该段总共需要多少个物理页
        uint64_t count_pages = PGROUNDUP(seg->p_memsz + offset_in_page) / PGSIZE;

        // 逐页处理
        for (uint64_t page_idx = 0; page_idx < count_pages; page_idx++) {
            void *virt_addr; 
            void *phys_addr = alloc_page(); 
            
            memset(phys_addr, 0, PGSIZE);

            // 复制数据逻辑：严格保留原代码的分支结构
            if (page_idx == 0) {
                memcpy(phys_addr + offset_in_page, file + seg->p_offset, PGSIZE - offset_in_page);
                virt_addr = (void *)seg->p_vaddr;
            } else {
                // 计算复制长度
                uint64_t cp_size = (page_idx == count_pages - 1) ? 
                                   seg->p_filesz - ((count_pages - 1) * PGSIZE - offset_in_page) : 
                                   PGSIZE;
                
                memcpy(phys_addr, file + seg->p_offset + page_idx * PGSIZE - offset_in_page, cp_size);
                virt_addr = (void *)(seg->p_vaddr + page_idx * PGSIZE - offset_in_page);
            }

            // 权限位转换 (内联处理，替代 flags_phdr_to_pte)
            uint64_t map_flags = PTE_V | PTE_A | PTE_D | PTE_U;
            if (seg->p_flags & PF_X) map_flags |= PTE_X;
            if (seg->p_flags & PF_W) map_flags |= PTE_W;
            if (seg->p_flags & PF_R) map_flags |= PTE_R;

            // 建立映射
            create_mapping(task->pgd, virt_addr, (void *)VA2PA(phys_addr), PGSIZE, map_flags);
        }
    }

    /* 3. 处理用户栈 */
    void *stack_mem = alloc_page();
    memset(stack_mem, 0, PGSIZE);
    
    // 映射栈
    create_mapping(task->pgd, (void *)(VM_USER_STACK_TOP - PGSIZE), 
                   (void *)VA2PA(stack_mem), PGSIZE, 
                   PTE_V | PTE_R | PTE_W | PTE_A | PTE_D | PTE_U);

    /* 4. 设置上下文 */
    task->user_sp = (void *)VM_USER_STACK_TOP;
    start_thread(task_pt_regs(task), eheader->e_entry, (unsigned long)task->user_sp);

    LOG_DEBUG("ELF loaded: entry = %p, PID = %d, user_sp = %p\n", 
              (void *)eheader->e_entry, task->pid, task->user_sp);
    
    return 0;
}