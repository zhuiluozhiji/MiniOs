#include <csr.h>
#include <proc.h>
#include <binfmts.h>
#include <elf.h>
#include <private_kdefs.h>
#include <mm.h>
#include <printk.h>
#include <stdint.h>
#include <string.h>
#include <vma.h>
#include <vm.h>
#include <log.h>

void start_thread(struct pt_regs *regs, unsigned long pc, unsigned long sp)
{
	LOG_DEBUG("pt_regs at %p\n", regs);
	memset(regs, 0, sizeof(struct pt_regs));
	regs->sstatus = SSTATUS_SPIE | SSTATUS_UXL_64;
	regs->sepc = pc;
	regs->sp = sp;
}

int load_elf_binary(void *file, struct task_struct *task)
{
	Elf64_Ehdr *ehdr = (Elf64_Ehdr *)file;

	/* Lab4 Task3 */
	/* Lab5 Task2 */

	// user stack
	uint64_t user_stack_size = PGSIZE;
	do_mmap(/* Lab5 Task2*/ NULL, 0, 0, 0, 0, 0, NULL);

	start_thread(/* Lab4 Task3 */ NULL, 0, 0);

	LOG_DEBUG("ELF loaded: entry = %p, PID = %d\n", (void *)ehdr->e_entry,
		  task->pid);
	return 0;
}
