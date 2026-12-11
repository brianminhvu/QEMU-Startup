CC = arm-none-eabi-gcc

CFLAGS = -mcpu=cortex-m3 \  #compiles for Cortex-M3
         -mthumb \ #uses Thumb instruction set
         -ffreestanding \ #compiles without assuming hosted os
         -fno-builtin \ 
         -Wall \
         -Wextra \
         -g #includes debugging info

LDFLAGS = -nostdlib \ #avoids linking standard system libraries
          -T linker.ld \ #uses custom memory layout
          -Wl,-Map=build/firmware.map \
          -Wl,--build-id=none

SRC = src/main.c startup/startup.c

TARGET = build/firmware.elf

all: $(TARGET)

$(TARGET): $(SRC) linker.ld
	mkdir -p build
	$(CC) $(CFLAGS) $(SRC) $(LDFLAGS) -o $(TARGET)

clean:
	rm -rf build

.PHONY: all clean