#ifndef __BINFMTS_H__
#define __BINFMTS_H__

#include <proc.h>

/**
 * @brief ELF 二进制文件加载器
 *
 * @param file 指向 ELF 文件内容的指针
 * @param task 目标任务结构体
 * @return 成功返回 0
 */
int load_elf_binary(void *file, struct task_struct *task);


#endif