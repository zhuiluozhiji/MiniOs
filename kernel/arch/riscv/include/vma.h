#ifndef __VMA_H__
#define __VMA_H__

#include <stdint.h>
#include <proc.h>

/**
 * @brief 虚拟内存区域标志
 */
#define VM_READ 0x00000001
#define VM_WRITE 0x00000002
#define VM_EXEC 0x00000004

/**
 * @brief 虚拟内存区域结构体
 */
struct vm_area_struct {
	struct list_head list;
	uint64_t vm_start; /**< 虚拟内存起始地址 */
	uint64_t vm_end; /**< 虚拟内存结束地址 */
	uint64_t vm_flags; /**< 权限标志 */
	uint64_t vm_pgoff; /**< 偏移量 */
	uint64_t vm_filesz; /**< 文件大小 */
	void *vm_file; /**< 文件指针 */
};

/**
 * @brief 查找 VMA
 * @param mm 内存管理结构体
 * @param addr 虚拟地址
 * @return 包含 addr 的 VMA
 */
struct vm_area_struct *find_vma(struct mm_struct *mm, uint64_t addr);

/**
 * @brief 复制 VMA 列表
 * @param to 目标内存管理结构体
 * @param from 源内存管理结构体
 */
void copy_vma(struct mm_struct *to, struct mm_struct *from);

/**
 * @brief 释放 VMA 列表
 * @param mm 内存管理结构体
 */
void free_vma(struct mm_struct *mm);

/**
 * @brief 创建内存映射
 * @param mm 内存管理结构体
 * @param addr 映射起始地址
 * @param len 映射长度
 * @param vm_pgoff 偏移量
 * @param vm_filesz 文件大小
 * @param flags 映射标志
 * @param file 文件指针
 * @return 映射起始地址
 */
uint64_t do_mmap(struct mm_struct *mm, uint64_t addr, uint64_t len,
		 uint64_t vm_pgoff, uint64_t vm_filesz, uint64_t flags,
		 void *file);

/**
 * @brief 将 VMA 标志转换为 PTE 权限
 * @param vm_flags VMA 标志
 * @return PTE 权限
 */
static inline uint64_t flags_vma_to_pte(uint64_t vm_flags)
{
	uint64_t perm = 0;

	if (vm_flags & VM_READ)
		perm |= PTE_R;
	if (vm_flags & VM_WRITE)
		perm |= PTE_W;
	if (vm_flags & VM_EXEC)
		perm |= PTE_X;
	return perm;
}

#endif