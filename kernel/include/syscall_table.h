#ifndef __SYSCALLS_H__
#define __SYSCALLS_H__

// for now, this file defines syscall numbers

#define __NR_openat 56
#define __NR_close 57
#define __NR_lseek 62
#define __NR_read 63
#define __NR_write 64
#define __NR_exit 93
#define __NR_getpid 172
#define __NR_clone 220
#define __NR_execve 221
#define __NR_wait 260
#define __NR_clock_gettime 403

#endif
