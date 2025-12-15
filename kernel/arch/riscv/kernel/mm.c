#include <csr.h>
#include <mm.h>
#include <stdint.h>
#include <vm.h>
#include <string.h>
#include <printk.h>
#include <log.h>
#include <sbi.h>

extern uint8_t _ekernel[];

#define unlikely(x) __builtin_expect(!!(x), 0)

// fine, write buddy system here
#define LEFT_LEAF(index) ((index) * 2 + 1)
#define RIGHT_LEAF(index) ((index) * 2 + 2)
#define PARENT(index) (((index) + 1) / 2 - 1)

#define IS_POWER_OF_2(x) (!((x) & ((x) - 1)))

#define __MAX(a, b)                 \
	({                          \
		typeof(a) _a = (a); \
		typeof(b) _b = (b); \
		_a > _b ? _a : _b;  \
	})

static void *free_page_start = &_ekernel;
static struct {
	uint64_t *bitmap;
	uint64_t *ref_cnt;
	uint64_t size;
} buddy;

static uint64_t fixsize(uint64_t size)
{
	size--;
	size |= size >> 1;
	size |= size >> 2;
	size |= size >> 4;
	size |= size >> 8;
	size |= size >> 16;
	size |= size >> 32;
	return size + 1;
}

static void buddy_free(uint64_t pfn)
{
	uint64_t flags;
	interrupt_save(&flags);
	// if ref_cnt is not zero, do nothing
	if (buddy.ref_cnt[pfn]) {
		interrupt_restore(&flags);
		return;
	}

	uint64_t node_size, index = 0;
	uint64_t left_longest, right_longest;

	node_size = 1;
	index = pfn + buddy.size - 1;

	for (; buddy.bitmap[index]; index = PARENT(index)) {
		node_size *= 2;
		if (index == 0)
			break;
	}

	buddy.bitmap[index] = node_size;

	while (index) {
		index = PARENT(index);
		node_size *= 2;

		left_longest = buddy.bitmap[LEFT_LEAF(index)];
		right_longest = buddy.bitmap[RIGHT_LEAF(index)];

		if (left_longest + right_longest == node_size)
			buddy.bitmap[index] = node_size;
		else
			buddy.bitmap[index] =
				__MAX(left_longest, right_longest);
	}
	interrupt_restore(&flags);
}

static void buddy_pfn_incref(uint64_t pfn)
{
	buddy.ref_cnt[pfn]++;
}

static void buddy_pfn_decref(uint64_t pfn)
{
	if (buddy.ref_cnt[pfn] && !--buddy.ref_cnt[pfn]) {
		buddy_free(pfn);
	}
}

static uint64_t buddy_alloc(size_t nrpages)
{
	uint64_t index = 0;

	if (nrpages == 0) {
		nrpages = 1;
	} else if (!IS_POWER_OF_2(nrpages)) {
		nrpages = fixsize(nrpages);
	}

	if (unlikely(buddy.bitmap[index] < nrpages)) {
		PANIC("kernel out of memory\n"
		      "Try increasing PHY_SIZE (currently %#x) in private_kdefs.h\n",
		      PHY_SIZE);
		sbi_system_reset(SBI_SRST_RESET_TYPE_SHUTDOWN,
				 SBI_SRST_RESET_REASON_SYSTEM_FAILURE);
	}

	uint64_t node_size;
	for (node_size = buddy.size; node_size != nrpages; node_size /= 2) {
		if (buddy.bitmap[LEFT_LEAF(index)] >= nrpages) {
			index = LEFT_LEAF(index);
		} else {
			index = RIGHT_LEAF(index);
		}
	}

	buddy.bitmap[index] = 0;
	uint64_t pfn = (index + 1) * node_size - buddy.size;
	// set ref_cnt to 1
	buddy.ref_cnt[pfn] = 1;

	while (index) {
		index = PARENT(index);
		buddy.bitmap[index] = __MAX(buddy.bitmap[LEFT_LEAF(index)],
					    buddy.bitmap[RIGHT_LEAF(index)]);
	}

	return pfn;
}

static void buddy_init(void)
{
	LOG_INFO("Buddy System Init Start\n");
	uint64_t buddy_size = (uint64_t)PHY_SIZE / PGSIZE;

	if (!IS_POWER_OF_2(buddy_size))
		buddy_size = fixsize(buddy_size);

	buddy.size = buddy_size;
	buddy.bitmap = free_page_start;
	free_page_start = (char *)free_page_start +
			  2 * buddy.size * sizeof(*buddy.bitmap);
	memset(buddy.bitmap, 0, 2 * buddy.size * sizeof(*buddy.bitmap));
	// alloc space for ref_cnt
	buddy.ref_cnt = free_page_start;
	free_page_start =
		(char *)free_page_start + buddy.size * sizeof(*buddy.ref_cnt);
	memset(buddy.ref_cnt, 0, buddy.size * sizeof(*buddy.ref_cnt));

	uint64_t node_size = 2 * buddy.size;
	for (uint64_t i = 0; i < 2 * buddy.size - 1; ++i) {
		if (IS_POWER_OF_2(i + 1)) {
			node_size /= 2;
		}
		buddy.bitmap[i] = node_size;
	}

	for (uint64_t pfn = PHYS2PFN(VA2PA(free_page_start)); pfn; --pfn) {
		buddy_alloc(1);
	}

	LOG_INFO("Buddy System Init Done! size = %lu\n", buddy.size);
}

void *alloc_pages(size_t nrpages)
{
	uint64_t flags;
	interrupt_save(&flags);
	uint64_t pfn = buddy_alloc(nrpages);
	interrupt_restore(&flags);
	LOG_DEBUG("alloc_pages: pfn = %lu, va = %p, nrpages = %lu\n", pfn,
		  (void *)PA2VA(PFN2PHYS(pfn)), nrpages);
	return (void *)PA2VA(PFN2PHYS(pfn));
}

void *alloc_page(void)
{
	return alloc_pages(1);
}

void free_pages(void *va)
{
	if (!direct_mapped_address(va))
		PANIC("Buddy system only supports direct mapped address, va=%p\n",
		      va);
	buddy_free(PHYS2PFN(VA2PA(va)));
}
// 增加一个物理页的引用计数
/*
当一个内核对象（例如页表中的一个 PTE、或者一个进程结构体）开始引用某个物理页时，就应该调用
*/
int get_page(void *va)
{
	if (!direct_mapped_address(va))
		PANIC("Buddy system only supports direct mapped address, va=%p\n",
		      va);
	uint64_t pfn = PHYS2PFN(VA2PA(va));
	// check if the page is allocated
	if (buddy.ref_cnt[pfn] == 0) {
		return -1;
	}
	buddy_pfn_incref(pfn);
	return 0;
}

uint64_t refcnt_page(void *va)
{
	if (!direct_mapped_address(va))
		PANIC("Buddy system only supports direct mapped address, va=%p\n",
		      va);
	uint64_t pfn = PHYS2PFN(VA2PA((uint64_t)va));
	return buddy.ref_cnt[pfn];
}

int put_page(void *va)
{
	if (!direct_mapped_address(va))
		PANIC("Buddy system only supports direct mapped address, va=%p\n",
		      va);
	uint64_t pfn = PHYS2PFN(VA2PA(va));
	// check if the page is allocated
	if (buddy.ref_cnt[pfn] == 0) {
		return -1;
	}
	buddy_pfn_decref(pfn);
	return 0;
}

void mm_init(void) __attribute__((alias("buddy_init")));
