#include <time.h>
#include <stdint.h>

clock_t clock(void)
{
    // 读取 RISC-V 的 time CSR（当前硬件时钟计数）
    uint64_t __v;
    asm volatile("csrr %0, time" : "=r"(__v));

    // ---------------------------------------------
    // QEMU 的时间频率为 10MHz（每秒 10,000,000 tick）
    // POSIX 的 CLOCKS_PER_SEC = 1,000,000（每秒 1,000,000 tick）
    //
    // 所以转换公式为：
    // POSIX_tick = QEMU_tick * CLOCKS_PER_SEC / QEMU_CLOCKS_PER_SEC
    //
    // 即：posix_tick = __v * 1,000,000 / 10,000,000 = __v / 10
    // ---------------------------------------------

    uint64_t posix_tick = __v / 10;  // 直接除以10做频率换算

    return (clock_t)posix_tick;	


	return 0 /* Lab1 Task4 */;
}
