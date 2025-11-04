/* head.s说是内核的第一段执行代码（Bootloader 跳转后的入口）。
建立最初的执行环境（比如设置栈指针）。

设置陷阱（trap）入口。

跳转到 C 语言世界（start_kernel()）。
*/
#include "private_kdefs.h"

    .section .text.init
    .globl _start //_start 是整个内核的入口点（相当于 main 函数之前）。
_start:

    /* Lab1 Task1 */
    la sp, _ebss          # 加载 bss 段末尾地址  sp设置到栈顶
    addi sp, sp, -16      # 向下对齐16字节，保证栈安全
    /* Lab1 Task3 */

    la t0, _traps        # 将_traps标签加载到寄存器 t0
    csrw stvec, t0       # # 将 t0 的值写入 stvec CSR，设置 S 模式的Trap地址


    tail start_kernel
    .align 12             # 4096字节对齐
    /*
    因为 RISC-V 架构中，一页（page）通常是 4096 字节（4 KiB）。
.align 12 的作用是：

确保接下来的段（比如 .bss.stack）起始地址在页边界对齐。
    */
    .section .bss.stack
    .space PGSIZE
