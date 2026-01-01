#include <stdbool.h>
#include <fs.h>
#include <vfs.h>
#include <sbi.h>
#include <stdint.h>
#include <printk.h>
#include <private_kdefs.h>
#include <mm.h>
#include <string.h>
#include <csr.h>
#include <vm.h>
#include "log.h"  // 或者是你实验框架中定义的日志头文件
#include <sched.h>


// 辅助函数：从用户态读取数据
static void __copy_from_user(void *dst, const void *src, size_t len) {
    csr_set(sstatus, SSTATUS_SUM);
    memcpy(dst, src, len);
    csr_clear(sstatus, SSTATUS_SUM);
}

// 辅助函数：向用户态写入数据
static void __copy_to_user(void *dst, const void *src, size_t len) {
    csr_set(sstatus, SSTATUS_SUM);
    memcpy(dst, src, len);
    csr_clear(sstatus, SSTATUS_SUM);
}
static char uart_getchar()
{
	char ret;
	while (1) {
		struct sbiret sbi_result =
			sbi_debug_console_read(1, VA2PA((uint64_t)&ret), 0);
		if (sbi_result.error == 0 && sbi_result.value == 1) {
			// [DEBUG] 打印接收到的原始字符的十六进制
            // 注意：不要在这里直接 printk 字符本身，否则可能导致死循环或输出混乱
            // printk("[DEBUG] uart_getchar: 0x%x\n", ret);
			break;
		}
		schedule();
		// [DEBUG] 如果想看是不是死循环在这里（通常不需要，除非完全卡死）
        // printk(".");
	}
	return ret;
}

static void sbi_puts(const char *s)
{
	size_t len = strlen(s);
	sbi_debug_console_write(len, VA2PA((uint64_t)s), 0);
}


int64_t stdin_read(struct file *file, void *buf, uint64_t len)
{
	/* Bonus A */


	// [DEBUG] 确认进入了 stdin_read
    //printk("[DEBUG] stdin_read enter: asking for %ld chars\n", len);
char *user_buf = (char *)buf;
	uint64_t i = 0;
	
	while (i < len) {
		// 1. 读取字符
		char c = uart_getchar();
		
// [DEBUG] 打印即将传给用户的字符
        //printk("[DEBUG] stdin_read got: 0x%x\n", c);

		// 2. 写入用户态缓冲区
		__copy_to_user(user_buf + i, &c, 1);
		i++;
	}

	return i;
}


int64_t stdout_write(struct file *file, const void *buf, uint64_t len)
{
	/* Bonus A */
	// [DEBUG]
    //printk("[DEBUG] stdout_write: len=%ld\n", len);
char kbuf[128]; 
	uint64_t written = 0;
	
	while (written < len) {
		uint64_t chunk_size = len - written;
		if (chunk_size > sizeof(kbuf)) {
			chunk_size = sizeof(kbuf);
		}

		// 从用户空间拷贝数据
		__copy_from_user(kbuf, (const char *)buf + written, chunk_size);
		
		// 输出到控制台
		// 注意：如果发现换行显示阶梯状（缺少回车），可以在这里处理 \n -> \r\n
		// 但根据 nish 的代码，它似乎自己处理了部分光标移动，先按原样输出。
		sbi_debug_console_write(chunk_size, VA2PA((uint64_t)kbuf), 0);
		
		written += chunk_size;
	}
	return written;
}

int64_t stderr_write(struct file *file, const void *buf, uint64_t len)
{
	/* Bonus A */
	return stdout_write(file, buf, len);
}
