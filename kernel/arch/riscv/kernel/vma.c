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
//mm: 指向进程内存管理结构体 mm_struct 的指针，新创建的 VMA 将被加入该进程的 mmap 链表中。
//addr: 虚拟内存区域的起始地址（vm_start）。
{
    /* Lab5 Task1 s*/
    struct vm_area_struct *vma;
    struct list_head *pos;

    // 1. 遍历 VMA 链表
    // list_for_each 是一个宏，从 mm->mmap.next 开始，循环直到回到 mm->mmap 头部
    list_for_each(pos, &mm->mmap) {
		// 2. 将链表指针转换为 VMA 结构体指针
        // 这里告知编译器：pos 指向的是 vm_area_struct 结构体中名为 list 的成员
        vma = list_entry(pos, struct vm_area_struct, list);
		// 3. 检查地址是否在该 VMA 范围内
        // VMA 描述的是一个左闭右开的区间：[vm_start, vm_end)
        // 只要 addr 大于等于起始地址，且小于结束地址，就说明命中了这个区域
        if (addr >= vma->vm_start && addr < vma->vm_end) {
            return vma;
        }
    }
	/* Lab5 Task1 e*/
    
    return NULL;
}


//在进程的虚拟地址空间中创建一个新的虚拟内存区域（Virtual Memory Area, VMA）。
// 它是实现“按需分页加载（Demand Paging）”的基础，因为它允许内核先记录下内存区域的布局（“先占位”），
// 而不必立即分配真实的物理内存。
uint64_t do_mmap(struct mm_struct *mm, uint64_t addr, uint64_t len,
		 uint64_t vm_pgoff, uint64_t vm_filesz, uint64_t flags,
		 void *file)
//file: 文件指针。如果为 NULL，表示这是一个“匿名映射”（如栈、堆）；如果非空，表示这是一个“文件映射”（如可执行程序的代码段）。
//mm: 指向进程内存管理结构体 mm_struct 的指针，新创建的 VMA 将被加入该进程的 mmap 链表中。
//addr: 虚拟内存区域的起始地址（vm_start）。
{
	if (!vma_cache)// 函数首先检查全局的 vma_cache 是否已创建。如果没有，
	// 则通过 kmem_cache_create 创建一个专门用于分配 vm_area_struct 结构体的缓存池，以提高频繁创建和释放 VMA 的效率。
		vma_cache = kmem_cache_create("vma_struct",
					      sizeof(struct vm_area_struct));

	struct vm_area_struct *vma = kmem_cache_alloc(vma_cache);
	// 从缓存池中申请一个空的 vm_area_struct 实例。如果内存不足分配失败，输出错误日志并返回 0。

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

	return vma->vm_start;//执行成功，返回该虚拟内存区域的起始地址。
}


//触发加载：只有当 CPU 第一次访问这段地址触发 do_page_fault 时，
// 内核才会根据 do_mmap 记录在 VMA 里的信息，去真正地分配物理内存或读取文件内容。


// 加载 ELF 程序会立即分配物理页并建立映射。而在引入 VMA 之后，
// load_elf_binary 函数会改用 do_mmap 来记录各个段（Segment）的位置和权限。