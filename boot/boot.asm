; boot.asm
; entry point of kernel

BITS 32
GLOBAL _start
EXTERN kernel_main

_start:

    ; set stack
    mov esp, stack_top

    ; call C kernel
    call kernel_main

.hang:
    jmp .hang

section .bss
resb 16384
stack_top:
