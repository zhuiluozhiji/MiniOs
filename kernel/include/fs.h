#ifndef __FS_H__
#define __FS_H__

#include <stdint.h>
#include <cache.h>

#define MAX_PATH_LENGTH 80

#define SEEK_SET 0
#define SEEK_CUR 1
#define SEEK_END 2

#define ERROR_FILE_NOT_OPEN 255

#define FILE_READABLE 0x1
#define FILE_WRITABLE 0x2

#define FS_TYPE_FAT32 0x1
#define FS_TYPE_EXT2 0x2

struct fat32_dir {
	uint32_t cluster; // 文件的目录项所在的簇
	uint32_t index; // 文件的目录项是该簇中的第几个目录项
};

struct fat32_file {
	uint32_t cluster; // 文件开头所在的簇
	struct fat32_dir dir; // 文件的目录项信息
};

struct file {
	struct list_head list;
	int fd; /* 文件描述符编号 */
	uint32_t opened; /* 文件是否打开 */
	uint32_t perms; /* 文件权限 */
	int64_t cfo; /* 当前文件偏移 */
	uint32_t fs_type; /* 文件系统类型 */

	union {
		struct fat32_file fat32_file;
	};

	/* 文件操作函数指针 */
	int64_t (*lseek)(struct file *file, int64_t offset, uint64_t whence);
	int64_t (*write)(struct file *file, const void *buf, uint64_t len);
	int64_t (*read)(struct file *file, void *buf, uint64_t len);

	char path[MAX_PATH_LENGTH]; /* 文件路径 */
};

struct files_struct {
	struct list_head fd_list;
};

/**
 * @brief 通过文件描述符查找文件结构体
 * @param files 进程的文件描述符表
 * @param fd 文件描述符
 * @return 文件结构体指针，未找到返回 NULL
 */
struct file *find_file_by_fd(struct files_struct *files, int fd);

/**
 * @brief 初始化文件描述符表，创建标准流文件结构体
 * @param files 进程的文件描述符表
 */
void file_init(struct files_struct *files);

/**
 * @brief 复制文件描述符表
 * @param new_files 目标文件描述符表
 * @param old_files 源文件描述符表
 */
void copy_files(struct files_struct *new_files, struct files_struct *old_files);

/**
 * @brief 释放文件描述符表包含的文件结构体
 * @param files 进程的文件描述符表
 */
void free_files(struct files_struct *files);

/**
 * @brief 关闭文件描述符，释放对应的文件结构体
 * @param files 进程的文件描述符表
 * @param fd 文件描述符
 * @return 0 成功，-1 失败
 */
int64_t free_file(struct files_struct *files, int fd);

/**
 * @brief 打开文件，分配文件描述符和文件结构体
 * @param files 进程的文件描述符表
 * @param path 文件路径
 * @param flags 文件权限标志
 * @return 文件描述符，失败返回 -1
 */
int64_t file_open(struct files_struct *files, const char *path, int flags);

/**
 * @brief 获取文件系统类型
 * @param filename 文件路径
 * @return 文件系统类型标志，失败返回 -1
 */
uint32_t get_fs_type(const char *filename);

#endif