#include <vma.h>
#include <proc.h>
#include <mm.h>
#include <stdlib.h>
#include <string.h>
#include <log.h>
#include <list.h>
#include <cache.h>
#include <log.h>

static struct kmem_cache *vma_cache;

void copy_vma(struct mm_struct *to, struct mm_struct *from)
{
	INIT_LIST_HEAD(&to->mmap);

	struct vm_area_struct *vma;
	struct list_head *pos;

	list_for_each(pos, &from->mmap)
	{
		vma = list_entry(pos, struct vm_area_struct, list);
		// 深拷贝 VMA 结构体
		do_mmap(to, vma->vm_start, vma->vm_end - vma->vm_start,
			vma->vm_pgoff, vma->vm_filesz, vma->vm_flags,
			vma->vm_file);
	}
}

void free_vma(struct mm_struct *mm)
{
	struct vm_area_struct *vma;
	struct list_head *pos, *n;

	list_for_each_safe(pos, n, &mm->mmap)
	{
		vma = list_entry(pos, struct vm_area_struct, list);
		list_del(pos);
		kmem_cache_free(vma_cache, vma);
	}
}

struct vm_area_struct *find_vma(struct mm_struct *mm, uint64_t addr)
{
    /* Lab5 Task1 s*/
    struct vm_area_struct *vma;
    struct list_head *pos;

    // 遍历 VMA 链表
    list_for_each(pos, &mm->mmap) {
        vma = list_entry(pos, struct vm_area_struct, list);
        // 检查地址是否在该 VMA 范围内 [vm_start, vm_end)
        if (addr >= vma->vm_start && addr < vma->vm_end) {
            return vma;
        }
    }
	/* Lab5 Task1 e*/
    
    return NULL;
}

uint64_t do_mmap(struct mm_struct *mm, uint64_t addr, uint64_t len,
		 uint64_t vm_pgoff, uint64_t vm_filesz, uint64_t flags,
		 void *file)
{
	if (!vma_cache)
		vma_cache = kmem_cache_create("vma_struct",
					      sizeof(struct vm_area_struct));

	struct vm_area_struct *vma = kmem_cache_alloc(vma_cache);

	/* Lab5 Task1 s*/
	    
    if (!vma) {
        LOG_ERR("Failed to allocate VMA\n");
        return 0; // 或者返回错误码
    }

    // 初始化 VMA 字段
    vma->vm_start = addr;
    vma->vm_end = addr + len;
    vma->vm_pgoff = vm_pgoff;
    vma->vm_filesz = vm_filesz;
    vma->vm_flags = flags;
    vma->vm_file = file;

    // 将新创建的 VMA 添加到进程的 VMA 链表末尾
    list_add_tail(&vma->list, &mm->mmap);
	/* Lab5 Task1 e*/

	return vma->vm_start;
}
