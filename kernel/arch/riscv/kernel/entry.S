#include "private_kdefs.h"
#include "csr.h"
#include "proc.h"

    .section .text.entry
    .align 2
    .globl _traps


/*
| 进程状态       | sscratch 存储的值               | 意义                                                                 |
|----------------|---------------------------------|----------------------------------------------------------------------|
| 用户态（U-Mode） | 当前进程的 PCB（task_struct）地址 | 用于快速指向内核上下文。值非零。                                     |
| 内核态（S-Mode） | 通常为 0                        | 此时 tp 寄存器已经指向 PCB，sscratch 闲置并被清零，用于辅助判断 Trap 来源。 |

*/


_traps://_traps 入口逻辑：原子地确定 Trap 来源，并切换到安全的内核栈。
    /* 1. 交换 sscratch 和 tp */
    /* 如果来自用户态: sscratch=PCB, tp=UserTP -> 交换后 tp=PCB, sscratch=UserTP */
    /* 如果来自内核态: sscratch=0,   tp=PCB    -> 交换后 tp=0,   sscratch=PCB */
    csrrw tp, sscratch, tp 

    /* 2. 判断来源：如果 tp != 0 (x0)，说明来自用户态 */
    bne tp, x0, user_in_trap

    /* --- 来自内核态 (Nested Trap) --- */
    /* 恢复 tp (现在 tp 指向 PCB, sscratch 恢复为 0) */
    csrrw tp, sscratch, tp 
    /* 内核态无需切换栈，直接跳转到保存逻辑 */
    j stack_complete

user_in_trap:
    /* --- 确定好：来自用户态 --- */
    sd sp, TASK_USER_SP(tp)// 保存用户栈指针到 PCB

    ld sp, TASK_KERNEL_SP(tp)// 加载内核栈指针到 sp (完成切换)

stack_complete://CPU 已经在内核栈上。
    /* 3. 在内核栈上分配空间 (35 * 8 = 280 字节) */
    addi sp, sp, -280

    /* 4. 保存通用寄存器 (除了 sp, tp, t0) */
    /* 按照 struct pt_regs 的布局直接使用数字偏移量 */
    
    sd x1, 0(sp)    /* ra */
    /* sp (x2) 后面单独处理，位置是 8(sp) */
    sd x3, 16(sp)   /* gp */
    /* tp (x4) 后面单独处理，位置是 24(sp) */
    sd x5, 32(sp)   /* t0 */
    sd x6, 40(sp)   /* t1 */
    sd x7, 48(sp)   /* t2 */
    sd x8, 56(sp)   /* s0 */
    sd x9, 64(sp)   /* s1 */
    sd x10, 72(sp)  /* a0 */
    sd x11, 80(sp)  /* a1 */
    sd x12, 88(sp)  /* a2 */
    sd x13, 96(sp)  /* a3 */
    sd x14, 104(sp) /* a4 */
    sd x15, 112(sp) /* a5 */
    sd x16, 120(sp) /* a6 */
    sd x17, 128(sp) /* a7 */
    sd x18, 136(sp) /* s2 */
    sd x19, 144(sp) /* s3 */
    sd x20, 152(sp) /* s4 */
    sd x21, 160(sp) /* s5 */
    sd x22, 168(sp) /* s6 */
    sd x23, 176(sp) /* s7 */
    sd x24, 184(sp) /* s8 */
    sd x25, 192(sp) /* s9 */
    sd x26, 200(sp) /* s10 */
    sd x27, 208(sp) /* s11 */
    sd x28, 216(sp) /* t3 */
    sd x29, 224(sp) /* t4 */
    sd x30, 232(sp) /* t5 */
    sd x31, 240(sp) /* t6 */

    /* 5. 保存 CSR 寄存器 */
    csrr t0, sepc
    sd t0, 248(sp)  /* PT_SEPC */
    csrr t0, sstatus
    sd t0, 256(sp)  /* PT_SSTATUS */
    csrr t0, stval
    sd t0, 264(sp)  /* PT_STVAL */
    csrr t0, scause
    sd t0, 272(sp)  /* PT_SCAUSE */

