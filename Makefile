# Build config
ASM = nasm
LD  = ld
ASFLAGS = -f elf64
TARGET = server

all: $(TARGET)

$(TARGET): server.o
	$(LD) -o $@ $^

server.o: server.asm
	$(ASM) $(ASFLAGS) -o $@ $<

clean:
	rm -f *.o $(TARGET)
