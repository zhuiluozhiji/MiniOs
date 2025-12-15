#ifndef __COMPLETION_H__
#define __COMPLETION_H__

#include <stdbool.h>

struct task_struct;

/**
 * @brief Completion 结构体
 *
 * 该实现仅支持一个等待者
 */
struct completion {
	unsigned int done;
	struct task_struct *waiter;
};

/**
 * @brief 初始化 Completion 结构体
 *
 * @param comp 指向 Completion 结构体的指针
 */
void init_completion(struct completion *comp);

/**
 * @brief 重新初始化 Completion 结构体
 *
 * @param comp 指向 Completion 结构体的指针
 */
void reinit_completion(struct completion *comp);

/**
 * @brief 等待 Completion 完成
 *
 * @param comp 指向 Completion 结构体的指针
 */
void wait_for_completion(struct completion *comp);

/**
 * @brief 标记 Completion 为完成状态
 *
 * @param comp 指向 Completion 结构体的指针
 */
void complete(struct completion *comp);

/**
 * @brief 检查 Completion 是否完成
 *
 * @param comp 指向 Completion 结构体的指针
 * @return true 如果完成，false 否则
 */
bool completion_done(struct completion *comp);

#endif
