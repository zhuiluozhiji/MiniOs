#include <csr.h>
#include <proc.h>
#include <binfmts.h>
#include <elf.h>
#include <private_kdefs.h>
#include <mm.h>
#include <printk.h>
#include <stdint.h>
#include <string.h>
#include <vma.h>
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




//将静态的 ELF 文件内容转化为进程虚拟地址空间中可执行的内存映像。
int load_elf_binary(void *file, struct task_struct *task)
{
    
    Elf64_Ehdr *eheader = (Elf64_Ehdr *)file;

    /* 1. 确保独立的页表 (Task 1) */
    if (task->pgd == swapper_pg_dir) {//首先检查 task->pgd 是否指向内核全局页表 (swapper_pg_dir)
        task->pgd = copy_pgd(swapper_pg_dir);//调用 copy_pgd() 进行深拷贝，实现 用户地址空间隔离 (Task 1) 
    }
    //确保后续的内存映射是在一个独立且安全的页表 (task->pgd) 中进行的。

    /* 2. 遍历 Program eHeader Table */
    for (int k = 0; k < eheader->e_phnum; k++) {
        // 定位当前段头
        Elf64_Phdr *seg = (Elf64_Phdr *)((uint8_t *)file + eheader->e_phoff + k * eheader->e_phentsize);
//eheader->e_phoff:程序头表 (PHT) 在文件中的起始字节偏移量。
        // 过滤：只加载 PT_LOAD 且大小有效的段
        if (seg->p_type != PT_LOAD || seg->p_memsz <= 0) {
            continue;
        }
/*
seg->p_vaddr: 用户虚拟地址。该段在用户进程地址空间中的起始地址。
	/* Lab4 Task3 */
	/* Lab5 Task2 */
	
	// user stack
	uint64_t user_stack_size = PGSIZE;
	do_mmap(/* Lab5 Task2*/ NULL, 0, 0, 0, 0, 0, NULL);

*/
        // 计算页内偏移
        uint64_t offset_in_page = seg->p_vaddr - PGROUNDDOWN(seg->p_vaddr);

        // 计算该段总共需要多少个物理页
        uint64_t count_pages = PGROUNDUP(seg->p_memsz + offset_in_page) / PGSIZE;

        // 逐页处理
        for (uint64_t page_idx = 0; page_idx < count_pages; page_idx++) {
            // A. 分配物理页，清零
            void *virt_addr; 
            void *phys_addr = alloc_page(); // 他是内核虚拟地址！
            
            memset(phys_addr, 0, PGSIZE);//// BSS 段处理

            // B. 复制数据逻辑：严格保留原代码的分支结构(处理对齐问题)
            if (page_idx == 0) {// 首页: 从 phys_addr + offset_in_page 处开始写入，确保数据对应 seg->p_vaddr 的非对齐起始点。
                memcpy(phys_addr + offset_in_page, file + seg->p_offset, PGSIZE - offset_in_page);
                virt_addr = (void *)seg->p_vaddr;
            } else {// 
                // 计算复制长度
                uint64_t cp_size = (page_idx == count_pages - 1) ? 
                                   seg->p_filesz - ((count_pages - 1) * PGSIZE - offset_in_page) : 
                                   PGSIZE;
                
                memcpy(phys_addr, file + seg->p_offset + page_idx * PGSIZE - offset_in_page, cp_size);
                virt_addr = (void *)(seg->p_vaddr + page_idx * PGSIZE - offset_in_page);//这确保了 virt_addr 最终指向的是一个 页对齐 的地址
            }

            // C. 权限设置:权限位转换 (内联处理，替代 flags_phdr_to_pte)
            uint64_t map_flags = PTE_V | PTE_A | PTE_D | PTE_U;
            //根据 seg->p_flags（来自 ELF 文件），将读、写、执行权限位（PF_R/W/X）设置到 map_flags 中。
            if (seg->p_flags & PF_X) map_flags |= PTE_X;
            if (seg->p_flags & PF_W) map_flags |= PTE_W;
            if (seg->p_flags & PF_R) map_flags |= PTE_R;

            // 建立映射:
/*
task->pgd：目标进程的根页表。

virt_addr：用户虚拟地址 (VA)。

VA2PA(phys_addr)：新分配物理页的物理地址 (PA)。
*/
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