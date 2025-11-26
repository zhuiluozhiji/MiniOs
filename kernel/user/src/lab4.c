#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <time.h>

#define LOG_PREFIX "\x1b[34m[Lab4 User]\x1b[0m "

#define RUN_INTERVAL (2 * CLOCKS_PER_SEC)
#define PRINT_INTERVAL (CLOCKS_PER_SEC / 10)

const char *const xdigits = "0123456789abcdef";
char buf[sizeof("\x1b[4cmc\x1b[0m")];
char space[0x2000] __attribute__((aligned(0x1000)));

void main(void)
{
	srand(getpid() * 123456789);
	printf("\n" LOG_PREFIX "PID = %d\n", getpid());
	clock_t start = clock_gettime(), print = clock_gettime();
	size_t i = getpid();
	while (1) {
		if (clock_gettime() - start >= RUN_INTERVAL) {
			break;
		}
		if (clock_gettime() - print < PRINT_INTERVAL) {
			continue;
		}
		space[i] = xdigits[i % 16];
		// printf 如果不是 % 那就正常输出整个一块，遇到 % 就构造对应的到 buffer 再 write
		// 因此一个格式化字符串不是原子的输出操作，ANSI 码输出过程中被抢占会导致混乱
		// 这里通过构造完整字符串放到 buf 里再输出，保证原子性
		snprintf(buf, sizeof(buf), "\x1b[4%cm%c\x1b[0m",
			 xdigits[rand() % 8], space[i]);
		printf("%s", buf);
		i++;
		print = clock_gettime();
		if (i >= sizeof(space)) {
			i = getpid();
		}
	}
	exit(0);
}