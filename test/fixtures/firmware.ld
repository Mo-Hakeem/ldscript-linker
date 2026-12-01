OUTPUT_FORMAT("elf32-littlearm", "elf32-bigarm", "elf32-littlearm")
OUTPUT_ARCH(arm)
ENTRY(Reset_Handler)

MEMORY {
  FLASH (rx) : ORIGIN = 0x08000000, LENGTH = 0x00100000
  SRAM (xrw) : ORIGIN = 0x20000000, LENGTH = 0x00040000
  CCMRAM (xrw) : ORIGIN = 0x10000000, LENGTH = 0x00010000
  BACKUP (rw) : ORIGIN = 0x40024000, LENGTH = 0x00001000
}

SECTIONS {
  .isr_vector : { KEEP(*(.isr_vector)) } > FLASH
  .text : { *(.text.reset) *(.text .text.* .gnu.linkonce.t.*) } > FLASH
  .rodata : { *(.rodata .rodata.* .gnu.linkonce.r.*) } > FLASH
  .ARM.extab : { *(.ARM.extab .ARM.extab.*) } > FLASH
  .ARM.exidx : { *(.ARM.exidx*) } > FLASH
  .init_array : { KEEP(*(SORT(.init_array.*))) KEEP(*(.init_array)) } > SRAM
  .fini_array : { KEEP(*(SORT(.fini_array.*))) KEEP(*(.fini_array)) } > SRAM
  .data : { *(.data .data.* .gnu.linkonce.d.*) } > SRAM
  .bss : { *(.bss .bss.* COMMON) } > SRAM
  .ccmram : { *(.ccmram .ccmram.*) } > CCMRAM
  .backup : { *(.backup .backup.*) } > BACKUP
  .debug_info : { *(.debug_info*) } > FLASH
  .debug_abbrev : { *(.debug_abbrev*) } > FLASH
  .debug_line : { *(.debug_line*) } > FLASH
  .text.app00 : { *(.text.app00*) } > FLASH
  .rodata.app00 : { *(.rodata.app00*) } > FLASH
  .data.app00 : { *(.data.app00*) } > SRAM
  .bss.app00 : { *(.bss.app00*) } > SRAM
  .text.app01 : { *(.text.app01*) } > FLASH
  .rodata.app01 : { *(.rodata.app01*) } > FLASH
  .data.app01 : { *(.data.app01*) } > SRAM
  .bss.app01 : { *(.bss.app01*) } > SRAM
  .text.app02 : { *(.text.app02*) } > FLASH
  .rodata.app02 : { *(.rodata.app02*) } > FLASH
  .data.app02 : { *(.data.app02*) } > SRAM
  .bss.app02 : { *(.bss.app02*) } > SRAM
  .text.app03 : { *(.text.app03*) } > FLASH
  .rodata.app03 : { *(.rodata.app03*) } > FLASH
  .data.app03 : { *(.data.app03*) } > SRAM
  .bss.app03 : { *(.bss.app03*) } > SRAM
  .text.app04 : { *(.text.app04*) } > FLASH
  .rodata.app04 : { *(.rodata.app04*) } > FLASH
  .data.app04 : { *(.data.app04*) } > SRAM
  .bss.app04 : { *(.bss.app04*) } > SRAM
  .text.app05 : { *(.text.app05*) } > FLASH
  .rodata.app05 : { *(.rodata.app05*) } > FLASH
  .data.app05 : { *(.data.app05*) } > SRAM
  .bss.app05 : { *(.bss.app05*) } > SRAM
  .text.app06 : { *(.text.app06*) } > FLASH
  .rodata.app06 : { *(.rodata.app06*) } > FLASH
  .data.app06 : { *(.data.app06*) } > SRAM
  .bss.app06 : { *(.bss.app06*) } > SRAM
  .text.app07 : { *(.text.app07*) } > FLASH
  .rodata.app07 : { *(.rodata.app07*) } > FLASH
  .data.app07 : { *(.data.app07*) } > SRAM
  .bss.app07 : { *(.bss.app07*) } > SRAM
  .text.app08 : { *(.text.app08*) } > FLASH
  .rodata.app08 : { *(.rodata.app08*) } > FLASH
  .data.app08 : { *(.data.app08*) } > SRAM
  .bss.app08 : { *(.bss.app08*) } > SRAM
  .text.app09 : { *(.text.app09*) } > FLASH
  .rodata.app09 : { *(.rodata.app09*) } > FLASH
  .data.app09 : { *(.data.app09*) } > SRAM
  .bss.app09 : { *(.bss.app09*) } > SRAM
  .text.app10 : { *(.text.app10*) } > FLASH
  .rodata.app10 : { *(.rodata.app10*) } > FLASH
  .data.app10 : { *(.data.app10*) } > SRAM
  .bss.app10 : { *(.bss.app10*) } > SRAM
  .text.app11 : { *(.text.app11*) } > FLASH
  .rodata.app11 : { *(.rodata.app11*) } > FLASH
  .data.app11 : { *(.data.app11*) } > SRAM
  .bss.app11 : { *(.bss.app11*) } > SRAM
  .text.app12 : { *(.text.app12*) } > FLASH
  .rodata.app12 : { *(.rodata.app12*) } > FLASH
  .data.app12 : { *(.data.app12*) } > SRAM
  .bss.app12 : { *(.bss.app12*) } > SRAM
  .text.app13 : { *(.text.app13*) } > FLASH
  .rodata.app13 : { *(.rodata.app13*) } > FLASH
  .data.app13 : { *(.data.app13*) } > SRAM
  .bss.app13 : { *(.bss.app13*) } > SRAM
  /DISCARD/ : { *(.*.note.GNU-stack) *(.*.comment) }
  __stack_top = ORIGIN(SRAM) + LENGTH(SRAM);
  __heap_base = .;
  __etext = .;
  ASSERT(SIZEOF(.bss) < 0x20000, "BSS overflow");
  ASSERT(__stack_top > __heap_base, "Heap/stack overlap");
}
