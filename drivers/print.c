// print.c
// VGA text  printer for debugging

#include "print.h"

volatile char *video = (volatile char*)0xB8000;

int cursor = 0;

void print(const char *str)
{
    while (*str)
    {
        video[cursor++] = *str++;
        video[cursor++] = 0x07; // light grey color
    }
}
