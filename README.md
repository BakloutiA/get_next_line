*This project has been created as part of the 42 curriculum by abaklout.*

# get_next_line

## Description

`get_next_line` reads a file descriptor one line at a time. Each call returns
the next line, including its trailing `\n` when there is one, and `NULL` once
the end of the file is reached or an error occurs.

The project is about static variables, dynamic memory management and
reading from file descriptors with a configurable buffer size.

## How it works

- A static array `stash[FD_MAX]` keeps the data that was read but not yet
  returned, one entry per file descriptor. Several files can therefore be read
  alternately without losing data.
- `read_and_stock` reads `BUFFER_SIZE` bytes at a time and appends them to the
  stash until it contains a newline or the file ends.
- `extract_line` copies everything up to and including the first `\n`.
- `clean_stash` keeps only what comes after that line for the next call.
- Every allocation is freed on all paths, including read errors and failed
  allocations.

## Files

| File | Content |
|------|---------|
| `get_next_line.c` | `get_next_line` and its static helpers |
| `get_next_line_utils.c` | `ft_strlen`, `ft_strchr`, `ft_strjoin`, `ft_substr` |
| `get_next_line.h` | prototypes, default `BUFFER_SIZE` (42) and `FD_MAX` (1024) |
| `tests/` | small test program and a sample file |

## Instructions

### Build

```bash
make                    # builds get_next_line.a with BUFFER_SIZE=42
make BUFFER_SIZE=1      # any buffer size
make clean              # remove object files
make fclean             # remove object files and the library
make re                 # rebuild from scratch
```

### Use

```c
#include "get_next_line.h"

int fd = open("file.txt", O_RDONLY);
char *line;

while ((line = get_next_line(fd)) != NULL)
{
    printf("%s", line);
    free(line);
}
close(fd);
```

Compile your program together with the library:

```bash
cc -Wall -Wextra -Werror main.c get_next_line.a -I. -o gnl
```

### Try it

```bash
make test               # prints tests/sample.txt line by line
```

### Memory checks

```bash
cc -g -fsanitize=address,undefined -D BUFFER_SIZE=1 \
   get_next_line.c get_next_line_utils.c tests/main.c -I. -o gnl_asan
./gnl_asan tests/sample.txt
```

## Resources

- `man 2 read`, `man 3 malloc`
- [Static variables in C](https://en.wikipedia.org/wiki/Static_variable)
