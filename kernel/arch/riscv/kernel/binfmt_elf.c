#include <csr.h>
#include <proc.h>
#include <binfmts.h>
#include <elf.h>
#include <private_kdefs.h>
#include <mm.h>
#include <printk.h>
#include <string.h>
#include <vma.h>  // 需要包含 VMA 定义
#include <vm.h>
#include <log.h>

// 声明外部函数
extern uint64_t do_mmap(struct mm_struct *mm, uint64_t addr, uint64_t len,
             uint64_t vm_pgoff, uint64_t vm_filesz, uint64_t flags,
             void *file);
extern uint64_t VA2PA(void *va);
extern pgd_t *swapper_pg_dir;
extern pgd_t *copy_pgd(pgd_t *old_pgd);
extern void start_thread(struct pt_regs *regs, unsigned long pc, unsigned long sp);

int load_elf_binary(void *file, struct task_struct *task)
{
    Elf64_Ehdr *eheader = (Elf64_Ehdr *)file;

    /* 1. 确保独立的页表 (Task 1) */
    if (task->pgd == swapper_pg_dir) {
        task->pgd = copy_pgd(swapper_pg_dir);
        // Lab 5: 初始化 VMA 链表 (如果之前没有初始化)
        INIT_LIST_HEAD(&task->mm.mmap);
        task->mm.pgd = task->pgd;
    }

    /* 2. 遍历 Program Header Table */
    for (int k = 0; k < eheader->e_phnum; k++) {
        Elf64_Phdr *seg = (Elf64_Phdr *)((uint8_t *)file + eheader->e_phoff + k * eheader->e_phentsize);

        if (seg->p_type != PT_LOAD || seg->p_memsz <= 0) {
            continue;
        }

        /* Lab5 Task2: 按需加载 (Demand Paging) */
        // 将 ELF 标志转换为 VMA 标志 (VM_*)
        uint64_t vm_flags = 0;
        if (seg->p_flags & PF_R) vm_flags |= VM_READ;
        if (seg->p_flags & PF_W) vm_flags |= VM_WRITE;
        if (seg->p_flags & PF_X) vm_flags |= VM_EXEC;

        // 计算对齐后的地址范围
        uint64_t vaddr_start = PGROUNDDOWN(seg->p_vaddr);
        uint64_t vaddr_end = PGROUNDUP(seg->p_vaddr + seg->p_memsz);
        uint64_t length = vaddr_end - vaddr_start;

        // 计算段在文件中的偏移 (相对于页对齐的起始地址)
        // 注意：do_mmap 需要记录文件偏移，以便 Page Fault 时能找到数据
        // 因为 seg->p_vaddr 可能未对齐，我们需要找到对应的文件对齐位置
        uint64_t offset_in_page = seg->p_vaddr - vaddr_start;
        uint64_t file_offset_aligned = seg->p_offset - offset_in_page;

        // 创建 VMA，不分配物理页
        do_mmap(&task->mm, 
                vaddr_start,            // 起始地址 (页对齐)
                length,                 // 长度 (页对齐)
                file_offset_aligned,    // 文件偏移 (页对齐)
                seg->p_filesz + offset_in_page, // 文件大小 (包含偏移)
                vm_flags,               // 权限
                file);                  // 文件指针 (ELF 镜像地址)
    }

    /* 3. 处理用户栈 (Lab5 Task2) */
    // 用户栈也是按需分配，这里只注册 VMA
    // 匿名映射：file = NULL, vm_filesz = 0
    uint64_t stack_flags = VM_READ | VM_WRITE | VM_EXEC; // 栈通常可读写，有时可执行
    do_mmap(&task->mm, 
            VM_USER_STACK_TOP - PGSIZE, // 起始地址
            PGSIZE,                     // 大小
            0, 0,                       // 偏移和文件大小
            stack_flags, 
            NULL);                      // 匿名映射

    /* 4. 设置上下文 */
    task->user_sp = (void *)VM_USER_STACK_TOP;
    start_thread(task_pt_regs(task), eheader->e_entry, (unsigned long)task->user_sp);

    LOG_DEBUG("ELF loaded (Demand Paging): entry = %p, PID = %d\n", 
              (void *)eheader->e_entry, task->pid);
    
    return 0;
}