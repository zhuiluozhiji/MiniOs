CPPFLAGS += -I$(CURDIR)/include

LIB_SRC := $(wildcard ../lib/*.c) $(wildcard lib/*.c)
LIB_OBJ := $(LIB_SRC:.c=.o)
UAPP_SRC := $(wildcard src/*.c)
UAPP_ELF := $(UAPP_SRC:.c=.elf)
LIB_OBJ := $(LIB_SRC:.c=.o)
UAPP_SRC := $(wildcard src/*.c)
UAPP_ELF := $(UAPP_SRC:.c=.elf)
UAPP_ASM := $(UAPP_SRC:.c=.asm)
UAPP_map := $(UAPP_SRC:.c=.map)

GEN_UAPP := $(CURDIR)/uapp.sh

.PHONY: all clean

all:
	$(MAKE) -C ../lib all
	$(MAKE) -C lib all
	$(MAKE) -C src all
	$(MAKE) uapp.o $(UAPP_ASM) $(UAPP_map)

uapp.S: $(GEN_UAPP) $(UAPP_ELF)
	$(GEN_UAPP) $@ $(UAPP_ELF)

uapp.o: uapp.S
	$(GCC) $(CFLAGS) -c $<

%.elf: %.o $(LIB_OBJ)
	$(LD) $(LDFLAGS) -T uapp.lds -o $@ $< $(LIB_OBJ)

%.asm: %.elf
	$(OBJDUMP) -S $< > $@

%.map: %.elf
	$(NM) $< > $@

clean:
	$(MAKE) -C src clean
	$(MAKE) -C lib clean
	rm -f *.o *.d *.elf *.bin *.asm *.map uapp.S
