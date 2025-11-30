#include <private_kdefs.h>
#include <stdint.h>
#include <vm.h>
#include <mm.h>
#include <string.h>
#include <sbi.h>
#include <printk.h>
#include <csr.h>
#include <log.h>

/** vmlinux.lds 各段 */
extern uint8_t _stext[];
extern uint8_t _srodata[];
extern uint8_t _sdata[];
extern uint8_t _etext[];    /* text 段结束 */
extern uint8_t _erodata[];  /* rodata 段结束 */
extern uint8_t _ebss[];     /* bss 段结束 */
extern uint8_t _ekernel[];          /* 内核镜像末尾 */


/** 直接映射大页表 */
uint64_t early_pg_dir[PGSIZE / 8] __attribute__((__aligned__(PGSIZE))); //Sv39 每一级页表大小 = 4 KiB = 4096 字节 每个 PTE = 8 字节
// 所以一个页表能存：PGSIZE / 8 = 512 个 PTE 这是一个一级页表（Page Directory）
// __attribute__ 4096 要求： 页表首地址必须是 4KiB 对齐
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
    // 清空 early_pg_dir 页表
    memset(early_pg_dir, 0, PGSIZE);

    /* Lab3 Task1 s*/

    // 建立物理内存的高2级页表映射（直接映射物理内存）
    early_pg_dir[VA2VPN2(PHY_START)] = PTE_PA2PPN2(PHY_START) | PTE_V | PTE_X | PTE_W | PTE_R | PTE_A | PTE_D;
    // 建立虚拟地址 VM_DIRECT_START 到物理内存的高2级页表映射（虚拟直映射）
    early_pg_dir[VA2VPN2(VM_DIRECT_START)] = PTE_PA2PPN2(PHY_START) | PTE_V | PTE_X | PTE_W | PTE_R | PTE_A | PTE_D;

    // 返回 SATP 寄存器的值，设置为 Sv39 模式并指定页表物理地址
    return 0x8000000000000000 | SATP_PA2PPN(early_pg_dir); // 第60位写入8表示Sv39模式 MODE
    // early_pg_dir 一级页表物理地址 >> 12 为 PPN

/*
satp:
63           60 59                     44 43                         0
+--------------+-------------------------+-----------------------------+
| MODE(4 bits) | ASID (16 bits, 可忽略) |     PPN (44 bits)           |
+--------------+-------------------------+-----------------------------+

*/

    /* Lab3 Task1 e*/

    return 0;
}



uint64_t setup_vm_final(void)
{
    // 清空页目录，准备建立最终页表
    memset(swapper_pg_dir, 0, PGSIZE);

    /* ----------- 段地址获取 ----------- */
    uint64_t va_text_start   = (uint64_t)_stext; // .text 段起始（内核代码起始地址）
    uint64_t va_text_end     = (uint64_t)_etext; // .text 段结束
    uint64_t va_ro_start     = (uint64_t)_srodata; // .rodata 段起始（只读数据）
    uint64_t va_ro_end       = (uint64_t)_erodata; // .rodata 段结束
    uint64_t va_data_start   = (uint64_t)_sdata;// .data 段起始（可写数据）
    uint64_t va_data_end     = (uint64_t)_ebss;// .bss 段结束（未初始化数据）



    // 计算对应物理地址
    uint64_t pa_text_start   = VA2PA((void *)va_text_start);
    // uint64_t pa_text_end     = VA2PA((void *)va_text_end);
    uint64_t pa_ro_start     = VA2PA((void *)va_ro_start);
    //uint64_t pa_ro_end       = VA2PA((void *)va_ro_end);
    uint64_t pa_data_start   = VA2PA((void *)va_data_start);
    //uint64_t pa_data_end     = VA2PA((void *)va_data_end);

    /* ----------- 权限定义 ----------- */
    const uint64_t attr_text   = PTE_V | PTE_X | PTE_R | PTE_A | PTE_D;  // 代码段(可执行 + 只读：)
    const uint64_t attr_rodata = PTE_V | PTE_R | PTE_A | PTE_D;          // 只读段(需要映射成 只读，不可执行：)
    const uint64_t attr_data   = PTE_V | PTE_R | PTE_W | PTE_A | PTE_D;  // 数据段(需要映射成 可读写)

    /* ----------- 建立内核映射 ----------- */
    if (va_text_end > va_text_start) { 
        create_mapping(swapper_pg_dir,
                       (void *)va_text_start, (void *)pa_text_start,
                       va_text_end - va_text_start, attr_text);
    }

    if (va_ro_end > va_ro_start) {
        create_mapping(swapper_pg_dir,
                       (void *)va_ro_start, (void *)pa_ro_start,
                       va_ro_end - va_ro_start, attr_rodata);
    }

    if (va_data_end > va_data_start) {
        create_mapping(swapper_pg_dir,
                       (void *)va_data_start, (void *)pa_data_start,
                       va_data_end - va_data_start, attr_data);
    }

    /* ----------- 建立物理内存直映射 ----------- */
    uint64_t va_phys_base = VM_DIRECT_START + OPENSBI_SIZE; // 虚拟地址直映区的起点（跳过 OpenSBI）
    uint64_t pa_phys_base = PHY_START + OPENSBI_SIZE; // 对应的物理地址（跳过 OpenSBI）
// 在内核虚拟地址空间中创建一块区域，使 VA 和物理地址 PA 相差一个固定偏移。在内核虚拟地址空间中创建一块区域，使 VA 和物理地址 PA 相差一个固定偏移。
// 物理内存最低处是 OpenSBI 占据（Bootloader）,从 OpenSBI 之后才是可用 RAM
    if (PHY_SIZE - OPENSBI_SIZE > 0) {
        create_mapping(swapper_pg_dir,
                       (void *)va_phys_base, (void *)pa_phys_base,
                       PHY_SIZE - OPENSBI_SIZE, PTE_V | PTE_R | PTE_W | PTE_A | PTE_D);
    }// Direct Mapping（恒等映射/直映映射，只是 VA 不是等于 PA，而是 VA = PA + 偏移量）。

    /* ----------- 返回 SATP 值 ----------- */
    uint64_t pgdir_pa = VA2PA((void *)swapper_pg_dir);
    uint64_t satp_val = (8UL << 60) | SATP_PA2PPN(pgdir_pa);
    return satp_val;
}


