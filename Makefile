BASE=arm-none-eabi-

# Instruments
CC=$(BASE)gcc
LD=$(BASE)ld
OBJCOPY=$(BASE)objcopy -I elf -O binary

#Flags
LD_SOURCE_MAP=-T linker_script.ld -Map=map_file.map
CFLAGS_C=-Wall -Werror -Wextra
CFLAGS_ARM=-mcpu=cortex-m4 -mthumb -ffreestanding

firmware.bin: firmware.elf
	$(OBJCOPY) $(^) $(@)

firmware.elf: firmware.o linker_script.ld
	$(LD) -o $(@) $(<) $(LD_SOURCE_MAP)

firmware.o: firmware.c
	$(CC) -c firmware.c $(CFLAGS_C) $(CFLAGS_ARM)

clean:
	rm -f firmware.o firmware.elf firmware.bin map_file.map

.PHONY: clean
