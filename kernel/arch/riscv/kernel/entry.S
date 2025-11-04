#include "private_kdefs.h"
#include "csr.h"
#include "proc.h"
    .section .text.entry
    .align 2
    .globl _traps
_traps:

    /* Lab1 Task3: 保存现场，将所有通用寄存器压栈 */
    addi sp, sp, -256         # 为30个寄存器分配栈空间，每个8字节
    sd ra, 0(sp)              # 保存返回地址
    sd t0, 8(sp)              # 保存临时寄存器 t0
    sd t1, 16(sp)
    sd t2, 24(sp)
    sd t3, 32(sp)
    sd t4, 40(sp)
    sd t5, 48(sp)
    sd t6, 56(sp)
    sd a0, 64(sp)             # 保存函数参数寄存器 a0-a7
    sd a1, 72(sp)
    sd a2, 80(sp)
    sd a3, 88(sp)
    sd a4, 96(sp)
    sd a5, 104(sp)
    sd a6, 112(sp)
    sd a7, 120(sp)
    sd s0, 128(sp)            # 保存保存寄存器 s0-s11
    sd s1, 136(sp)
    sd s2, 144(sp)
    sd s3, 152(sp)
    sd s4, 160(sp)
    sd s5, 168(sp)
    sd s6, 176(sp)
    sd s7, 184(sp)
    sd s8, 192(sp)
    sd s9, 200(sp)
    sd s10, 208(sp)
    sd s11, 216(sp)
    sd gp, 224(sp)            # 保存全局指针
    sd tp, 232(sp)            # 保存线程指针


    csrr t0, sstatus
    sd t0, 240(sp)         // 保存 sstatus 寄存器
    csrr t0, sepc
    sd t0, 248(sp)         // 保存 sepc 寄存器

    /* 读取 Trap 信息: 保存异常/中断上下文 */
    csrr a0, sepc             # 异常程序计数器
    csrr a1, scause           # 异常/中断原因
    csrr a2, stval            # 异常相关值

    call trap_handler         # 调用C函数处理Trap

    /* Lab1 Task3: 恢复现场，将寄存器从栈中恢复 */
    ld ra, 0(sp)
    ld t0, 8(sp)
    ld t1, 16(sp)
    ld t2, 24(sp)
    ld t3, 32(sp)
    ld t4, 40(sp)
    ld t5, 48(sp)
    ld t6, 56(sp)
    ld a0, 64(sp)
    ld a1, 72(sp)
    ld a2, 80(sp)
    ld a3, 88(sp)
    ld a4, 96(sp)
    ld a5, 104(sp)
    ld a6, 112(sp)
    ld a7, 120(sp)
    ld s0, 128(sp)
    ld s1, 136(sp)
    ld s2, 144(sp)
    ld s3, 152(sp)
    ld s4, 160(sp)
    ld s5, 168(sp)
    ld s6, 176(sp)
    ld s7, 184(sp)
    ld s8, 192(sp)
    ld s9, 200(sp)
    ld s10, 208(sp)
    ld s11, 216(sp)
    ld gp, 224(sp)
    ld tp, 232(sp)

    ld t0, 240(sp)         // 恢复 sstatus 寄存器
    csrw sstatus, t0
    ld t0, 248(sp)         // 恢复 sepc 寄存器
    csrw sepc, t0


    addi sp, sp, 256          # 恢复栈指针

    /* 返回到触发Trap前的S模式执行点 */
    sret                       # 从S模式返回

    .globl __switch_to
__switch_to:
    sd ra, OFFSETOF_TS_THREAD+0*8(a0)
    sd sp, OFFSETOF_TS_THREAD+1*8(a0)
    sd s0, OFFSETOF_TS_THREAD+2*8(a0)
    sd s1, OFFSETOF_TS_THREAD+3*8(a0)
    sd s2, OFFSETOF_TS_THREAD+4*8(a0)
    sd s3, OFFSETOF_TS_THREAD+5*8(a0)
    sd s4, OFFSETOF_TS_THREAD+6*8(a0)
    sd s5, OFFSETOF_TS_THREAD+7*8(a0)
    sd s6, OFFSETOF_TS_THREAD+8*8(a0)
    sd s7, OFFSETOF_TS_THREAD+9*8(a0)
    sd s8, OFFSETOF_TS_THREAD+10*8(a0)
    sd s9, OFFSETOF_TS_THREAD+11*8(a0)
    sd s10, OFFSETOF_TS_THREAD+12*8(a0)
    sd s11, OFFSETOF_TS_THREAD+13*8(a0)

    ld s11, OFFSETOF_TS_THREAD+13*8(a1)
    ld s10, OFFSETOF_TS_THREAD+12*8(a1)
    ld s9, OFFSETOF_TS_THREAD+11*8(a1)
    ld s8, OFFSETOF_TS_THREAD+10*8(a1)
    ld s7, OFFSETOF_TS_THREAD+9*8(a1)
    ld s6, OFFSETOF_TS_THREAD+8*8(a1)
    ld s5, OFFSETOF_TS_THREAD+7*8(a1)
    ld s4, OFFSETOF_TS_THREAD+6*8(a1)
    ld s3, OFFSETOF_TS_THREAD+5*8(a1)
    ld s2, OFFSETOF_TS_THREAD+4*8(a1)
    ld s1, OFFSETOF_TS_THREAD+3*8(a1)
    ld s0, OFFSETOF_TS_THREAD+2*8(a1)
    ld sp, OFFSETOF_TS_THREAD+1*8(a1)
    ld ra, OFFSETOF_TS_THREAD+0*8(a1)
    
    mv tp, a1

    ret

    .globl __kthread
__kthread:
    csrs sstatus, SSTATUS_SIE
    mv ra, s0
    mv a0, s1
    ret
