#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <inttypes.h>
#include <unistd.h>

#define DELAY_TIME 100

static uint64_t user_clock(void)
{
	uint64_t ret;
	asm volatile("rdtime %0" : "=r"(ret));
	return ret / 10;
}

static void delay(unsigned long ms)
{
	uint64_t prev_clock = user_clock();
	while (user_clock() - prev_clock < ms * 1000)
		;
}

const char *const xdigits = "0123456789abcdef";
char space[0x2000] __attribute__((aligned(0x1000)));
size_t i;

int main(void)
{
	srand(getpid() * 123456789);
	char buf[sizeof("\x1b[4cmc\x1b[0m")];
	while (1) {
		i = getpid();
		printf("\n[Lab4 User Main] PID = %d\n", getpid());
		while (i < sizeof(space)) {
			space[i] = xdigits[i % 16];
			// printf 如果不是 % 那就正常输出整个一块，遇到 % 就构造对应的到 buffer 再 write
			// 因此一个格式化字符串不是原子的输出操作，ANSI 码输出过程中被抢占会导致混乱
			// 这里通过构造完整字符串放到 buf 里再输出，保证原子性
			snprintf(buf, sizeof(buf), "\x1b[4%cm%c\x1b[0m",
				 xdigits[rand() % 8], space[i]);
			printf("%s", buf);
			i++;
			delay(DELAY_TIME);
		}
		printf("\n");
	}
}


// int main(void)
// {
//     char *base_addr = (char *)0xffffffd600205000;
//     //char *base_addr = (char *)0x80000000;
//     int len = 100;
//     for (int i = 0; i < 20; i++) {
//         printf("\n\x1b[44m[U]\x1b[0m \x1b[31m[PID = %d]\x1b[0m\n",
//             getpid());
//         write(STDOUT_FILENO, base_addr + (i * len), len);
//         printf("\n");
//         delay(DELAY_TIME * 5);
//     }

//     return 0;
// }




#if TO_BE_USED

int var = 0;
char space[0x2000] __attribute__((aligned(0x1000)));

int main(void)
{
	for (int i = 0; i < 3; i++) {
		printf("\x1b[44m[U]\x1b[0m [PID = %d] var = %d\n", getpid(),
		       var++);
		delay(DELAY_TIME);
	}

	memcpy(&space[0x1000], "ZJU Sys3 Lab5", 14);

	pid_t pid = fork();
	const char *ident = pid ? "PARN" : "CHLD";

	printf("\x1b[44m[U-%s]\x1b[0m [PID = %d] Message: %s\n", ident,
	       getpid(), &space[0x1000]);
	while (1) {
		printf("\x1b[44m[U-%s]\x1b[0m [PID = %d] var = %d\n", ident,
		       getpid(), var++);
		delay(DELAY_TIME / 2 + rand() % DELAY_TIME);
	}
}

int var = 0;

int main(void)
{
	printf("\x1b[44m[U]\x1b[0m [PID = %d] var = %d\n", getpid(), var++);
	fork();
	fork(); // multiple references to one page

	printf("\x1b[44m[U]\x1b[0m [PID = %d] var = %d\n", getpid(), var++);
	fork();

	while (1) {
		printf("\x1b[44m[U]\x1b[0m [PID = %d] var = %d\n", getpid(),
		       var++);
		delay(DELAY_TIME / 2 + rand() % DELAY_TIME);
	}
}

#define LARGE 1000

int var = 0;
long bigarr[LARGE] __attribute__((align(0x1000))) = {};

int fib(int times)
{
	if (times <= 2) {
		return 1;
	} else {
		return fib(times - 1) + fib(times - 2);
	}
}

const char *suffix(int num)
{
	num %= 100;
	int i = num % 10;
	if (i == 1 && num != 11) {
		return "st";
	} else if (i == 2 && num != 12) {
		return "nd";
	} else if (i == 3 && num != 13) {
		return "rd";
	} else {
		return "th";
	}
}

int main(void)
{
	for (int i = 0; i < LARGE; i++) {
		bigarr[i] = 3 * i + 1;
	}

	pid_t pid = fork();
	const char *ident = pid ? "PARN" : "CHLD";
	printf("\x1b[44m[U]\x1b[0m fork returns %d\n", pid);

	while (1) {
		var = 0;
		while (var < LARGE) {
			printf("\x1b[44m[U-%s]\x1b[0m [PID = %d] the %d%s fibonacci number is %d and "
			       "the %d%s number in the big array is %ld\n",
			       ident, getpid(), var, suffix(var), fib(var),
			       LARGE - 1 - var, suffix(LARGE - 1 - var),
			       bigarr[LARGE - 1 - var]);
			var++;
			delay(10);
		}
	}
}

#endif
