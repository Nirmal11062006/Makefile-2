CC = gcc

DEBUG_FLAGS = -Wall -g -Iinclude
RELEASE_FLAGS = -Wall -O2 -Iinclude

SRC = $(wildcard src/*.c)

UTIL_OBJ = build/utils.o

TOOLS = myls mycat mycp

OBJ = $(patsubst src/%.c,build/%.o,$(SRC))

MAIN_OBJ = $(filter-out build/utils.o,$(OBJ))

DEP = $(OBJ:.o=.d)

CFLAGS = $(DEBUG_FLAGS)

-include $(DEP)

.PHONY: all clean install uninstall debug release

all: build bin $(TOOLS)

build:
	mkdir -p build

bin:
	mkdir -p bin
	mkdir -p bin/installed

myls: build/myls.o
	$(CC) $(CFLAGS) -o bin/myls build/myls.o

mycat: build/mycat.o $(UTIL_OBJ)
	$(CC) $(CFLAGS) -o bin/mycat build/mycat.o $(UTIL_OBJ)

mycp: build/mycp.o $(UTIL_OBJ)
	$(CC) $(CFLAGS) -o bin/mycp build/mycp.o $(UTIL_OBJ)

build/%.o: src/%.c
	$(CC) $(CFLAGS) -MMD -c $< -o $@

install:
	cp bin/myls bin/installed/
	cp bin/mycat bin/installed/
	cp bin/mycp bin/installed/

uninstall:
	rm -f bin/installed/myls
	rm -f bin/installed/mycat
	rm -f bin/installed/mycp

debug:
	$(MAKE) CFLAGS="$(DEBUG_FLAGS)"

release:
	$(MAKE) CFLAGS="$(RELEASE_FLAGS)"

clean:
	rm -rf build bin
