#include <fat32.h>
#include <printk.h>
#include <virtio.h>
#include <string.h>
#include <mbr.h>
#include <mm.h>
#include <vfs.h>
#include <log.h>
#include <csr.h> // [新增] 引入 csr.h



// [新增] 辅助函数：拷贝数据到用户空间
static void __copy_to_user(void *dst, const void *src, uint64_t len) {
    csr_set(sstatus, SSTATUS_SUM);
    memcpy(dst, src, len);
    csr_clear(sstatus, SSTATUS_SUM);
}

// [新增] 辅助函数：从用户空间拷贝数据
static void __copy_from_user(void *dst, const void *src, uint64_t len) {
    csr_set(sstatus, SSTATUS_SUM);
    memcpy(dst, src, len);
    csr_clear(sstatus, SSTATUS_SUM);
}

struct fat32_bpb fat32_header;
struct fat32_volume fat32_volume;

uint8_t fat32_buf[VIRTIO_BLK_SECTOR_SIZE];
uint8_t fat32_table_buf[VIRTIO_BLK_SECTOR_SIZE];

uint64_t cluster_to_sector(uint64_t cluster)
{
	return (cluster - 2) * fat32_volume.sec_per_cluster +
	       fat32_volume.first_data_sec;
}

uint32_t next_cluster(uint64_t cluster)
{
	uint64_t fat_offset = cluster * 4;
	uint64_t fat_sector = fat32_volume.first_fat_sec +
			      fat_offset / VIRTIO_BLK_SECTOR_SIZE;
	virtio_blk_read_sector(fat_sector, fat32_table_buf);
	int index_in_sector = fat_offset % VIRTIO_BLK_SECTOR_SIZE;
	uint32_t next = *(uint32_t *)(fat32_table_buf + index_in_sector);
	next &= 0x0FFFFFFF;

	return next;
}

// [1] 初始化 FAT32 卷信息
void fat32_init(uint64_t lba, uint64_t size)
{
	virtio_blk_read_sector(lba, (void *)&fat32_header);

	/* Bonus A */
	// 根据 FAT32 Spec 计算关键区域的扇区位置
	// FAT表起始扇区 = 分区起始LBA + 保留扇区数
	fat32_volume.first_fat_sec = lba + fat32_header.rsvd_sec_cnt;
	// 每簇扇区数
	fat32_volume.sec_per_cluster = fat32_header.sec_per_clus;
	// FAT表大小（扇区数）
	fat32_volume.fat_sz = fat32_header.fat_sz32;
	// 数据区起始扇区 = FAT表起始 + (FAT表数量 * 每个FAT表大小)
	fat32_volume.first_data_sec = fat32_volume.first_fat_sec + 
                                  fat32_header.num_fats * fat32_volume.fat_sz;
}

int is_fat32(uint64_t lba)
{
	virtio_blk_read_sector(lba, (void *)&fat32_header);
	if (fat32_header.boot_sector_signature != 0xaa55) {
		return 0;
	}
	return 1;
}

int next_slash(const char *path)
{ // util function to be used in fat32_open_file
	int i = 0;
	while (path[i] != '\0' && path[i] != '/') {
		i++;
	}
	if (path[i] == '\0') {
		return -1;
	}
	return i;
}

void to_upper_case(char *str)
{ // util function to be used in fat32_open_file
	for (int i = 0; str[i] != '\0'; i++) {
		if (str[i] >= 'a' && str[i] <= 'z') {
			str[i] -= 32;
		}
	}
}

struct fat32_file fat32_open_file(const char *path)
{
	struct fat32_file file;
	memset(&file, 0, sizeof(file)); // 初始化为 0，表示未找到

	/* Bonus A */
	// 1. 解析路径，跳过 "/fat32/" 前缀
	int slash_idx = next_slash(path);
	// 如果路径以 / 开头，next_slash 返回 0，我们需要看下一个 slash
	// 简单的处理逻辑：定位到最后一个斜杠后的文件名
	// 根据题目设定，文件都在 /fat32/ 下，所以我们跳过前缀
	int start_idx = 0;
	if (path[0] == '/') {
		// 跳过 "/fat32/"，找到真正的文件名起始位置
		// 这里简单处理：寻找最后一个 '/'
		for(int k=0; path[k] != '\0'; k++) {
			if(path[k] == '/') start_idx = k + 1;
		}
	}

	// 2. 准备目标文件名（8.3格式的大写文件名，无后缀）
	char target_name[8];
	memset(target_name, ' ', 8); // FAT32 文件名不足8位补空格
	
	int i = 0;
	while (path[start_idx + i] != '\0' && i < 8) {
		target_name[i] = path[start_idx + i];
		i++;
	}
	to_upper_case(target_name); // 转换为大写

	// 3. 遍历根目录寻找文件
	// 根目录起始簇号
	uint32_t curr_cluster = fat32_header.root_clus;

