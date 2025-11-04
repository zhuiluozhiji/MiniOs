#include <stdint.h>
#include <sbi.h>

// https://github.com/riscv-non-isa/riscv-sbi-doc/blob/master/riscv-sbi.adoc

#define SBI_EXT_BASE 0x10
#define SBI_BASE_GET_SPEC_VERSION 0
#define SBI_BASE_GET_IMPL_ID 1
#define SBI_BASE_GET_IMPL_VERSION 2
#define SBI_BASE_PROBE_EXT 3
#define SBI_BASE_GET_MVENDORID 4
#define SBI_BASE_GET_MARCHID 5
#define SBI_BASE_GET_MIMPID 6

#define SBI_EXT_TIME 0x54494d45 // "TIME"
#define SBI_TIME_SET_TIMER 0

#define SBI_EXT_DEBUG_CONSOLE 0x4442434e // "DBCN"
#define SBI_DBCN_WRITE 0
#define SBI_DBCN_READ 1
#define SBI_DBCN_WRITE_BYTE 2

#define SBI_EXT_SYSTEM_RESET 0x53525354 // "SRST"
#define SBI_SRST_SYSTEM_RESET 0

#define SBI_EXT_HSM 0x48534d // "HSM"
#define SBI_HSM_HART_START 0
#define SBI_HSM_HART_STOP 1
#define SBI_HSM_HART_GET_STATUS 2
#define SBI_HSM_HART_SUSPEND 3

struct sbiret sbi_ecall(uint64_t eid, uint64_t fid, uint64_t arg0,
			uint64_t arg1, uint64_t arg2, uint64_t arg3,
			uint64_t arg4, uint64_t arg5)
{
/*
eid: Extension ID — 扩展 ID，表示是哪一类功能（比如定时器、控制台、I/O 等）。

fid: Function ID — 功能 ID，表示该扩展下的具体函数。

arg0~arg5: 最多 6 个通用参数，传给 M 模式。
*/

/* Lab1 Task2 */

	// 将参数放入 a0~a7，按照 SBI 调用约定传递给 M-mode
	register uint64_t a0 asm("a0") = arg0;
	register uint64_t a1 asm("a1") = arg1;
	register uint64_t a2 asm("a2") = arg2;
	register uint64_t a3 asm("a3") = arg3;
	register uint64_t a4 asm("a4") = arg4;
	register uint64_t a5 asm("a5") = arg5;
	register uint64_t a6 asm("a6") = fid;
	register uint64_t a7 asm("a7") = eid;

	// 执行 ecall，M-mode 处理 SBI 请求

/*
执行到 ecall 指令时，CPU 从 S 模式陷入到 M 模式。
M 模式的陷阱处理器（通常是 OpenSBI）接管控制权。
它读取寄存器 a0~a7，解析：
哪个扩展（a7 = eid）哪个功能（a6 = fid）参数（a0~a5）

执行对应的服务（比如控制台输出、关机等）。
把执行结果写回 a0、a1（分别是错误码与返回值）。
返回 S 模式，继续执行

*/
	asm volatile("ecall"
		: "+r"(a0), "+r"(a1)
		: "r"(a2), "r"(a3), "r"(a4), "r"(a5), "r"(a6), "r"(a7)
		: "memory");

	// 返回 SBI 调用的错误码和结果
	return (struct sbiret){ .error = a0, .value = a1 };












/* Lab1 Task2 */


}

struct sbiret sbi_get_spec_version(void)
{
	return sbi_ecall(SBI_EXT_BASE, SBI_BASE_GET_SPEC_VERSION, 0, 0, 0, 0, 0,
			 0);
}

struct sbiret sbi_get_impl_id(void)
{
	return sbi_ecall(SBI_EXT_BASE, SBI_BASE_GET_IMPL_ID, 0, 0, 0, 0, 0, 0);
}

struct sbiret sbi_get_impl_version(void)
{
	return sbi_ecall(SBI_EXT_BASE, SBI_BASE_GET_IMPL_VERSION, 0, 0, 0, 0, 0,
			 0);
}

struct sbiret sbi_probe_extension(uint64_t ext)
{
	return sbi_ecall(SBI_EXT_BASE, SBI_BASE_PROBE_EXT, ext, 0, 0, 0, 0, 0);
}

