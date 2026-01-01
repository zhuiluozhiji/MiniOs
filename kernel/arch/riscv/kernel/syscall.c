#include <private_kdefs.h>
#include <trap.h>
#include <stdnoreturn.h>
#include <log.h>
#include <stdint.h>
#include <mm.h>
#include <string.h>
#include <vm.h>
#include <syscall.h>
#include <syscall_table.h>
#include <proc.h>
#include <sbi.h>
#include <printk.h>
#include <csr.h>
#include <fs.h>
#include <vfs.h>


extern int load_elf_binary(const char *path, struct task_struct *task);
extern void release_task(struct task_struct *task);

// 辅助：从用户态拷贝数据 (如果之前没有定义，请添加)
static void copy_from_user_safe(void *dst, const void *src, size_t len) {
    csr_set(sstatus, SSTATUS_SUM);
    memcpy(dst, src, len);
    csr_clear(sstatus, SSTATUS_SUM);
}


#define PTE_GET_PA(pte) (((uint64_t)(pte) >> 10) << 12)

// static uint64_t UVA2PA(const void *va)
// {
// 	/* Lab4 Task5 */
// 	return 0;
// }





// //把用户态的虚拟地址转换为物理地址。
// static uint64_t UVA2PA(const void *va)
// {
//     /* Lab4 Task5 */
//     const uint64_t u_vaddr = (uint64_t)va;          // 将传入的用户虚拟地址转换为64位整数
//     const pgd_t *root_pgtbl = current->pgd;         // 获取当前进程的页目录（根页表）

//     // L2 Page Table Lookup (二级页表查找)
//     // 根据虚拟地址的 VPN[2]（最高级别页表索引）从根页表中取出对应的页表项
//     const uint64_t l2_pte = root_pgtbl[VA2VPN2(u_vaddr)];
//     if (!(l2_pte & PTE_V)) {                         // 检查该页表项是否有效（PTE_V位）
//         LOG_ERR("PTE2 is invalid !\n");
//         return 0;                                    // 无效则返回0表示失败
//     }

//     // L1 Page Table Lookup (一级页表查找)
//     // 根据 L2 页表项中的物理页框地址，将其转换为虚拟地址后访问 L1 页表
//     const uint64_t *l1_pgtbl = (uint64_t *)PA2VA(PTE2PA(l2_pte));
//     // 取出 L1 页表中虚拟地址对应的页表项
//     const uint64_t l1_pte = l1_pgtbl[VA2VPN1(u_vaddr)];
//     if (!(l1_pte & PTE_V)) {                         // 检查有效性
//         LOG_ERR("PTE1 is invalid !\n");
//         return 0;
//     }

//     // L0 Page Table Lookup (零级页表查找)
//     // 同理，解析 L1 页表项指向的物理页框，转换为虚拟地址访问 L0 页表
//     const uint64_t *l0_pgtbl = (uint64_t *)PA2VA(PTE2PA(l1_pte));
//     // 取出 L0 页表对应的页表项
//     const uint64_t l0_pte = l0_pgtbl[VA2VPN0(u_vaddr)];

//     if (!(l0_pte & PTE_V)) {                         // 再次检查页表项有效性
//         LOG_ERR("PTE0 is invalid !\n");
//         return 0;
//     }

//     // 计算最终物理地址
//     // 取出 L0 页表项中的物理页框基地址
//     const uint64_t phys_addr_base = PTE2PA(l0_pte);
//     // 返回物理地址 = 物理页框基地址 + 虚拟地址页内偏移(低十二位)
//     return phys_addr_base | (u_vaddr & (PGSIZE - 1));
// }
void ret_from_trap(void);

size_t copy_from_user(void *dst, const void *src, size_t len)
{
	if(!user_address(src))
		PANIC("%p is not user address\n", src);
	csr_set(sstatus, SSTATUS_SUM);
	// src 指向的用户态内存可能未映射，可能触发缺页异常，未正确实现时这里也会炸
	memcpy(dst, src, len);
	csr_clear(sstatus, SSTATUS_SUM);
	return len;
}




long sys_ni_syscall(const struct pt_regs *regs)
{
	(void)regs;
	PANIC("syscall: unsupported syscall\n");
}

long sys_openat(const struct pt_regs *regs)
{
	/* Bonus A */
	const char *user_path = (const char *)regs->a1;
	int flags = (int)regs->a2;
	
	// 在内核栈上分配缓冲区
	char kpath[256]; 
	
	// [修复] 从用户态拷贝字符串到内核态
	csr_set(sstatus, SSTATUS_SUM);
	
	// 手动拷贝字符串，防止 memcpy 无法处理未知的长度或页边界
	char *dst = kpath;
	const char *src = user_path;
	int i = 0;
	while (i < 255) {
		char c = *src++;
		*dst++ = c;
		if (c == '\0') break;
		i++;
	}
	kpath[255] = '\0'; // 确保截断

	csr_clear(sstatus, SSTATUS_SUM);

	// 传入内核空间的 kpath，此时 file_open 可以安全访问
	return file_open(&current->files, kpath, flags);
}

