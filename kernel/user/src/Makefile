C_SRC := $(wildcard *.c)
OBJ := $(C_SRC:.c=.o) $(ASM_SRC:.S=.o)
DEPS := $(C_SRC:.c=.d) $(ASM_SRC:.S=.d)

.PHONY: all clean

all: $(OBJ)

clean:
	rm -f *.o *.d *.map *.asm *.elf

%.o: %.c
	$(GCC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -c $<

-include $(DEPS)
