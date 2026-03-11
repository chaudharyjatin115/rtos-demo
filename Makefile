CC = gcc
ASM = nasm

CFLAGS = -m32 -ffreestanding -c
LDFLAGS = -m elf_i386

all: build/kernel.bin

build/boot.o:
	$(ASM) -f elf32 boot/boot.asm -o build/boot.o

build/kernel.o:
	$(CC) $(CFLAGS) kernel/kernel.c -o build/kernel.o -Iinclude

build/print.o:
	$(CC) $(CFLAGS) drivers/print.c -o build/print.o -Iinclude

build/kernel.bin: build/boot.o build/kernel.o build/print.o
	ld $(LDFLAGS) -T linker.ld -o build/kernel.bin build/boot.o build/kernel.o build/print.o

run: all
	mkdir -p iso/boot/grub
	cp build/kernel.bin iso/boot/
	cp boot/grub.cfg iso/boot/grub/

	grub-mkrescue -o rtos.iso iso

	qemu-system-i386 -cdrom rtos.iso
