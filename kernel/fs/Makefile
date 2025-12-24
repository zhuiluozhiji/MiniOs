C_SRC := $(wildcard *.c)
OBJ := $(C_SRC:.c=.o) $(ASM_SRC:.S=.o)
DEPS := $(C_SRC:.c=.d) $(ASM_SRC:.S=.d)

CFLAGS += -I../include -I../arch/riscv/include

.PHONY: all clean

all: $(OBJ)

clean:
	rm -f *.o *.d

%.o: %.c
	$(GCC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -c $<


-include $(DEPS)
