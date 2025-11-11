#include "private_kdefs.h"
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
uint64_t early_pg_dir[PGSIZE / 8] __attribute__((__aligned__(PGSIZE)));
/**  */
uint64_t swapper_pg_dir[PGSIZE / 8] __attribute__((__aligned__(PGSIZE)));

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
    return 0x8000000000000000 | SATP_PA2PPN(early_pg_dir);
    // return (8UL << 60) | SATP_PA2PPN(VA2PA((void *)early_pg_dir)); // 返回SATP值 第60位写入8表示Sv39模式

    /* Lab3 Task1 e*/

    return 0;
}



uint64_t setup_vm_final(void)
{
    // 清空页目录，准备建立最终页表
    memset(swapper_pg_dir, 0, PGSIZE);

    /* ----------- 段地址获取 ----------- */
    uint64_t va_text_start   = (uint64_t)_stext;
    uint64_t va_text_end     = (uint64_t)_etext;
    uint64_t va_ro_start     = (uint64_t)_srodata;
    uint64_t va_ro_end       = (uint64_t)_erodata;
    uint64_t va_data_start   = (uint64_t)_sdata;
    uint64_t va_data_end     = (uint64_t)_ebss;

    // 计算对应物理地址
    uint64_t pa_text_start   = VA2PA((void *)va_text_start);
    // uint64_t pa_text_end     = VA2PA((void *)va_text_end);
    uint64_t pa_ro_start     = VA2PA((void *)va_ro_start);
    //uint64_t pa_ro_end       = VA2PA((void *)va_ro_end);
    uint64_t pa_data_start   = VA2PA((void *)va_data_start);
    //uint64_t pa_data_end     = VA2PA((void *)va_data_end);

    /* ----------- 权限定义 ----------- */
    const uint64_t attr_text   = PTE_V | PTE_X | PTE_R | PTE_A | PTE_D;  // 代码段
    const uint64_t attr_rodata = PTE_V | PTE_R | PTE_A | PTE_D;          // 只读段
    const uint64_t attr_data   = PTE_V | PTE_R | PTE_W | PTE_A | PTE_D;  // 数据段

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
    uint64_t va_phys_base = VM_DIRECT_START + OPENSBI_SIZE;
    uint64_t pa_phys_base = PHY_START + OPENSBI_SIZE;

    if (PHY_SIZE - OPENSBI_SIZE > 0) {
        create_mapping(swapper_pg_dir,
                       (void *)va_phys_base, (void *)pa_phys_base,
                       PHY_SIZE - OPENSBI_SIZE, PTE_V | PTE_R | PTE_W | PTE_A | PTE_D);
    }

    /* ----------- 返回 SATP 值 ----------- */
    uint64_t pgdir_pa = VA2PA((void *)swapper_pg_dir);
    uint64_t satp_val = (8UL << 60) | SATP_PA2PPN(pgdir_pa);
    return satp_val;
}



void create_mapping(uint64_t pgtbl[static PGSIZE / 8], void *va, void *pa,
                    uint64_t sz, uint64_t perm)
{
    // 遍历每一页，逐页建立映射
    for (uint64_t offset = 0; offset < sz; offset += PGSIZE) {
        void *cur_va = (void *)((uint64_t)va + offset);
        void *cur_pa = (void *)((uint64_t)pa + offset);

        // 递归建立多级页表
        uint64_t *table = pgtbl;
        for (int level = 2; level > 0; --level) {
            uint64_t idx = (level == 2) ? VA2VPN2(cur_va) : VA2VPN1(cur_va);
            uint64_t entry = table[idx];
            if (!(entry & PTE_V)) {
                // 分配下一级页表
                uint64_t *next_table = (uint64_t *)alloc_page();
                memset(next_table, 0, PGSIZE);
                table[idx] = PTE_PA2PPN(VA2PA(next_table)) | PTE_V;
                table = next_table;
            } else {
                // 已有下一级页表
                uint64_t next_table_pa = (entry >> 10) << 12;
                table = (uint64_t *)PA2VA(next_table_pa);
            }
        }
        // 最底层页表项
        uint64_t leaf_idx = VA2VPN0(cur_va);
        if (table[leaf_idx] & PTE_V) {
            LOG_ERR("same page built again");
        } else {
            table[leaf_idx] = PTE_PA2PPN(cur_pa) | perm;
        }
    }
}