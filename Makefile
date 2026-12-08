
CROSS_COMPILE ?= aarch64-linux-gnu-
CC = $(CROSS_COMPILE)gcc

CFLAGS = -Wall -Wextra
PICFLAGS = -fPIC

.PHONY: all clean

all: hello

src/main.o: src/main.c src/message.h
	$(CC) $(CFLAGS) -c $< -o $@

src/message.o: src/message.c src/message.h
	$(CC) $(CFLAGS) $(PICFLAGS) -c $< -o $@

libmessage.so: src/message.o
	$(CC) -shared -o $@ $^

hello: src/main.o libmessage.so
	$(CC) -o $@ src/main.o -L. -lmessage -Wl,-rpath,'$$ORIGIN'

clean:
	rm -f hello libmessage.so src/*.o
