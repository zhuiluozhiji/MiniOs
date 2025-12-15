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
extern uint8_t _ebss[];

/** 直接映射大页表 */
uint64_t early_pg_dir[PGSIZE / 8] __attribute__((__aligned__(PGSIZE)));
uint64_t *early_pgtbl = early_pg_dir;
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
	memset(swapper_pg_dir, 0, PGSIZE);

	/* Lab3 Task2 */
	// .text: 可读可执行
	create_mapping(swapper_pg_dir, (void *)_stext, (void *)VA2PA(_stext),
		       (uint64_t)_srodata - (uint64_t)_stext,
		       PTE_V | PTE_R | PTE_X | PTE_A | PTE_D);

	// .rodata: 只读
	create_mapping(swapper_pg_dir, (void *)_srodata,
		       (void *)VA2PA(_srodata),
		       (uint64_t)_sdata - (uint64_t)_srodata,
		       PTE_V | PTE_R | PTE_A | PTE_D);

	// .data + .bss 与剩余物理内存: 可写
	create_mapping(swapper_pg_dir, (void *)_sdata, (void *)VA2PA(_sdata),
		       PHY_END - (uint64_t)VA2PA(_sdata),
		       PTE_V | PTE_R | PTE_W | PTE_A | PTE_D);



	return (SATP_MODE_SV39 | (SATP_PA2PPN(VA2PA(swapper_pg_dir)) & 0xFFFFFFFFFFF));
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

	/* Lab3 Task2 */
}

pgd_t *copy_pgd(pgd_t *old_pgd)
{
	/* Lab4 Task1 */
	/* Lab5 Task4 */
	pgd_t *new_pgd = (pgd_t *)alloc_page();
	memset(new_pgd, 0, PGSIZE);

	
//copy_pgd 函数的目的是在创建新进程时，为其构建一个独立、安全的地址空间 (target_pgd)，同时确保与内核实现资源共享。
pgd_t *copy_pgd(pgd_t *current_pgd)
{
    /* Lab4 Task1: Deep copy page table */
    // 1. 分配新的页目录基地址 (L2 Page Table)
    pgd_t *target_pgd = (pgd_t *)alloc_page();
    memset(target_pgd, 0, PGSIZE);

    // 2. 遍历 L2 页表项 (Top Level)
    for (uint64_t idx2 = 0; idx2 < 512; idx2++) {// 当前进程 (current_pgd) 的所有 512 个 L2 页表项（PTE）。
        uint64_t pte_l2 = current_pgd[idx2];

        // 如果页表项无效，跳过
        if ((pte_l2 & PTE_V) == 0)
            continue;

// 3 4 判断：通过检查索引 idx2 是否落在预定的内核直映区范围 (VM_DIRECT_START 到 VM_DIRECT_END)。

        // 3. 内核空间地址检查：直接共享 (Shallow Copy)
        // 判断索引是否在内核直映区范围内
        if (idx2 >= VA2VPN2(VM_DIRECT_START) && idx2 <= VA2VPN2(VM_DIRECT_END)) {
            target_pgd[idx2] = pte_l2;// target_pgd 中的这个 PTE 指向父进程的 L1/L0 内核页表结构，实现了 内核地址空间的物理页表共享，
            continue;
        }

        // 4. 用户空间：深拷贝 L1 页表 (递归深拷贝流程，确保数据和页表结构都是全新的)
        // 获取源 L1 页表的虚拟地址
        uint64_t *src_l1_tbl = (uint64_t *)PA2VA(PTE2PA(pte_l2));//PA2VA 转换为内核可访问的虚拟地址 (src_l1_tbl)
        // 分配新的 L1 页表物理页
        uint64_t *dst_l1_tbl = (uint64_t *)alloc_page();
        memset(dst_l1_tbl, 0, PGSIZE);

        // 遍历 L1 页表项 (Middle Level)
        for (uint64_t idx1 = 0; idx1 < 512; idx1++) {
            uint64_t pte_l1 = src_l1_tbl[idx1];
            
            // 检查有效位
            if (!(pte_l1 & PTE_V))
                continue;

            // 5. 深拷贝 L0 页表
            // 获取源 L0 页表的虚拟地址
            uint64_t *src_l0_tbl = (uint64_t *)PA2VA(PTE2PA(pte_l1));
            // 分配新的 L0 页表
            uint64_t *dst_l0_tbl = (uint64_t *)alloc_page();
            memset(dst_l0_tbl, 0, PGSIZE);

            // 遍历 L0 页表项 (Leaf Level)
            for (uint64_t idx0 = 0; idx0 < 512; idx0++) {
                uint64_t pte_l0 = src_l0_tbl[idx0];

                if ((pte_l0 & PTE_V) == 0)
                    continue;

                // 6. 深拷贝物理数据页 (Data Page)
                void *src_data_page = (void *)PA2VA(PTE2PA(pte_l0));
                void *dst_data_page = alloc_page();
                
                // 复制实际内存数据
                memcpy(dst_data_page, src_data_page, PGSIZE);

                // 构造新的 L0 PTE，保留原有的权限标志: (链接 L0：构造新的 L0 PTE，使其指向新分配的数据页，并保留原有的读/写/执行/用户权限位。
                uint64_t flags = pte_l0 & 0x3FF; // 提取低 10 位权限
                dst_l0_tbl[idx0] = PTE_PA2PPN(VA2PA(dst_data_page)) | flags;
            }

            // 将新的 L0 页表链接到 L1 页表项
            dst_l1_tbl[idx1] = PTE_PA2PPN(VA2PA(dst_l0_tbl)) | PTE_V;
        }

        // 将新的 L1 页表链接到 L2 (根) 页表项
        target_pgd[idx2] = PTE_PA2PPN(VA2PA(dst_l1_tbl)) | PTE_V;
    }

    return target_pgd;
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
