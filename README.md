# syscall

Minimal header-only lib for making x86-64 Linux syscalls from C without stdlib.

Because there are many syscalls, and you likely don't need all of them, this lib intentionally does not provide dedicated functions for them. It only provides `long syscall0(long n)`, `long syscall1(long a1, long n)`, ... `long syscall6(long a1, long a2, long a3, long a4, long a5, long a6, long n)` functions and then you are free to write your own dedicated wrappers - i.e:

```c
#include "syscall.h"

static inline long write(int fd, const void *buf, long count) {
    return syscall3(fd, (long)buf, count, 1);
}

static inline void exit(int status) { syscall1(status, 60); }

void _start() {
    write(1, "Hello, World!\n", 14);
    exit(0);
}
```

Since this lib uses a separate `.s` file and not inline assembly, the compiler will likely produce a `call` instruction instead of inlining. I think the performance impact of this should be negligible compared to the cost of making the actual syscall, but feel free to correct me. I just hate the inline assembly syntax - it is not intuitive at all, even if you know assembly.

To use the lib, copy paste `syscall.s` and `syscall.c` into your project somewhere and include them in your build command. You might have to add `-Wa,--noexecstack` to your build command if you use GCC or Clang - i.e:

``` shell
gcc -nostdlib -static -Wa,--noexecstack -O2 -o foo syscall.s syscall.h foo.c
```

