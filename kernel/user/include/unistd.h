#ifndef __UNISTD_H__
#define __UNISTD_H__

#include <stddef.h>
#include <time.h>

#define STDIN_FILENO 0
#define STDOUT_FILENO 1
#define STDERR_FILENO 2

#define AT_FDCWD -100
#define O_RDONLY 0x0001
#define O_WRONLY 0x0002
#define O_RDWR 0x0003

#define SEEK_SET 0x0000
#define SEEK_CUR 0x0001
#define SEEK_END 0x0002

typedef int pid_t;
typedef long ssize_t;

int open(char *filename, int flags);
ssize_t write(int fd, const void *buf, size_t count);
int read(int fd, void *buf, size_t count);
int close(int fd);
int lseek(int fd, int offset, int whence);
int exit(int status);
pid_t getpid(void);
pid_t fork(void);
clock_t clock_gettime(void);
pid_t wait(int *status);
int exec(char *path);

#endif
