#include "private_kdefs.h"

    .section .text.init
    .globl _start //_start 是整个内核的入口点（相当于 main 函数之前）。
_start:
    # log 需要使用 tp，但 init_task 的 tp 又是动态分配的这会儿没法加载
    # 这里会指向 OpenSBI 的 task local stack，因此置为 0 值
    # 下一年应该和 Linux 一样把 init_task 写成静态，一开始就加载
    mv tp, x0

    /* Lab1 Task1 */
    la sp, _sbss          # 加载 bss 段末尾地址  sp设置到栈顶
    // addi sp, sp, -16      # mine : 向下对齐16字节，保证栈安全

    /* Lab1 Task3 */

    

    /* Lab1 Task3 */

    /* Lab3 Task1 s*/
    call setup_vm
    call relocate
    /* Lab3 Task1 e*/

    # init memory
    call mm_init

    /* Lab1 Task3 */
    la t0, _traps        # 将_traps标签加载到寄存器 t0
    csrw stvec, t0       # # 将 t0 的值写入 stvec CSR，设置 S 模式的Trap地址
    /* Lab3 Task2 s*/
    call setup_vm_final
    
    /* 将返回的 satp 写入 CSR，启用 Sv39 最终页表 */
    csrw satp, a0

    /* 强制同步地址转换缓存 / TLB 等，保证新页表生效 */
    sfence.vma

    /* Lab3 Task2 e*/

    /* Lab2 Test1 */
    call test_list

    /* Lab2 Task2 */
    # init task
    call task_init

    tail start_kernel


    // .align 12             # 4096字节对齐
    /*
    因为 RISC-V 架构中，一页（page）通常是 4096 字节（4 KiB）。
.align 12 的作用是：

确保接下来的段（比如 .bss.stack）起始地址在页边界对齐。
    */
relocate:
    /* Lab3 Task1 s*/
    li a1, PA2VA_OFFSET
    la a2, _traps
    
    add ra, ra, a1
    add sp, sp, a1
    add a2, a2, a1
    
    csrw stvec, a2
    csrw satp, a0

    sfence.vma
    /* Lab3 Task1 e*/

    ret

    .section .bss.stack
    .space PGSIZE
