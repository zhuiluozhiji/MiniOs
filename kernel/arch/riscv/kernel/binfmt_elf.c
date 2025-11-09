#include <csr.h>
#include <proc.h>
#include <binfmts.h>
#include <elf.h>
#include <private_kdefs.h>
#include <mm.h>
#include <printk.h>
#include <string.h>
#include <vm.h>
#include <log.h>

void start_thread(struct pt_regs *regs, unsigned long pc, unsigned long sp)
{
	LOG_DEBUG("pt_regs at %p\n", regs);
	regs->sstatus = SSTATUS_SPIE | SSTATUS_UXL_64;
	regs->sepc = pc;
	regs->sp = sp;
}

static inline uint64_t flags_phdr_to_pte(Elf64_Word p_flags)
{
	uint64_t perm = 0;

	if (p_flags & PF_X)
		perm |= PTE_X;
	if (p_flags & PF_W)
		perm |= PTE_W;
	if (p_flags & PF_R)
		perm |= PTE_R;

	return perm;
}

int load_elf_binary(void *file, struct task_struct *task)
{
	Elf64_Ehdr *ehdr = (Elf64_Ehdr *)file;

	/* Lab4 Task3 */

	// user stack
	void *user_stack = alloc_page();
	create_mapping(/* Lab4 Task3 */ NULL, NULL, NULL, 0, 0);

	start_thread(/* Lab4 Task3 */ NULL, 0, 0);

	LOG_DEBUG("ELF loaded: entry = %p, PID = %d\n", (void *)ehdr->e_entry,
		  task->pid);
	return 0;
}