	while (curr_cluster < 0x0FFFFFF8) {
		// 读取当前簇对应的扇区（简化假设：1簇 = 1扇区，或只读簇的第一个扇区）
		// 实验指导提到：本次实验中每个簇都只包含 1 个扇区
		uint64_t sec = cluster_to_sector(curr_cluster);
		virtio_blk_read_sector(sec, fat32_buf);

		struct fat32_dir_entry *entry = (struct fat32_dir_entry *)fat32_buf;
		
		// 遍历扇区内的目录项 (512 / 32 = 16项)
		for (int j = 0; j < FAT32_ENTRY_PER_SECTOR; j++) {
			// 结束标记
			if (entry[j].name[0] == 0x00) return file; // 未找到
			// 删除标记
			if (entry[j].name[0] == 0xE5) continue;
			// 长文件名属性，跳过
			if (entry[j].attr == 0x0F) continue;

			// 比较文件名（8字节）
			// memcmp 返回 0 表示相等
			if (memcmp(entry[j].name, target_name, 8) == 0) {
				// 找到文件！填充结构体
				file.cluster = ((uint32_t)entry[j].starthi << 16) | entry[j].startlow;
				file.dir.cluster = curr_cluster;
				file.dir.index = j;
				return file;
			}
		}

		// 获取下一个簇
		curr_cluster = next_cluster(curr_cluster);
	}

	return file;
}


// [3] 文件指针定位 (Lseek)
int64_t fat32_lseek(struct file *file, int64_t offset, uint64_t whence)
{
	if (whence == SEEK_SET) {
		/* Bonus A */
		file->cfo = offset;
	} else if (whence == SEEK_CUR) {
		/* Bonus A */
		file->cfo += offset;
	} else if (whence == SEEK_END) {
		/* Bonus A */
		// 需要获取文件大小。根据打开时保存的目录项位置重新读取目录项。
		uint64_t dir_sec = cluster_to_sector(file->fat32_file.dir.cluster);
		virtio_blk_read_sector(dir_sec, fat32_buf);
		struct fat32_dir_entry *entry = (struct fat32_dir_entry *)fat32_buf;
		uint32_t file_size = entry[file->fat32_file.dir.index].size;

		file->cfo = file_size + offset;
	} else {
		LOG_ERR("fat32_lseek: whence not implemented\n");
		while (1)
			;
	}
	return file->cfo;
}

uint64_t fat32_table_sector_of_cluster(uint32_t cluster)
{
	return fat32_volume.first_fat_sec +
	       cluster / (VIRTIO_BLK_SECTOR_SIZE / sizeof(uint32_t));
}


int64_t fat32_read(struct file *file, void *buf, uint64_t len)
{
	/* Bonus A */
    uint32_t curr = file->fat32_file.cluster;
    uint64_t offset = file->cfo;
    uint64_t cluster_size = fat32_volume.sec_per_cluster * VIRTIO_BLK_SECTOR_SIZE;

    while (offset >= cluster_size && curr < 0x0FFFFFF8) {
        curr = next_cluster(curr);
        offset -= cluster_size;
    }
    
    if (curr >= 0x0FFFFFF8) return 0;

    uint64_t total_read = 0;
    while (len > 0 && curr < 0x0FFFFFF8) {
        uint64_t sec = cluster_to_sector(curr);
        virtio_blk_read_sector(sec, fat32_buf);

        uint64_t chunk = cluster_size - offset;
        if (chunk > len) chunk = len;

        // [修复] 使用 __copy_to_user 替代 memcpy
        // memcpy(buf + total_read, fat32_buf + offset, chunk); 
        __copy_to_user(buf + total_read, fat32_buf + offset, chunk);

        total_read += chunk;
        len -= chunk;
        file->cfo += chunk;
        
        offset = 0;
        curr = next_cluster(curr);
    }
	return total_read;
}

int64_t fat32_write(struct file *file, const void *buf, uint64_t len)
{
	/* Bonus A */
    uint32_t curr = file->fat32_file.cluster;
    uint64_t offset = file->cfo;
    uint64_t cluster_size = fat32_volume.sec_per_cluster * VIRTIO_BLK_SECTOR_SIZE;

    while (offset >= cluster_size && curr < 0x0FFFFFF8) {
        curr = next_cluster(curr);
        offset -= cluster_size;
    }
    if (curr >= 0x0FFFFFF8) return 0;

    uint64_t total_written = 0;

    while (len > 0 && curr < 0x0FFFFFF8) {
        uint64_t sec = cluster_to_sector(curr);
        virtio_blk_read_sector(sec, fat32_buf); 

        uint64_t chunk = cluster_size - offset;
        if (chunk > len) chunk = len;

        // [修复] 使用 __copy_from_user 替代 memcpy
        // memcpy(fat32_buf + offset, buf + total_written, chunk);
        __copy_from_user(fat32_buf + offset, buf + total_written, chunk);
        
        virtio_blk_write_sector(sec, fat32_buf);

        total_written += chunk;
        len -= chunk;
        file->cfo += chunk;
        
        offset = 0;
        curr = next_cluster(curr);
    }
	return total_written;
}