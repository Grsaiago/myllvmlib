CC = clang
CFLAGS =

SRC_DIR = src
OBJ_DIR = objs

NAME = myllvmlib
TEST_NAME = test_$(NAME)

SRCS = $(wildcard $(SRC_DIR)/*.ll)

OBJS = $(patsubst $(SRC_DIR)/%.ll,$(OBJ_DIR)/%.o,$(SRCS))

.PHONY: all
all: help

$(NAME): $(OBJS)
	$(CC) $(OBJS) -o $(NAME)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.ll | $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

.PHONY: help
help: ## Show this help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'


.PHONY: build
build: $(OBJS) ## Builds the lib files
