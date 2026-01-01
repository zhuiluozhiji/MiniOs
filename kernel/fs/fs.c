#include <fs.h>
#include <stdint.h>
#include <vfs.h>
#include <mm.h>
#include <string.h>
#include <printk.h>
#include <fat32.h>
#include <cache.h>
#include <list.h>
#include <proc.h>

static struct kmem_cache *file_cache;


/* Bonus A */
// 查找文件描述符对应的文件结构体
struct file *find_file_by_fd(struct files_struct *files, int fd)
{
	struct list_head *pos;
	list_for_each(pos, &files->fd_list) {
		struct file *f = list_entry(pos, struct file, list);
		if (f->fd == fd)
			return f;
	}
	return NULL;
}
/* Bonus A */
// 分配一个新的文件结构体并分配一个未使用的 FD
struct file *alloc_fd_struct(struct files_struct *files)
{
	struct file *f = kmem_cache_alloc(file_cache);
	if (!f)
		return NULL;
	memset(f, 0, sizeof(struct file));

	// 简单策略：查找最小的未使用 fd
	int fd = 0;
	while (find_file_by_fd(files, fd)) {
		fd++;
	}
	f->fd = fd;
	
	list_add_tail(&f->list, &files->fd_list);
	return f;
}


// 声明外部定义的读写函数  我自己家的
extern int64_t stdin_read(struct file *file, void *buf, uint64_t len);
extern int64_t stdout_write(struct file *file, const void *buf, uint64_t len);
extern int64_t stderr_write(struct file *file, const void *buf, uint64_t len);

void file_init(struct files_struct *files)
{
	printk("[DEBUG] file_init called for files_struct at %p\n", files);
	if (!file_cache) {
		file_cache = kmem_cache_create("file_struct_cache",
					       sizeof(struct file));
	}

	INIT_LIST_HEAD(&files->fd_list);

	// 初始化标准流：stdin (0), stdout (1), stderr (2)
	
	/* Bonus A */
// stdin (fd = 0)
	struct file *stdin_file = kmem_cache_alloc(file_cache);
	memset(stdin_file, 0, sizeof(*stdin_file));
	stdin_file->fd = 0;
	stdin_file->opened = 1;
	stdin_file->perms = FILE_READABLE;
	stdin_file->read = stdin_read;
	list_add_tail(&stdin_file->list, &files->fd_list);

	// stdout (fd = 1)
	struct file *stdout_file = kmem_cache_alloc(file_cache);
	memset(stdout_file, 0, sizeof(*stdout_file));
	stdout_file->fd = 1;
	stdout_file->opened = 1;
	stdout_file->perms = FILE_WRITABLE;
	stdout_file->write = stdout_write;
	list_add_tail(&stdout_file->list, &files->fd_list);

	// stderr (fd = 2)
	struct file *stderr_file = kmem_cache_alloc(file_cache);
	memset(stderr_file, 0, sizeof(*stderr_file));
	stderr_file->fd = 2;
	stderr_file->opened = 1;
	stderr_file->perms = FILE_WRITABLE;
	stderr_file->write = stderr_write;
	list_add_tail(&stderr_file->list, &files->fd_list);
}

void copy_files(struct files_struct *new_files, struct files_struct *old_files)
{
	/* Bonus A */
	INIT_LIST_HEAD(&new_files->fd_list);
	struct list_head *pos;
	list_for_each(pos, &old_files->fd_list) {
		struct file *old_f = list_entry(pos, struct file, list);
		struct file *new_f = kmem_cache_alloc(file_cache);
		
		// 深拷贝 struct file
		memcpy(new_f, old_f, sizeof(struct file));
		
		// 重新初始化链表节点，并加入新链表
		INIT_LIST_HEAD(&new_f->list);
		list_add_tail(&new_f->list, &new_files->fd_list);
	}	
	return ;
}

void free_files(struct files_struct *files)
{
	struct list_head *pos, *n;
	list_for_each_safe(pos, n, &files->fd_list) {
		struct file *f = list_entry(pos, struct file, list);
		list_del(pos);
		kmem_cache_free(file_cache, f);
	}
	/* Bonus A */
	return ;
}

int64_t free_file(struct files_struct *files, int fd)
{
	struct file *f = find_file_by_fd(files, fd);
	if (!f)
		return -1;
	
	list_del(&f->list);
	kmem_cache_free(file_cache, f);
	return 0;
	/* Bonus A */
	return 0;
}

uint32_t get_fs_type(const char *filename)
{
	uint32_t ret;
	if (memcmp(filename, "/fat32/", 7) == 0) {
		ret = FS_TYPE_FAT32;
	} else if (memcmp(filename, "/ext2/", 6) == 0) {
		ret = FS_TYPE_EXT2;
	} else {
		ret = -1;
	}
	return ret;
}

int64_t file_open(struct files_struct *files, const char *path, int flags)
{
	struct file *f = alloc_fd_struct(files);
	if (!f)
		return -1;
	f->opened = 1;
	f->perms = flags;
	f->cfo = 0;
	f->fs_type = get_fs_type(path);
	memcpy(f->path, path, strlen(path) + 1);

	if (f->fs_type == FS_TYPE_FAT32) {
		/* Bonus A */
struct fat32_file fat_f = fat32_open_file(path);
        
        // 检查 cluster 是否为 0，约定 0 表示文件未找到
        if (fat_f.cluster == 0) {
            // 打开失败，必须回收刚刚分配的 fd 和 file结构
            free_file(files, f->fd);
            return -1;
        }

        // 填充 FAT32 特有的文件信息
        f->fat32_file = fat_f;
        // 绑定操作函数
        f->read = fat32_read;
        f->write = fat32_write;
        f->lseek = fat32_lseek;
	} else if (f->fs_type == FS_TYPE_EXT2) {
		LOG_ERR("Unsupport ext2\n");
		return -1;
	} else {
		LOG_ERR("Unknown fs type: %s\n", path);
		return -1;
	}

	return f->fd;
}
