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
#include <fs.h> 

extern uint64_t do_mmap(struct mm_struct *mm, uint64_t addr, uint64_t len,
                        uint64_t vm_pgoff, uint64_t vm_filesz, uint64_t flags,
                        void *file);

extern int64_t file_open(struct files_struct *files, const char *path, int flags);
extern struct file *find_file_by_fd(struct files_struct *files, int fd);

static int kernel_read(struct file *file, void *buf, uint64_t len) {
    if (file && file->read) return file->read(file, buf, len);
    return -1;
}

void start_thread(struct pt_regs *regs, unsigned long pc, unsigned long sp)
{
    regs->sstatus = SSTATUS_SPIE | SSTATUS_UXL_64;
    regs->sepc = pc;
    regs->sp = sp;
}

int load_elf_binary(const char *path, struct task_struct *task)
{
    // 1. 打开文件
    int fd = file_open(&task->files, path, 0);
    struct file *f = find_file_by_fd(&task->files, fd);
    if (!f) {
        LOG_ERR("load_elf_binary: failed to open %s\n", path);
        return -1;
    }

    // 2. 读取 ELF Header
    Elf64_Ehdr eheader;
    if (kernel_read(f, &eheader, sizeof(eheader)) != sizeof(eheader)) {
        LOG_ERR("load_elf_binary: read ehdr failed\n");
        return -1;
    }

    if (memcmp(eheader.e_ident, ELFMAG, SELFMAG) != 0) {
        LOG_ERR("load_elf_binary: invalid ELF magic\n");
        return -1;
    }

    // 3. 清理旧的地址空间
    if (task->mm.pgd != swapper_pg_dir) {
        free_vma(&task->mm);
        pgd_t *old_pgd = task->mm.pgd;
        task->mm.pgd = copy_pgd(swapper_pg_dir);
        
        if (task == current) {
            csr_write(satp, SATP_MODE_SV39 | (SATP_PA2PPN(VA2PA(task->mm.pgd)) & 0xFFFFFFFFFFF));
            asm volatile("sfence.vma");
        }
        
        free_pgd(old_pgd);
        INIT_LIST_HEAD(&task->mm.mmap);
    } else {
        task->mm.pgd = copy_pgd(swapper_pg_dir);
        INIT_LIST_HEAD(&task->mm.mmap);
    }

    // 4. 加载 Program Headers
    uint64_t ph_size = eheader.e_phnum * eheader.e_phentsize;
    void *ph_buf = alloc_page(); 
    if (!ph_buf) return -1;

    if (f->lseek) f->lseek(f, eheader.e_phoff, SEEK_SET);
    kernel_read(f, ph_buf, ph_size);

    for (int k = 0; k < eheader.e_phnum; k++) {
        Elf64_Phdr *seg = (Elf64_Phdr *)((uint8_t *)ph_buf + k * eheader.e_phentsize);

        if (seg->p_type != PT_LOAD || seg->p_memsz <= 0) continue;

        uint64_t vm_flags = 0;
        if (seg->p_flags & PF_R) vm_flags |= VM_READ;
        if (seg->p_flags & PF_W) vm_flags |= VM_WRITE;
        if (seg->p_flags & PF_X) vm_flags |= VM_EXEC;

        uint64_t vaddr_start = PGROUNDDOWN(seg->p_vaddr);
        uint64_t vaddr_end = PGROUNDUP(seg->p_vaddr + seg->p_memsz);
        uint64_t vma_len = vaddr_end - vaddr_start;
        uint64_t offset_in_page = seg->p_vaddr - vaddr_start;
        uint64_t file_offset_aligned = seg->p_offset - offset_in_page;

        do_mmap(&task->mm, 
                vaddr_start, 
                vma_len, 
                file_offset_aligned, 
                seg->p_filesz + offset_in_page, 
                vm_flags, 
                f); 
    }
    free_pages(ph_buf);

    // 5. 设置用户栈
    // 注册 VMA: [TOP-PGSIZE, TOP)
    do_mmap(&task->mm, VM_USER_STACK_TOP - PGSIZE, PGSIZE, 0, 0, VM_READ | VM_WRITE, NULL);

    // 分配物理页并清零
    void *stack_page = alloc_page();
    memset(stack_page, 0, PGSIZE);

    // [关键修改] 加大预留空间，防止越界访问
    // 预留 256 字节。PGSIZE - 256
    // 这样 0(sp) 到 255(sp) 都是有效的（且为 0）
    uint64_t offset = 256;
    uint64_t *sp_ptr = (uint64_t *)((uint64_t)stack_page + PGSIZE - offset);
    
    // 初始化参数: argc=0, argv[0]=NULL, envp[0]=NULL
    sp_ptr[0] = 0; 
    sp_ptr[1] = 0; 
    sp_ptr[2] = 0;
    
    // 建立页表映射
    create_mapping(task->mm.pgd, 
                   (void *)(VM_USER_STACK_TOP - PGSIZE), 
                   (void *)VA2PA(stack_page), 
                   PGSIZE, 
                   PTE_V | PTE_U | PTE_R | PTE_W | PTE_D | PTE_A);

    // 6. 设置上下文
    // sp 指向 TOP - 256
    task->user_sp = (void *)(VM_USER_STACK_TOP - offset);
    
    start_thread(task_pt_regs(task), eheader.e_entry, (unsigned long)task->user_sp);
    
    return 0;
}