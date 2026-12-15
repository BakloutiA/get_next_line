NAME		= get_next_line.a

CC			= cc
BUFFER_SIZE	= 42
CFLAGS		= -Wall -Wextra -Werror -D BUFFER_SIZE=$(BUFFER_SIZE)

SRCS		= get_next_line.c \
			  get_next_line_utils.c

OBJS		= $(SRCS:.c=.o)

AR			= ar rcs
RM			= rm -f

all: $(NAME)

$(NAME): $(OBJS)
	$(AR) $(NAME) $(OBJS)

%.o: %.c get_next_line.h
	$(CC) $(CFLAGS) -c $< -o $@

test: $(NAME)
	$(CC) $(CFLAGS) tests/main.c $(NAME) -I. -o test_gnl
	./test_gnl tests/sample.txt

clean:
	$(RM) $(OBJS)

fclean: clean
	$(RM) $(NAME) test_gnl

re: fclean all

.PHONY: all clean fclean re test
