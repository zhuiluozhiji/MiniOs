#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <delay.h>

#define LOG_PREFIX "\x1b[34m[Lab5 Fib]\x1b[0m "

#define LARGE 1000
long bigarr[LARGE] __attribute__((aligned(0x1000))) = {};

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

int fib(int times)
{
	if (times <= 2) {
		return 1;
	} else {
		return fib(times - 1) + fib(times - 2);
	}
}

void main()
{
	printf("\n" LOG_PREFIX "Large Array & Fib Test Start\n");
	for (int i = 0; i < LARGE; i++) {
		bigarr[i] = 3 * i + 1;
	}

	pid_t pid = fork();
	const char *ident = pid ? "PARN" : "CHLD";
	printf(LOG_PREFIX "\x1b[44m[Init]\x1b[0m fork returns %d\n", pid);

	int var = 0;
	while (1) {
		if (var > 35)
			break;

		if (var % 5 == 0 || var < 10) {
			int fib_val = fib(var);
			int arr_idx = LARGE - var * 10 - (rand() % 10) - 1;
			long arr_val = bigarr[arr_idx];

			printf(LOG_PREFIX
			       "\x1b[46m[%s]\x1b[0m [PID=%d] %d%s fib = %d, bigarr[%d]=%ld\n",
			       ident, getpid(), var, suffix(var), fib_val,
			       arr_idx, arr_val);
		}

		var++;
		delay(CLOCKS_PER_SEC / 10);
	}

	exit(0);
}