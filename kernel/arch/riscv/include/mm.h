#ifndef __MM_H__
#define __MM_H__

#include <private_kdefs.h>
#include <stddef.h>
#include <stdint.h>

/** 页帧号转物理地址 */
#define PFN2PHYS(x) (((uint64_t)(x) << 12) + PHY_START)
/** 物理地址转页帧号 */
#define PHYS2PFN(x) (((uint64_t)(x) - PHY_START) >> 12)

/**
 * @brief 内存管理初始化
 */
void mm_init(void);

/**
 * @brief 分配连续物理页
 * @param nrpages 页数
 * @return 虚拟地址
 */
void *alloc_pages(size_t nrpages);

/**
 * @brief 分配一页物理内存
 * @return 虚拟地址
 */
void *alloc_page(void);

/**
 * @brief 释放物理页
 * @param va 虚拟地址
 */
void free_pages(void *va);

/**
 * @brief 增加页表引用计数
 *
 * @param va 要增加引用计数的物理内存的虚拟地址
 * @return 若 va 是无效的，则返回 -1；否则返回 0
 */
int get_page(void *va);

/**
 * @brief 获取页表引用计数
 *
 * @param va 要获取引用计数的物理内存的虚拟地址
 * @return 引用计数
 */
uint64_t refcnt_page(void *va);

/**
 * @brief 减少页表引用计数
 *
 * 当引用计数为 0 时，释放物理内存
 *
 * @param va 要减少引用计数的物理内存的虚拟地址
 * @return 若 va 是无效的，则返回 -1；否则返回 0
 */
int put_page(void *va);

#endif
