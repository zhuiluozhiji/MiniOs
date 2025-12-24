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


static char uart_getchar()
{
	char ret;
	while (1) {
		struct sbiret sbi_result =
			sbi_debug_console_read(1, VA2PA((uint64_t)&ret), 0);
		if (sbi_result.error == 0 && sbi_result.value == 1) {
			break;
		}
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
	return 0;
}


int64_t stdout_write(struct file *file, const void *buf, uint64_t len)
{
	/* Bonus A */
	return 0;
}

int64_t stderr_write(struct file *file, const void *buf, uint64_t len)
{
	/* Bonus A */
	return 0;
}
