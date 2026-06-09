#
# Makefile
#
CSOURCES=$(shell find -iname "*.c")
COBJECTS=$(patsubst %.c, %.o, $(CSOURCES))
SSOURCES=$(shell find -iname "*.s")
SOBJECTS=$(patsubst %.s, %.o, $(SSOURCES))

CC=gcc
LD=ld
CFLAGS=-nostdlib -fno-builtin -m32
LDFLAGS=-melf_i386 -Tlink.ld
ASFLAGS=-felf

all: $(COBJECTS) $(SOBJECTS) link update

bochs:
	bochs scripts/run_bochs.sh

update:
	@echo Updating floppy image...
	@bash scripts/run_bochs.sh

clean:
	@echo Remove object files...
	@-rm -f $(COBJECTS) $(SOBJECTS) kernel

link:
	@echo Linking...
	@$(LD) $(LDFLAGS) -o kernel $(SOBJECTS) $(COBJECTS)

.s.o:
	@echo Assembling $<
	@nasm $(ASFLAGS) $<

.c.o:
	@echo Compiling...
	@$(CC) $(CFLAGS) -o $@ -c $<