long sys_close(const struct pt_regs *regs)
{
	/* Bonus A */
	// a0: fd
	int fd = (int)regs->a0;
	// 调用 Task 1 中实现的 free_file
	return free_file(&current->files, fd);
}

long sys_read(const struct pt_regs *regs)
{
	(void)regs;
	/* Bonus A */
int fd = (int)regs->a0;
	void *buf = (void *)regs->a1;
	uint64_t len = regs->a2;

    // [DEBUG] 打印 fd 和 len，确认 syscall 被触发
    // printk("[DEBUG] sys_read called: fd=%d, len=%ld\n", fd, len);

	struct file *f = find_file_by_fd(&current->files, fd);

	if (!f) {
        // [DEBUG] 找不到文件对象，说明 file_init 可能没跑，或者 fd 传错了
        printk("[ERR] sys_read: fd %d not found in current->files!\n", fd);
		return -1;
    }

    if (!(f->perms & FILE_READABLE)) {
        printk("[ERR] sys_read: fd %d is not readable!\n", fd);
        return -1;
    }
    
    if (!f->read) {
        printk("[ERR] sys_read: fd %d has no read function!\n", fd);
        return -1;
    }

	return f->read(f, buf, len);
}

long sys_write(const struct pt_regs *regs)
{
	(void)regs;
	/* Bonus A */
	int fd = (int)regs->a0;
	const void *buf = (const void *)regs->a1;
	uint64_t len = regs->a2;

	struct file *f = find_file_by_fd(&current->files, fd);
	
	// 检查文件是否存在、是否有写权限、是否有写函数
	if (!f || !(f->perms & FILE_WRITABLE) || !f->write) {
		return -1;
	}

	return f->write(f, buf, len);
	return 0;
}



long sys_lseek(const struct pt_regs *regs)
{
	/* Bonus A */
	// a0: fd
	// a1: offset
	// a2: whence
	int fd = (int)regs->a0;
	int64_t offset = (int64_t)regs->a1;
	uint64_t whence = (uint64_t)regs->a2;

	struct file *f = find_file_by_fd(&current->files, fd);
	if (!f || !f->lseek) {
		return -1;
	}

	return f->lseek(f, offset, whence);
}

noreturn long sys_exit(const struct pt_regs *regs)
{
	int status = (int)regs->a0;
	do_exit(status);
	PANIC("should not be here!\n");
	__builtin_unreachable();
}

/* [关键修复] sys_write: 必须循环处理，防止跨页导致物理地址不连续 */
// long sys_write(const struct pt_regs *regs)
// {
//     unsigned fd = regs->a0;
//     const char *buf = (const char *)regs->a1;
//     size_t count = regs->a2;

//     if (fd != 1) {
//         LOG_ERR("sys_write: unsupported file descriptor: %u\n", fd);
//         return -1;
//     }
    
//     if (count == 0 || buf == NULL) return 0;

//     size_t sent = 0;
//     while (sent < count) {
//         // 1. 获取当前游标位置的虚拟地址
//         const char *current_va = buf + sent;
        
//         // 2. 转换为物理地址
//         uint64_t pa = UVA2PA(current_va);
//         if (pa == 0) return -1; // 地址非法

//         // 3. 计算当前页剩余空间
//         // 物理地址在页内的偏移 = 虚拟地址在页内的偏移
//         uint64_t page_offset = (uint64_t)current_va & (PGSIZE - 1);
//         size_t left_in_page = PGSIZE - page_offset;

//         // 4. 决定本次发送多少字节 (不能跨越页边界)
//         size_t to_send = count - sent;
//         if (to_send > left_in_page) {
//             to_send = left_in_page;
//         }

//         // 5. 调用 SBI
//         sbi_debug_console_write(to_send, pa, 0);

//         // 6. 更新游标
//         sent += to_send;
//     }

//     return sent;
// }






long sys_getpid(const struct pt_regs *regs)
{
	(void)regs;
	return current->pid;
}

long sys_clone(const struct pt_regs *regs)
{
    /* 1. 创建新进程 (深拷贝 task_struct, 页表, VMA 等) */
    struct task_struct *new_task = copy_process(current);
// 调用 copy_process 完成繁重的“克隆”工作。这包括分配 PCB、复制 VMA 链表、建立写时复制（COW）的页表映射、分配内核栈等。

    if (!new_task) {
        LOG_ERR("sys_clone: copy_process failed\n");
        return -1;
    }


//--------------------------------------------------------以下是传入的更改------------------------------------------------------
    /* 2. 设置子进程的 Trap 上下文 (pt_regs) */
	
    // 定位栈顶：task_pt_regs 宏计算出子进程内核栈顶存放寄存器的位置。
    struct pt_regs *child_regs = task_pt_regs(new_task);
    
    // 将父进程当前的 Trap 上下文完整拷贝给子进程
    // 这样子进程就拥有了和父进程一样的用户态寄存器状态 (包括用户栈 sp)
    *child_regs = *regs;

	new_task->parent = current;
	init_completion(&new_task->child_exit_comp);
	new_task->exit_code = 0;

	LOG_INFO("fork new process [pid = %" PRIu64 "]\n", new_task->pid);



// ------------------------------------------------------以上是传入的更改------------------------------------------------------
    // 设置子进程的系统调用返回值为 0
    child_regs->a0 = 0;


    // 父进程的 regs->sepc 指向 ecall 指令。
    // 子进程返回后不应再次执行 ecall，而是执行下一条指令，所以要 +4
    child_regs->sepc = regs->sepc + 4;

    /* 3. 设置子进程的调度上下文 (thread_struct) */
    // 当子进程被 __switch_to 调度时：
    	// 1. 跳转地址 (ra) 设为 ret_from_trap，以便从内核态返回用户态
    new_task->thread.ra = (uint64_t)ret_from_trap;
    
    	// 2. 内核栈指针 (sp) 设为 child_regs 的地址
    // 因为 ret_from_trap 汇编逻辑期望 sp 指向当前栈顶的 pt_regs 数据
    new_task->thread.sp = (uint64_t)child_regs;

    LOG_INFO("fork new process [pid = %" PRIu64 "]\n", new_task->pid);

    // 父进程返回子进程的 PID
    return new_task->pid;
}

