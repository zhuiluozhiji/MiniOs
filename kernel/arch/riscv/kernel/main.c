#include <stdint.h>
#include <stdnoreturn.h>
#include <printk.h>
#include <proc.h>
#include <sbi.h>
#include <time.h>
#include <stdbool.h>
#include <csr.h>
#include <kthread.h>
#include <log.h>
#include "test.h"

extern char _sramdisk[];

noreturn void start_kernel(void)
{
	printk("Hello, ZJU OS 2025!\n");
	printk("SBI spec version: %#08lx\n", sbi_get_spec_version().value);
	printk("SBI impl id: %#lx\n", sbi_get_impl_id().value);
	printk("SBI impl version: %#08lx\n", sbi_get_impl_version().value);
	printk("SBI machine vendor id: %lu\n", sbi_get_mvendorid().value);
	printk("SBI machine arch id: %lu\n", sbi_get_marchid().value);
	printk("SBI machine imp id: %lu\n", sbi_get_mimpid().value);

	/* Lab1 Task3 */
	// 打印 S 模式状态寄存器、使能寄存器和挂起寄存器
	printk("sstatus: 0x%lx\n", csr_read(0x100));//0x100
	printk("sie: 0x%lx\n", csr_read(0x104));//0x104
	printk("sip: 0x%lx\n", csr_read(0x144));//0x144

	// 只使能 S 模式软件中断
	csr_write(0x104, SIE_SSIE);

	// 使能 S 模式全局中断
	csr_set(0x100, SSTATUS_SIE);

	// 触发一次软件中断
	csr_set(0x144, SIP_SSIP);


	/* Lab1 Task3 */

	uint64_t num_loops = 10000;
	uint64_t time_start = clock();
	for (volatile uint64_t i = 0; i < num_loops; i += 1) {
		// do nothing, just waste time
	}
	uint64_t time_end = clock();
	printk("time spent for %lu loops: %lu seconds (%lu clocks)\n",
	       num_loops, (time_end - time_start) / CLOCKS_PER_SEC,
	       time_end - time_start);

	user_mode_thread(_sramdisk); // Lab4 Test
	kernel_thread(kthreadd, NULL); // Lab2 Test3
	user_mode_thread(_sramdisk); // Lab4 Test
	kthread_create(test_sched, NULL); // Lab2 Test4

	/* Lab1 Task4 */


	csr_set(0x104, SIE_STIE); // 使能 S 模式下的定时器中断
	sbi_set_timer(0);          // 立即触发一次定时器中断



	
	// __builtin_unreachable();
	do_exit(0);
}
