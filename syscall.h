#ifndef SYSCALL_H
#define SYSCALL_H

long syscall0(long n);
long syscall1(long a1, long n);
long syscall2(long a1, long a2, long n);
long syscall3(long a1, long a2, long a3, long n);
long syscall4(long a1, long a2, long a3, long a4, long n);
long syscall5(long a1, long a2, long a3, long a4, long a5, long n);
long syscall6(long a1, long a2, long a3, long a4, long a5, long a6, long n);

#endif
