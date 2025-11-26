#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <delay.h>

#define LOG_PREFIX "\x1b[34m[Lab5 CoW]\x1b[0m "

char space[0x2000] __attribute__((aligned(0x1000)));

void main()
{
	printf("\n" LOG_PREFIX "Copy-On-Write Test Start\n");
	int var = 0;

	for (int i = 0; i < 2; i++) {
		printf(LOG_PREFIX
		       "\x1b[44m[T1-Pre]\x1b[0m [PID = %d] var = %d\n",
		       getpid(), var++);
		delay(CLOCKS_PER_SEC / 10);
	}

	char *msg = "ZJU OS 2025 Lab5 - COW Test";
	memcpy(&space[0x1000], msg, strlen(msg) + 1);

	pid_t pid = fork();
	const char *ident = pid ? "PARN" : "CHLD";

	printf(LOG_PREFIX
	       "\x1b[44m[%s]\x1b[0m [PID = %d] message at space[0x1000]: %s\n",
	       ident, getpid(), &space[0x1000]);

	for (int k = 0; k < 5; k++) {
		printf(LOG_PREFIX
		       "\x1b[44m[%s]\x1b[0m [PID = %d] var = %d (COW check)\n",
		       ident, getpid(), var++);
		delay(CLOCKS_PER_SEC / 10 * (1 + rand() % 5));
	}

	// 子进程退出，父进程返回
	if (pid == 0)
		exit(0);
}
