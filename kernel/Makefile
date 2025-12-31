export

CROSS_COMPILE := riscv64-linux-gnu-
GCC := $(CROSS_COMPILE)gcc
LD := $(CROSS_COMPILE)ld
OBJCOPY := $(CROSS_COMPILE)objcopy
OBJDUMP := $(CROSS_COMPILE)objdump
NM := $(CROSS_COMPILE)nm

ISA := rv64imafd_zicsr_zifencei
ABI := lp64

CPPFLAGS := -I$(CURDIR)/include
CFLAGS := \
	-march=$(ISA) \
	-mabi=$(ABI) \
	-mcmodel=medany \
	-ffreestanding \
	-fno-builtin \
	-ffunction-sections \
	-fno-omit-frame-pointer \
	-fdata-sections \
	-nostartfiles \
	-nostdlib \
	-nostdinc \
	-static \
	-ggdb \
	-Og \
	-Wall \
	-Wno-override-init \
	-Wextra \
	-fno-pie \
	-MMD \
	-std=gnu11 \
	-lgcc \
	-Wl,--nmagic \
	-Wl,--gc-sections

.PHONY: all clean defconfig

all:
	$(MAKE) -C lib all
	$(MAKE) -C user all
	$(MAKE) -C fs all
	$(MAKE) -C arch/riscv all
	$(LD) $(LDFLAGS) -T arch/riscv/kernel/vmlinux.lds \
		arch/riscv/kernel/*.o \
		lib/*.o \
		fs/*.o \
		user/uapp.o \
		-o vmlinux
	mkdir -p arch/riscv/boot
	$(OBJCOPY) -O binary vmlinux arch/riscv/boot/Image
	$(OBJDUMP) -S vmlinux > vmlinux.asm
	$(NM) vmlinux > System.map
	# Build finished!

clean:
	$(MAKE) -C lib clean
	$(MAKE) -C user clean
	$(MAKE) -C fs clean
	$(MAKE) -C arch/riscv clean
	rm -rf vmlinux vmlinux.asm System.map arch/riscv/boot
	# Clean finished!

defconfig:

format:
	find . -name "*.c" -o -name "*.h" | xargs -r clang-format -i
