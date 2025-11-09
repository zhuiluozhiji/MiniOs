#ifndef __SYSCALL_H__
#define __SYSCALL_H__

#include <proc.h>

#define NR_syscalls 468
#define NR_

/* 系统调用函数类型 */
typedef long (*syscall_t)(const struct pt_regs *);

/* 系统调用表 */
extern syscall_t const sys_call_table[];

/**
 * @brief 系统调用处理函数
 * @param regs Trap 上下文
 * @param syscall_num 系统调用号
 */
void syscall_handler(struct pt_regs *regs, uint64_t syscall_num);

#endif
