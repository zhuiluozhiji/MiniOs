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

struct file *find_file_by_fd(struct files_struct *files, int fd)
{
	/* Bonus A */
	return NULL;
}

struct file *alloc_fd_struct(struct files_struct *files)
{
	/* Bonus A */
	return NULL;
}

void file_init(struct files_struct *files)
{
	if (!file_cache) {
		file_cache = kmem_cache_create("file_struct_cache",
					       sizeof(struct file));
	}

	INIT_LIST_HEAD(&files->fd_list);

	// 初始化标准流：stdin (0), stdout (1), stderr (2)
	
	/* Bonus A */
}

void copy_files(struct files_struct *new_files, struct files_struct *old_files)
{
	/* Bonus A */
	return ;
}

void free_files(struct files_struct *files)
{
	/* Bonus A */
	return ;
}

int64_t free_file(struct files_struct *files, int fd)
{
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
	} else if (f->fs_type == FS_TYPE_EXT2) {
		LOG_ERR("Unsupport ext2\n");
		return -1;
	} else {
		LOG_ERR("Unknown fs type: %s\n", path);
		return -1;
	}

	return f->fd;
}