struct sbiret sbi_get_mvendorid(void)
{
	return sbi_ecall(SBI_EXT_BASE, SBI_BASE_GET_MVENDORID, 0, 0, 0, 0, 0,
			 0);
}

struct sbiret sbi_get_marchid(void)
{
	return sbi_ecall(SBI_EXT_BASE, SBI_BASE_GET_MARCHID, 0, 0, 0, 0, 0, 0);
}

struct sbiret sbi_get_mimpid(void)
{
	return sbi_ecall(SBI_EXT_BASE, SBI_BASE_GET_MIMPID, 0, 0, 0, 0, 0, 0);
}

struct sbiret sbi_set_timer(uint64_t stime_value)
{
	return sbi_ecall(SBI_EXT_TIME, SBI_TIME_SET_TIMER, stime_value, 0, 0, 0,
			 0, 0);
}



/*
| 参数             | 寄存器   | 含义                       |
| -------------- | ----- | ------------------------ |
| `num_bytes`    | a0    | 要写入的字节数                  |
| `base_addr_lo` | a1    | 缓冲区（buffer）的**低 32 位地址** |
| `base_addr_hi` | a2    | 缓冲区的**高 32 位地址**         |
| 其他为 0          | a3–a5 | 保留                       |

.error = 0 表示成功
.value = 实际写入的字节数

*/

// 写入多字节
struct sbiret sbi_debug_console_write(unsigned long num_bytes,
				      unsigned long base_addr_lo,
				      unsigned long base_addr_hi)
{
return sbi_ecall(SBI_EXT_DEBUG_CONSOLE, SBI_DBCN_WRITE, num_bytes, base_addr_lo, base_addr_hi, 0, 0, 0);
}
// 读取多字节
struct sbiret sbi_debug_console_read(unsigned long num_bytes,
				     unsigned long base_addr_lo,
				     unsigned long base_addr_hi)
{
	return sbi_ecall(SBI_EXT_DEBUG_CONSOLE, SBI_DBCN_READ, num_bytes, base_addr_lo, base_addr_hi, 0, 0, 0);
}
// 写入单字节
struct sbiret sbi_debug_console_write_byte(uint8_t byte)
{
	return sbi_ecall(SBI_EXT_DEBUG_CONSOLE, SBI_DBCN_WRITE_BYTE, byte, 0, 0, 0, 0,
                 0);
}

/*

S 模式（内核）
    │
    │ sbi_debug_console_write("Hi", addr_lo, addr_hi)
    ▼
sbi_ecall(...)
    │
    │   ecall
    ▼
M 模式（OpenSBI）
    │
    │ 处理扩展号=DEBUG_CONSOLE
    │ 调用 UART 驱动输出
    ▼
控制台 / 串口 / QEMU 显示


*/


void sbi_system_reset(uint32_t reset_type, uint32_t reset_reason)
{
	sbi_ecall(SBI_EXT_SYSTEM_RESET, SBI_SRST_SYSTEM_RESET, reset_type,
		  reset_reason, 0, 0, 0, 0);
	__builtin_unreachable();
}

struct sbiret sbi_hart_start(unsigned long hartid, unsigned long start_addr,
			     unsigned long opaque)
{
	return sbi_ecall(SBI_EXT_HSM, SBI_HSM_HART_START, hartid, start_addr,
			 opaque, 0, 0, 0);
}

struct sbiret sbi_hart_stop(void)
{
	return sbi_ecall(SBI_EXT_HSM, SBI_HSM_HART_STOP, 0, 0, 0, 0, 0, 0);
}

struct sbiret sbi_hart_get_status(unsigned long hartid)
{
	return sbi_ecall(SBI_EXT_HSM, SBI_HSM_HART_GET_STATUS, hartid, 0, 0, 0,
			 0, 0);
}

struct sbiret sbi_hart_suspend(uint32_t suspend_type, unsigned long resume_addr,
			       unsigned long opaque)
{
	return sbi_ecall(SBI_EXT_HSM, SBI_HSM_HART_SUSPEND, suspend_type,
			 resume_addr, opaque, 0, 0, 0);
}
