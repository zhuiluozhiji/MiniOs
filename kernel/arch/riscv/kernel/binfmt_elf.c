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

/* Lab 5: 引入 do_mmap 外部声明 */
extern uint64_t do_mmap(struct mm_struct *mm, uint64_t addr, uint64_t len,
                        uint64_t vm_pgoff, uint64_t vm_filesz, uint64_t flags,
                        void *file);

void start_thread(struct pt_regs *regs, unsigned long pc, unsigned long sp)
{
    LOG_DEBUG("pt_regs at %p\n", regs);
    regs->sstatus = SSTATUS_SPIE | SSTATUS_UXL_64;
    regs->sepc = pc;
    regs->sp = sp;
}



// 将静态的 ELF 文件内容转化为进程虚拟地址空间中可执行的内存映像。
int load_elf_binary(void *file, struct task_struct *task)
{
    Elf64_Ehdr *eheader = (Elf64_Ehdr *)file;

    /* 1. 确保独立的页表 (Task 1) */
    if (task->mm.pgd == swapper_pg_dir) {//说明它还没有独立的用户空间。调用 copy_pgd 为其分配一个新的页目录表。
        task->mm.pgd = copy_pgd(swapper_pg_dir);
        /* [Lab 5 Task 1/2] 初始化 mm_struct */
        // 将 pgd 指针同步到 mm 结构中，并初始化 VMA 链表
        task->mm.pgd = task->mm.pgd;
        INIT_LIST_HEAD(&task->mm.mmap);
        //初始化 VMA 链表：INIT_LIST_HEAD 初始化 mm.mmap。这是后续所有按需加载的基础，因为所有的内存区域都要挂在这个链表上。
    }

    /* 2. 遍历 Program Header Table */
    for (int k = 0; k < eheader->e_phnum; k++) {
        // 定位当前段头
        Elf64_Phdr *seg = (Elf64_Phdr *)((uint8_t *)file + eheader->e_phoff + k * eheader->e_phentsize);

        // 过滤：只加载 PT_LOAD 且大小有效的段
        if (seg->p_type != PT_LOAD || seg->p_memsz <= 0) {
            continue;
        }

        /* [Lab 5 Task 2] 实现按需加载：不再分配物理页，改为创建 VMA */
        
        // 2.1 转换权限标志 (ELF Flags -> VMA Flags)
        uint64_t vm_flags = 0;
        if (seg->p_flags & PF_R) vm_flags |= VM_READ;
        if (seg->p_flags & PF_W) vm_flags |= VM_WRITE;
        if (seg->p_flags & PF_X) vm_flags |= VM_EXEC;

        // 2.2 计算页对齐的地址范围
        // VMA 管理要求地址必须页对齐
        uint64_t vaddr_start = PGROUNDDOWN(seg->p_vaddr);
        uint64_t vaddr_end = PGROUNDUP(seg->p_vaddr + seg->p_memsz);
        uint64_t vma_len = vaddr_end - vaddr_start;

        // 2.3 计算文件偏移的修正
        // 因为 vaddr 向下对齐了，文件偏移也需要相应调整，以保持数据对应关系
        uint64_t offset_in_page = seg->p_vaddr - vaddr_start;
        uint64_t file_offset_aligned = seg->p_offset - offset_in_page;

        // 2.4 调用 do_mmap 注册 VMA
        // 注意：vm_filesz 也需要包含偏移量，以便 Page Fault 处理时判断边界
        do_mmap(&task->mm, 
                vaddr_start, 
                vma_len, 
                file_offset_aligned, 
                seg->p_filesz + offset_in_page, 
                vm_flags, 
                file);
    }

    /* 3. 处理用户栈 [Lab 5 Task 2] */
    // 同样改为按需加载 (匿名映射)
    //匿名映射：栈不对应磁盘上的任何文件，所以 file 参数传 NULL，文件偏移和大小都是 0。
    uint64_t stack_flags = VM_READ | VM_WRITE;
    do_mmap(&task->mm, 
            VM_USER_STACK_TOP - PGSIZE, 
            PGSIZE, 
            0, 0, // 匿名映射，无文件偏移
            stack_flags, 
            NULL); // file = NULL 表示匿名映射

    /* 4. 设置上下文 */
    task->user_sp = (void *)VM_USER_STACK_TOP;

    start_thread(task_pt_regs(task), eheader->e_entry, (unsigned long)task->user_sp);

    LOG_DEBUG("ELF loaded: entry = %p, PID = %d, user_sp = %p\n", 
              (void *)eheader->e_entry, task->pid, task->user_sp);
    
    return 0;
}