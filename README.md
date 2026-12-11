# QEMU-Startup
A minimal bare-metal ARM Cortex-M3 firmware example that runs under QEMU.
It prints a message using ARM semihosting and then remains idle in a wait-for-interrupt loop.
## Requirements
- GNU Arm Embedded toolchain, including `arm-none-eabi-gcc`
- GNU Make
- QEMU ARM system emulator, `qemu-system-arm`
On Debian or Ubuntu, install the dependencies with:
```bash
sudo apt update
sudo apt install gcc-arm-none-eabi make qemu-system-arm
```
## Build
```bash
make
```
The build produces:
- `build/firmware.elf` — executable ELF firmware
- `build/firmware.map` — linker map
To remove generated build files:
```bash
make clean
```
## Run
Launch the firmware on QEMU's Stellaris LM3S6965EVB Cortex-M3 machine:
```bash
qemu-system-arm \
  -M lm3s6965evb \
  -nographic \
  -semihosting-config enable=on,target=native \
  -kernel build/firmware.elf
```
The program should print:
```text
Hello from ARM Cortex-M3!
```
Press `Ctrl+A`, then `X` to exit QEMU.
## How it works
- `src/main.c` contains the application entry point. It invokes semihosting
  operation `SYS_WRITE0` to print the startup message and then enters `WFI`.
- `startup/startup.c` defines the reset handler and initial vector table.
- `linker.ld` defines 4 MiB of FLASH at `0x00000000`, 4 MiB of RAM at
  `0x20000000`, and initializes the stack pointer at the top of RAM.
- `Makefile` compiles the sources for Cortex-M3 with Thumb instructions and
  links the firmware to the custom memory layout.