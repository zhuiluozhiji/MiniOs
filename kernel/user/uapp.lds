OUTPUT_ARCH("riscv")

ENTRY(main)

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
