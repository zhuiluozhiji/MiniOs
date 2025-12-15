#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <delay.h>

#define LOG_PREFIX "\x1b[34m[Lab5 Mfork]\x1b[0m "

void main()
{
	printf("\n" LOG_PREFIX "Mfork Test Start\n");
	int var = 0;

	pid_t p1 = fork();
	if (p1 == 0) {
		fork(); // Split again
		fork(); // And again -> Create multiple references

		for (int k = 0; k < 6; k++) {
			printf(LOG_PREFIX "[PID = %d] var = %d\n", getpid(),
			       var++);
			delay(CLOCKS_PER_SEC / 10 * (1 + rand() % 5));
		}
	}
	exit(0);
}
