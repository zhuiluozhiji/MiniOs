#ifndef __DELAY_H__
#define __DELAY_H__

#include <time.h>
#include <unistd.h>

static inline void delay(clock_t ticks)
{
	clock_t start = clock_gettime();
	while (clock_gettime() - start < ticks)
		;
}

#endif