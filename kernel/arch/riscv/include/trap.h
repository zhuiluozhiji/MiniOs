#ifndef __TRAP_H__
#define __TRAP_H__

#include <stdint.h>

// convenient macro to generate scause
#define __SCAUSE(is_intr, code) \
	((uint64_t)(is_intr) << (8 * sizeof(uint64_t) - 1) | (code))

// Supervisor software interrupt
#define SCAUSE_SSI __SCAUSE(1, 1)
// Supervisor timer interrupt
#define SCAUSE_STI __SCAUSE(1, 5)
// Supervisor external interrupt
#define SCAUSE_SEI __SCAUSE(1, 9)

// Instruction address misaligned
#define SCAUSE_IADDR_MISALIGNED __SCAUSE(0, 0)
// Instruction access fault
#define SCAUSE_IADDR_FAULT __SCAUSE(0, 1)
// Illegal instruction
#define SCAUSE_II __SCAUSE(0, 2)
// Breakpoint
#define SCAUSE_BREAKPOINT __SCAUSE(0, 3)
// Load address misaligned
#define SCAUSE_LADDR_MISALIGNED __SCAUSE(0, 4)
// Load access fault
#define SCAUSE_LADDR_FAULT __SCAUSE(0, 5)
// Store/AMO address misaligned
#define SCAUSE_SADDR_MISALIGNED __SCAUSE(0, 6)
// Store/AMO access fault
#define SCAUSE_SADDR_FAULT __SCAUSE(0, 7)
// Environment call from U-mode
#define SCAUSE_ECALL_U __SCAUSE(0, 8)
// Environment call from S-mode
#define SCAUSE_ECALL_S __SCAUSE(0, 9)
// Instruction page fault
#define SCAUSE_IPF __SCAUSE(0, 12)
// Load page fault
#define SCAUSE_LPF __SCAUSE(0, 13)
// Store/AMO page fault
#define SCAUSE_SPF __SCAUSE(0, 15)

const char *scause_str(uint64_t scause);

#endif