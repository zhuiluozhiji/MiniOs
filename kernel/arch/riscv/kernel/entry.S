#include "private_kdefs.h"
#include "csr.h"
#include "proc.h"
    .section .text.entry
    .align 2
    .globl _traps
_traps:
    /* Lab4 Task2 */
    /* Lab1 Task3 */

    call trap_handler

    .globl ret_from_trap
ret_from_trap:
    ld a0, PT_SSTATUS(sp)
    andi a0, a0, SSTATUS_SPP
    bnez a0, 1f
    /* 返回用户态 */
    addi a0, sp, PT_SIZE_ON_STACK
    sd a0, TASK_KERNEL_SP(tp)

    csrw sscratch, tp

    /* 继续在内核态 */
1:
    /* Lab1 Task3 */

    sret

    .globl __switch_to
__switch_to:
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
