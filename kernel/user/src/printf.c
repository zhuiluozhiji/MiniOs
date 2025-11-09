#include <stdio.h>
#include <unistd.h>

static int printf_syscall_write(FILE *restrict fp, const void *restrict buf,
				size_t len)
{
	return (int)write(fileno(fp), buf, len);
}

int printf(const char *restrict fmt, ...)
{
	va_list ap;
	va_start(ap, fmt);
	int ret = vfprintf(stdout, fmt, ap);
	va_end(ap);
	return ret;
}

int vprintf(const char *restrict fmt, va_list ap)
{
	return vfprintf(stdout, fmt, ap);
}

int putchar(int c)
{
	return fputc(c, stdout);
}

int puts(const char *s)
{
	return fputs(s, stdout);
}

FILE __iob[3] = {
	{ .fd = 0 }, // stdin
	{ .fd = 1, .write = printf_syscall_write }, // stdout
	{ .fd = 2, .write = printf_syscall_write }, // stderr
};
