CC = cc
CFLAGS = -Wall -Wextra -Werror -Iinclude -g
SRC_DIR = ./src
OBJ_DIR = ./obj
BIN_DIR = bin
TARGET = http
# todo improve this
SRC_NAMES = request.c connection.c map.c http.c socket.c vec.c response.c parse_request.c tpool.c log.c
SRCS = $(SRC_NAMES:%.c=$(SRC_DIR)/%.c)
OBJS = $(SRC_NAMES:%.c=$(OBJ_DIR)/%.o)

all: $(BIN_DIR) $(TARGET)

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $^

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) -c $(CFLAGS) $< -o $@


clean:
	rm -f obj/*; rm $(BIN_DIR)/http
