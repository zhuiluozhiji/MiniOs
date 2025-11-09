OUTPUT_ARCH("riscv")

ENTRY(_start)

SECTIONS
{
    . = 0;

    .text : {
        *(.text.init)
        *(.text .text.*)
    }

    .rodata : {
        *(.rodata .rodata*)
    }

    .data : {
        *(.data .data.*)
        *(.sbss .sbss.*)
        *(.bss .bss.*)
    }
}
