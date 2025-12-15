#ifndef __BINFMTS_H__
#define __BINFMTS_H__

#include <proc.h>
#include <elf.h>
#include <vma.h>

/**
 * @brief ELF 二进制文件加载器
 *
 * @param file 指向 ELF 文件内容的指针
 * @param task 目标任务结构体
 * @return 成功返回 0
 */
int load_elf_binary(void *file, struct task_struct *task);

<<<<<<< HEAD
=======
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

static inline uint64_t flags_phdr_to_vma(Elf64_Word p_flags)
{
	uint64_t flags = 0;

	if (p_flags & PF_X)
		flags |= VM_EXEC;
	if (p_flags & PF_W)
		flags |= VM_WRITE;
	if (p_flags & PF_R)
		flags |= VM_READ;
	return flags;
}
>>>>>>> upstream/lab5

#endif