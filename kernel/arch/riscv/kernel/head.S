#include "private_kdefs.h"

    .section .text.init
    .globl _start
_start:

    /* Lab1 Task1 */
    la sp, _ebss          # 加载 bss 段末尾地址
    addi sp, sp, -16      # 向下对齐16字节，保证栈安全
    /* Lab1 Task3 */

    la t0, _traps        # 将_traps标签加载到寄存器 t0
    csrw stvec, t0       # # 将 t0 的值写入 stvec CSR，设置 S 模式的Trap地址


    tail start_kernel
    .align 12             # 4096字节对齐
    .section .bss.stack
    .space PGSIZE
