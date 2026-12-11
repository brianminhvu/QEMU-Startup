#include <stdint.h>

// Print a string using QEMU semihosting
void semihosting_write(const char *message)
{
    register uint32_t operation asm("r0") = 0x04; //r0 contains semihosting operation number,  0x04 = SYS_WRITE0 prints a null-terminanted string
    register const char *argument asm("r1") = message; //r1 contains address of string

    asm volatile (
        "bkpt 0xAB" //triggers semihosting operation
        : "+r" (operation)
        : "r" (argument)
        : "memory"
    );
}

int main(void)
{
    semihosting_write("Hello from ARM Cortex-M3!\n");

    while (1)
    {
        asm volatile("wfi"); //wait for interupt
    }

    return 0;
}