/* 6. 特殊处理 SP 和 TP 的保存 */
    /* 读取刚才保存的 sstatus */
    ld t0, 256(sp)
    andi t0, t0, SSTATUS_SPP  // 提取 SPP 位 (0: 用户态, 1: 内核态) 存的是上一次的
    /* 如果 SPP != 0 (Supervisor)，跳转到内核态保存逻辑 */
    bnez t0, kernel_sp_save

/*


| 区域         | user_sp_save（来自用户态）| kernel_sp_save（来自内核态）|
|--------------|---------------------------|-----------------------------|
| 栈指针（SP） | 原始值被保存在 PCB 中。| 原始值在当前栈上。|
| 线程指针（TP）| 原始值被保存在 sscratch 中。 | 原始值在 tp 寄存器中。|


*/


user_sp_save:
    /* Case: User Mode -> Kernel Mode */
    /* 原始 SP: 存在 PCB 的 TASK_USER_SP 中 */
    ld t0, TASK_USER_SP(tp)
    sd t0, 8(sp)    /* x2 (sp) 在 pt_regs 中的偏移是 8 */
    // 将用户栈指针保存到 pt_regs 的 sp 字段 (偏移 8)
    
    /* 原始 TP: 存在 sscratch 中 (因为开头交换过) */
    csrr t0, sscratch
    sd t0, 24(sp)   /* x4 (tp) 在 pt_regs 中的偏移是 24 */
    // 将用户 TP (从 sscratch 读取) 保存到 pt_regs 的 tp 字段 (偏移 24)
    
    j end_sp_save

kernel_sp_save:
    /* Case: Kernel Mode -> Kernel Mode */
    /* 原始 SP: 就是当前 sp + 栈帧大小 (280) */
    addi t0, sp, 280
    sd t0, 8(sp)
    
    /* 原始 TP: 就是当前的 tp */
    sd tp, 24(sp)

end_sp_save:
    /* 7. 调用 C 语言 Trap 处理函数 */
    // 这是从汇编进入 C 语言处理的统一入口。它将内核栈上构造好的、包含完整现场信息的 struct pt_regs 的指针，
    // 通过 RISC-V 函数调用约定 (a0) 传递给 trap_handler。
    mv a0, sp      /* 参数 regs 指向当前栈顶 */
    call trap_handler

    /* --- Trap 返回逻辑 --- */
    .globl ret_from_trap
ret_from_trap:
    /* 1. 判断返回到哪里 */
    ld t0, 256(sp)  /* PT_SSTATUS */
    andi t0, t0, SSTATUS_SPP
    bnez t0, ret_to_kernel

ret_to_user:
    /* Case: 返回用户态 */
    /* 保存当前 Kernel SP 到 PCB (下次 Trap 用) */
    addi t1, sp, 280
    sd t1, TASK_KERNEL_SP(tp)

    /* 恢复 CSR */
    ld t0, 256(sp)
    csrw sstatus, t0
    ld t0, 248(sp)
    csrw sepc, t0

    /* 准备 User TP 到 sscratch，以便最后一步交换 */
    ld t0, 24(sp)  /* PT_TP */
    csrw sscratch, t0 

    /* 恢复通用寄存器 (除了 sp, tp) */
    ld x1, 0(sp)
    ld x3, 16(sp)
    /* tp(x4) 稍后处理 */
    ld x5, 32(sp)
    ld x6, 40(sp)
    ld x7, 48(sp)
    ld x8, 56(sp)
    ld x9, 64(sp)
    ld x10, 72(sp)
    ld x11, 80(sp)
    ld x12, 88(sp)
    ld x13, 96(sp)
    ld x14, 104(sp)
    ld x15, 112(sp)
    ld x16, 120(sp)
    ld x17, 128(sp)
    ld x18, 136(sp)
    ld x19, 144(sp)
    ld x20, 152(sp)
    ld x21, 160(sp)
    ld x22, 168(sp)
    ld x23, 176(sp)
    ld x24, 184(sp)
    ld x25, 192(sp)
    ld x26, 200(sp)
    ld x27, 208(sp)
    ld x28, 216(sp)
    ld x29, 224(sp)
    ld x30, 232(sp)
    ld x31, 240(sp)

    /* 恢复 User SP */
    ld sp, 8(sp)

    /* 恢复 User TP: 交换 tp (PCB) 和 sscratch (User TP) */
    csrrw tp, sscratch, tp
    
    sret

