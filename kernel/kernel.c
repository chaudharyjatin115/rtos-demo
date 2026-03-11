// kernel.c
// Main kernel for rtos-demo

#include "print.h"

void kernel_main()
{
    // print boot message
    print("RTOS Demo Kernel Started\n");

    // infinit loop so cpu does not exists
    while (1)
    {
    }
}
