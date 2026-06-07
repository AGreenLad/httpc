# todo switch to cmake
CC = cc
CFLAGS = -Wall -Wextra -Werror -g
SRC_DIR = ./src
OBJ_DIR = ./obj
TARGET = bin/debug/http
# todo improve this
SRCS = $(shell find . -name *.c)
OBJS = $(SRCS:%.c=$(OBJ_DIR)/%.o)

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $^

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) -c $(CFLAGS) $< -o $@


clean:
	rm -f obj/*; rm bin/debug/http