ret_to_kernel:
    /* Case: 返回内核态 */
    ld t0, 256(sp)
    csrw sstatus, t0
    ld t0, 248(sp)
    csrw sepc, t0

    /* 恢复所有通用寄存器 (包括 tp, 偏移 24) */
    ld x1, 0(sp)
    ld x3, 16(sp)
    ld x4, 24(sp)
    ld x5, 32(sp)
    ld x6, 40(sp)
    ld x7, 48(sp)
    ld x8, 56(sp)
    ld x9, 64(sp)
    ld x10, 72(sp)
    ld x11, 80(sp)
    ld x12, 88(sp)
    ld x13, 96(sp)
    ld x14, 104(sp)
    ld x15, 112(sp)
    ld x16, 120(sp)
    ld x17, 128(sp)
    ld x18, 136(sp)
    ld x19, 144(sp)
    ld x20, 152(sp)
    ld x21, 160(sp)
    ld x22, 168(sp)
    ld x23, 176(sp)
    ld x24, 184(sp)
    ld x25, 192(sp)
    ld x26, 200(sp)
    ld x27, 208(sp)
    ld x28, 216(sp)
    ld x29, 224(sp)
    ld x30, 232(sp)
    ld x31, 240(sp)

    /* 恢复 Kernel SP (加上栈帧大小) */
    addi sp, sp, 280
    
    sret

    .globl __switch_to
__switch_to:
    /* 使用 TASK_THREAD 等宏，这些在 proc.h 中是有的 */
    sd ra, TASK_THREAD+0*8(a0)
    sd sp, TASK_THREAD+1*8(a0)
    sd s0, TASK_THREAD+2*8(a0)
    sd s1, TASK_THREAD+3*8(a0)
    sd s2, TASK_THREAD+4*8(a0)
    sd s3, TASK_THREAD+5*8(a0)
    sd s4, TASK_THREAD+6*8(a0)
    sd s5, TASK_THREAD+7*8(a0)
    sd s6, TASK_THREAD+8*8(a0)
    sd s7, TASK_THREAD+9*8(a0)
    sd s8, TASK_THREAD+10*8(a0)
    sd s9, TASK_THREAD+11*8(a0)
    sd s10, TASK_THREAD+12*8(a0)
    sd s11, TASK_THREAD+13*8(a0)
    csrr t0, satp
    li t1, SATP_PPN_MASK
    and t0, t0, t1
    sll t0, t0, SATP_PPN_SHIFT
    li t1, PA2VA_OFFSET
    add t0, t0, t1
    sd t0, TASK_PGD(a0)

    ld s11, TASK_THREAD+13*8(a1)
    ld s10, TASK_THREAD+12*8(a1)
    ld s9, TASK_THREAD+11*8(a1)
    ld s8, TASK_THREAD+10*8(a1)
    ld s7, TASK_THREAD+9*8(a1)
    ld s6, TASK_THREAD+8*8(a1)
    ld s5, TASK_THREAD+7*8(a1)
    ld s4, TASK_THREAD+6*8(a1)
    ld s3, TASK_THREAD+5*8(a1)
    ld s2, TASK_THREAD+4*8(a1)
    ld s1, TASK_THREAD+3*8(a1)
    ld s0, TASK_THREAD+2*8(a1)
    ld sp, TASK_THREAD+1*8(a1)
    ld ra, TASK_THREAD+0*8(a1)
    ld t0, TASK_PGD(a1)
    li t1, PA2VA_OFFSET
    sub t0, t0, t1
    srli t0, t0, SATP_PPN_SHIFT
    li t1, SATP_PPN_MASK
    and t0, t0, t1
    li t1, SATP_MODE_SV39
    or t0, t0, t1
    csrw satp, t0
    sfence.vma

    mv tp, a1

    ret

    .globl __kthread
__kthread:
    csrs sstatus, SSTATUS_SIE
    mv ra, s0
    mv a0, s1
    ret