long sys_execve(const struct pt_regs *regs)
{
	/* Bonus A */
    const char *path = (const char *)regs->a0;

    // 1. 将 path 拷贝到内核缓冲区
    char kpath[256];
    // 简单检查指针合法性 (user_address 宏)
	if (!user_address(path)) return -1;
	
    // 手动拷贝或使用辅助函数
    csr_set(sstatus, SSTATUS_SUM);
    char *d = kpath;
    const char *s = path;
    int i = 0;
    while(i < 255) {
        *d = *s;
        if(*s == '\0') break;
        d++; s++; i++;
    }
    kpath[255] = '\0';
    csr_clear(sstatus, SSTATUS_SUM);

    // 2. 加载新程序 (会替换当前进程地址空间)
    int ret = load_elf_binary(kpath, current);
    if (ret != 0) return -1;

    // 成功加载后，current 的用户栈和入口地址已被修改，
    // 返回用户态时将跳转到新程序的 entry。
	return 0;
}
// [辅助函数] 安全地向用户态拷贝数据
// 请将其放在 sys_wait 之前
static void copy_to_user_safe(void *dst, const void *src, size_t len) {
    // 检查地址是否属于用户空间 (可选，增加健壮性)
    if (!user_address(dst)) {
        LOG_ERR("copy_to_user_safe: invalid user address %p\n", dst);
        return;
    }

    csr_set(sstatus, SSTATUS_SUM); // 允许内核访问用户页
    memcpy(dst, src, len);
    csr_clear(sstatus, SSTATUS_SUM); // 恢复保护
}

long sys_wait(const struct pt_regs *regs)
{
    // a0: status 指针 (输出参数)
    int *status_ptr = (int *)regs->a0;
    long ret_pid;

    while (1) {
        bool has_children = false;
        struct task_struct *child = NULL;
        struct list_head *pos;

        // 1. 遍历任务链表寻找子进程
        list_for_each(pos, &task_list)
        {
            struct task_struct *t =
                list_entry(pos, struct task_struct, list);
            if (t->parent == current) {
                has_children = true;
                // 找到一个已经退出的僵尸子进程
                if (t->state == TASK_DEAD) {
                    child = t;
                    break;
                }
            }
        }

        // 2. 如果找到了僵尸子进程，处理回收
        if (child) {
            ret_pid = child->pid;
            
            // [修改] 使用安全拷贝函数将 exit_code 写入用户空间
            if (status_ptr != NULL) {
                int exit_code = child->exit_code;
                copy_to_user_safe(status_ptr, &exit_code, sizeof(int));
            }
            
            // 彻底释放子进程资源 (PCB, 栈等)
            release_task(child);
            return ret_pid;
        }

        // 3. 如果没有子进程，返回错误
        if (!has_children) {
            LOG_DEBUG("no child processes\n");
            return -1;
        }

        // 4. 有子进程但都在运行，阻塞等待子进程退出唤醒
        wait_for_completion(&current->child_exit_comp);
        
        // 醒来后重新进入 while(1) 循环再次检查
    }
}
long sys_clock_gettime(const struct pt_regs *regs)
{
	(void)regs;
	return current->se.sum_exec_runtime;
}

void syscall_handler(struct pt_regs *regs, uint64_t syscall_num)
{
	LOG_DEBUG("syscall num: %" PRIu64 "\n", syscall_num);
	syscall_t fn;
	fn = sys_call_table[syscall_num];
	regs->a0 = fn(regs);
}

syscall_t const sys_call_table[NR_syscalls] = {
	[0 ... NR_syscalls - 1] = sys_ni_syscall,

	[__NR_write] = sys_write,
	[__NR_read] = sys_read,
	[__NR_openat] = sys_openat,
	[__NR_close] = sys_close,
	[__NR_lseek] = sys_lseek,
	[__NR_exit] = sys_exit,
	[__NR_getpid] = sys_getpid,
	[__NR_clone] = sys_clone,
	[__NR_execve] = sys_execve,
	[__NR_wait] = sys_wait,
	[__NR_clock_gettime] = sys_clock_gettime,
};
