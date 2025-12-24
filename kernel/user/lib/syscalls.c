#include <stddef.h>
#include <syscall_table.h>
#include <time.h>
#include <unistd.h>

static inline long __syscall(long syscall_num, long arg1, long arg2, long arg3,
			     long arg4, long arg5, long arg6)
{
	register long a7 __asm__("a7") = syscall_num;
	register long a0 __asm__("a0") = arg1;
	register long a1 __asm__("a1") = arg2;
	register long a2 __asm__("a2") = arg3;
	register long a3 __asm__("a3") = arg4;
	register long a4 __asm__("a4") = arg5;
	register long a5 __asm__("a5") = arg6;
	__asm__ volatile("ecall\n\t"
			 : "=r"(a0)
			 : "r"(a7), "0"(a0), "r"(a1), "r"(a2), "r"(a3), "r"(a4),
			   "r"(a5)
			 : "memory");
	return a0;
}

pid_t getpid(void)
{
	return __syscall(__NR_getpid, 0, 0, 0, 0, 0, 0);
}

int openat(int dirfd, char *filename, int flags)
{
	return __syscall(__NR_openat, (long)dirfd, (long)filename, (long)flags,
			 0, 0, 0);
}

int open(char *filename, int flags)
{
	return openat(AT_FDCWD, filename, flags);
}

int close(int fd)
{
	return __syscall(__NR_close, (long)fd, 0, 0, 0, 0, 0);
}

int read(int fd, void *buf, size_t count)
{
	return __syscall(__NR_read, (long)fd, (long)buf, (long)count, 0, 0, 0);
}

int lseek(int fd, int offset, int whence)
{
	return __syscall(__NR_lseek, (long)fd, (long)offset, (long)whence, 0, 0,
			 0);
}

ssize_t write(int fd, const void *buf, size_t count)
{
	return __syscall(__NR_write, (long)fd, (long)buf, (long)count, 0, 0, 0);
}

int exit(int status)
{
	return __syscall(__NR_exit, (long)status, 0, 0, 0, 0, 0);
}

int exec(char *path)
{
	return __syscall(__NR_execve, (long)path, 0, 0, 0, 0, 0);
}

pid_t wait(int *status)
{
	return __syscall(__NR_wait, (long)status, 0, 0, 0, 0, 0);
}

pid_t fork(void)
{
	return __syscall(__NR_clone, 0, 0, 0, 0, 0, 0);
}

clock_t clock_gettime(void)
{
	return __syscall(__NR_clock_gettime, 0, 0, 0, 0, 0, 0);
}