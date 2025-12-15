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
#include <string.h>
#include <test.h>
#include <completion.h>

#define UAPPMAG "UAPP"
#define LAB1 "\x1b[34m[Lab1]\x1b[0m "

extern char _sramdisk[];

static struct completion common_comp;

int noisy_kthread(void *)
{
	LOG_INFO("noisy_kthread started, pid = %" PRIu64 "\n", current->pid);

	clock_t start_time = clock();
	while (1) {
		if ((clock() - start_time) >= (CLOCKS_PER_SEC / 10)) {
			printk("N");
			start_time = clock();
		}
	}
}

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
<<<<<<< HEAD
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
=======
	printk(LAB1 "sstatus: %#08lx\n", csr_read(sstatus));
	printk(LAB1 "sie: %#08lx\n", csr_read(sie));
	printk(LAB1 "sip: %#08lx\n", csr_read(sip));
	csr_write(sie, SIE_SSIE);
	csr_set(sstatus, SSTATUS_SIE);
	csr_set(sip, SIP_SSIP);
>>>>>>> upstream/lab5

	uint64_t num_loops = 10000;
	uint64_t time_start = clock();
	for (volatile uint64_t i = 0; i < num_loops; i += 1) {
		// do nothing, just waste time
	}
	uint64_t time_end = clock();
	printk(LAB1 "time spent for %lu loops: %lu seconds (%lu clocks)\n",
	       num_loops, (time_end - time_start) / CLOCKS_PER_SEC,
	       time_end - time_start);

	kernel_thread(kthreadd, NULL); // Lab2 Test3
	schedule();
	init_completion(&common_comp);

	/* Lab1 Task4 */
	printk(LAB1 "Enabling Timer Interrupts\n");
	csr_set(sie, SIE_STIE);

#ifdef TEST_LAB2
	kthread_create(test_sched, &common_comp); // Lab2 Test4
	wait_for_completion(&common_comp);
	reinit_completion(&common_comp);
#endif

	struct task_struct *nkthread = kthread_create(noisy_kthread, NULL);

	if (strcmp((char *)_sramdisk, UAPPMAG) != 0) {
		PANIC("UAPP: bad magic\n");
	}
	uint64_t *app_table = (uint64_t *)(_sramdisk + sizeof(UAPPMAG));
	uint64_t app_index = 0;
	uint64_t app_offset = app_table[app_index++];
	struct task_struct *app_proc;

	// 第一个 app 创建 5 份，同时运行
	for (int i = 0; i < 5; i++) {
		void *app_addr = (void *)app_table + app_offset;
		app_proc = user_mode_thread(app_addr);
	}
	app_proc->wait_comp = &common_comp;
	wait_for_completion(&common_comp);
	reinit_completion(&common_comp);
	kill(nkthread);

	// 剩余 app 逐个运行
	while ((app_offset = app_table[app_index++])) {
		void *app_addr = (void *)app_table + app_offset;
		struct task_struct *app_proc = user_mode_thread(app_addr);
		app_proc->wait_comp = &common_comp;
		wait_for_completion(&common_comp);
		reinit_completion(&common_comp);
	}

	// 最后跑一个 kthread 证明系统还活着，不是卡住了
	nkthread = kthread_create(noisy_kthread, NULL);


	csr_set(0x104, SIE_STIE); // 使能 S 模式下的定时器中断
	sbi_set_timer(0);          // 立即触发一次定时器中断



	
	// __builtin_unreachable();
	do_exit(0);
}
