#include <private_kdefs.h>
#include <stdint.h>
#include <vm.h>
#include <mm.h>
#include <string.h>
#include <sbi.h>
#include <printk.h>
#include <csr.h>
#include <log.h>
#include <virtio.h>
#include <stdbool.h>

/** vmlinux.lds 各段 */
extern uint8_t _stext[];
extern uint8_t _srodata[];
extern uint8_t _sdata[];

/** 直接映射大页表 */
uint64_t early_pg_dir[PGSIZE / 8] __attribute__((__aligned__(PGSIZE)));
/**  */
uint64_t swapper_pg_dir[PGSIZE / 8] __attribute__((__aligned__(PGSIZE)));

void dump_pgd(pgd_t *pgd)
{
	printk("Dump Virtual Memory Mapping:\n");
	printk("SATP = %#018lx\n", csr_read(satp));
	printk("L2 at %p\n", (void *)VA2PA(pgd));
	for (int i = 0; i < 512; i++) {
		uint64_t pte = pgd[i];
		if (!(pte & PTE_V)) {
			continue;
		}
		printk("L2[%d]: %#018lx\n", i, pte);

		uint64_t *level1_table = (uint64_t *)PA2VA(PTE2PA(pte));
		printk(" L1 at %p\n", (void *)PTE2PA(pte));
		for (int j = 0; j < 512; j++) {
			uint64_t level1_pte = level1_table[j];
			if (!(level1_pte & PTE_V)) {
				continue;
			}
			printk("  L1[%d]: %#018lx\n", j, level1_pte);

			uint64_t *level0_table =
				(uint64_t *)PA2VA(PTE2PA(level1_pte));

			printk("   L0 at %p\n", (void *)PTE2PA(level1_pte));
			int k = 0;
			while (k < 512) {
				uint64_t level0_pte = level0_table[k];
				if (!(level0_pte & PTE_V)) {
					k++;
					continue;
				}

				/* start a run */
				int start_k = k;
				uint64_t start_pa = PTE2PA(level0_pte);
				uint64_t perm = level0_pte & 0x3FF;
				k++;

				/* extend run while contiguous and same perms */
				for (; k < 512; k++) {
					uint64_t cur = level0_table[k];
					if (!(cur & PTE_V))
						break;
					if ((cur & 0x3FF) != perm)
						break;
					if (PTE2PA(cur) !=
					    start_pa + (uint64_t)(k - start_k) *
							       PGSIZE)
						break;
				}

				uint64_t va_start = ((uint64_t)i << 30) |
						    ((uint64_t)j << 21) |
						    ((uint64_t)start_k << 12);
				// in sv39, sign extend
				if (va_start & (1UL << 38)) {
					va_start |= (~0UL << 39);
				}
				uint64_t va_end =
					va_start +
					(uint64_t)(k - start_k) * PGSIZE;
				uint64_t pa_start = start_pa;
				uint64_t pa_end =
					pa_start +
					(uint64_t)(k - start_k) * PGSIZE;

				printk("    L0[%d..%d]: VA [%p, %p) -> PA [%p, %p), perm = 0x%lx\n",
				       start_k, k - 1, (void *)va_start,
				       (void *)va_end, (void *)pa_start,
				       (void *)pa_end, perm);
			}
		}
	}
}

uint64_t setup_vm(void)
{
	memset(early_pg_dir, 0, PGSIZE);

	/* Lab3 Task1 */

	return 0;
}

uint64_t setup_vm_final(void)
{
	memset(swapper_pg_dir, 0, PGSIZE);

	/* Lab3 Task2 */

	// map device memory -|W|R|V
	create_mapping(swapper_pg_dir, (void *)io_to_virt(VIRTIO_START),
		       (void *)VIRTIO_START, VIRTIO_SIZE * VIRTIO_COUNT,
		       PTE_W | PTE_R);

	return 0;
}

void create_mapping(uint64_t pgtbl[static PGSIZE / 8], void *va, void *pa,
		    uint64_t sz, uint64_t perm)
{
	/* Lab3 Task2 */
}

bool is_kernel_mapped(uint64_t i)
{
	return (i >= VA2VPN2(VM_DIRECT_START) && i <= VA2VPN2(VM_DIRECT_END)) ||
	       (i >= VA2VPN2(io_to_virt(VIRTIO_START)) &&
		i <= VA2VPN2(io_to_virt(VIRTIO_START) +
			     VIRTIO_SIZE * VIRTIO_COUNT));
}

pgd_t *copy_pgd(pgd_t *old_pgd)
{
	/* Lab4 Task1 */
	/* Lab5 Task4 */
	pgd_t *new_pgd = (pgd_t *)alloc_page();
	memset(new_pgd, 0, PGSIZE);

	return new_pgd;
}

void free_pgd(pgd_t *pgtbl)
{
	for (uint64_t i = 0; i < 512; i++) {
		uint64_t pte = pgtbl[i];
		if (!(pte & PTE_V)) {
			continue;
		}

		if (is_kernel_mapped(i)) {
			// kernel region, do not free
			continue;
		}

		uint64_t *level1_table = (uint64_t *)PA2VA(PTE2PA(pte));

		for (uint64_t j = 0; j < 512; j++) {
			uint64_t level1_pte = level1_table[j];
			if (!(level1_pte & PTE_V)) {
				continue;
			}

			uint64_t *level0_table =
				(uint64_t *)PA2VA(PTE2PA(level1_pte));

			for (uint64_t k = 0; k < 512; k++) {
				uint64_t level0_pte = level0_table[k];
				if (!(level0_pte & PTE_V)) {
					continue;
				}

				void *va = (void *)PA2VA(PTE2PA(level0_pte));
				put_page(va);
			}
			put_page(level0_table);
		}
		put_page(level1_table);
	}
	put_page(pgtbl);
}