// 它把一段连续物理地址 [pa, pa+sz] 映射到虚拟地址 [va, va+sz]，每次映射一页（4KB）。
/*
pgtbl：根页表 PGD (= level-2 页表)
va, pa：映射起始虚拟地址和物理地址
sz：映射长度
perm：权限位（RWX + V）
*/
void create_mapping(uint64_t pgtbl[static PGSIZE / 8], void *va, void *pa,
                    uint64_t sz, uint64_t perm)
{
<<<<<<< HEAD
    // 遍历每一页，逐页建立映射
    for (uint64_t offset = 0; offset < sz; offset += PGSIZE) { // 按页创建映射，每次偏移 4096 字节。
        void *cur_va = (void *)((uint64_t)va + offset);// 当前页的 地址
        void *cur_pa = (void *)((uint64_t)pa + offset);

        // 递归建立多级页表
        uint64_t *table = pgtbl;
        for (int level = 2; level > 0; --level) {
            uint64_t idx = (level == 2) ? VA2VPN2(cur_va) : VA2VPN1(cur_va);
            uint64_t entry = table[idx]; // 取当前位置的页表项
            if (!(entry & PTE_V)) { // 🟢 1. entry 没有有效位 → 需要新分配下一层页表
                // 分配下一级页表
                uint64_t *next_table = (uint64_t *)alloc_page();// 分配 4KB 做下一层页表,使用 alloc_page() 分配一页。
                memset(next_table, 0, PGSIZE);//清零页表内容,因为初始没有任何映射。
                table[idx] = PTE_PA2PPN(VA2PA(next_table)) | PTE_V;//给上一层页表填写本层页表的物理地址
                // PTE_PA2PPN：把“下一层页表物理地址”放入 PTE 的 PPN 字段 ,| PTE_V：标记该项有效
                table = next_table;// 进入下一层页表
            } else { // 🔴 2. entry 有效 → 已经存在下一层页表，直接进入
                // 已有下一级页表
                uint64_t next_table_pa = (entry >> 10) << 12;//PTE 格式中，PPN 从 bit10 开始，所以 (entry >> 10) << 12 恢复页对齐地址
                table = (uint64_t *)PA2VA(next_table_pa);//PA2VA 把物理地址转换回内核直映地址空间（因为内核使用 direct mapping）
                /*
                entry 里存的是 物理地址（为了给硬件用）
                C 代码要操作这个页表结构（读写 entry）时 → 必须使用 虚拟地址
                因此必须 PA2VA：让内核能够访问这个物理页表
                */
            }
        }
        // 底层页表（level=0）处理
        uint64_t leaf_idx = VA2VPN0(cur_va);//计算 PTE 索引（VPN0） 
        if (table[leaf_idx] & PTE_V) {
            LOG_ERR("same page built again");
        } else {
            table[leaf_idx] = PTE_PA2PPN(cur_pa) | perm;//最终写入 leaf PTE（真正的页映射）
        }
    }
}
=======
	/* Lab3 Task2 */
}

pgd_t *copy_pgd(pgd_t *old_pgd)
{
	/* Lab4 Task1 */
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

		if (i >= VA2VPN2(VM_DIRECT_START) &&
		    i <= VA2VPN2(VM_DIRECT_END)) {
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
>>>>>>> upstream/lab4
