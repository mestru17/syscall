    # Copyright (c) 2026 Mathias Estrup
    #
    # Permission is hereby granted, free of charge, to any person obtaining a copy
    # of this software and associated documentation files (the "Software"), to deal
    # in the Software without restriction, including without limitation the rights
    # to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    # copies of the Software, and to permit persons to whom the Software is
    # furnished to do so, subject to the following conditions:
    #
    # The above copyright notice and this permission notice shall be included in all
    # copies or substantial portions of the Software.
    #
    # THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    # IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    # FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    # AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    # LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    # OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    # SOFTWARE.

	.intel_syntax noprefix
	.text

	# In the C ABI args are passed in rdi, rsi, rdx, rcx, r8, r9, [rsp + 8],
	# [rsp + 16], etc. In the Linux syscall ABI, the syscall number is passed in
	# rax and args are passed in rdi, rsi, rdx, r10, r8, r9. Notice that the arg
	# registers match the C ABI except for the 4th arg goes in r10 instead of
	# rcx. Therefore, if we match the arg order in C, then we only have to
	# `mov r10, rcx`. The only thing is that we can't put the syscall number in
	# the first argument, because then that is put in rdi and the first arg to
	# the syscall then ends up in rsi etc, and then we would have to mov all
	# those. So instead, we take the syscall number as the last arg, and then we
	# only ever have to mov that to rax and `mov r10, rcx`.

	# long syscall0(long n)
	.global syscall0
syscall0:
	mov    rax,rdi              # move syscall number to rax
	syscall
	ret

	# long syscall1(long a1, long n)
	.global syscall1
syscall1:
	mov    rax,rsi              # move syscall number to rax (a1 already in rdi)
	syscall
	ret

	# long syscall2(long a1, long a2, long n)
	.global syscall2
syscall2:
	mov    rax,rdx              # move syscall number to rax (a1..a2 already in rdi, rsi)
	syscall
	ret

	# long syscall3(long a1, long a2, long a3, long n)
	.global syscall3
syscall3:
	mov    rax,rcx              # move syscall number to rax (a1..a3 already in rdi, rsi, rdx)
	syscall
	ret

	# long syscall4(long a1, long a2, long a3, long a4, long n)
	.global syscall4
syscall4:
	mov    r10,rcx              # move a4 from rcx to r10 (a1..a3 already in rdi, rsi, rdx)
	mov    rax,r8               # move syscall number to rax
	syscall
	ret

	# long syscall5(long a1, long a2, long a3, long a4, long a5, long n)
	.global syscall5
syscall5:
	mov    r10,rcx
	mov    rax,r9               # move syscall number to rax (a5 already in r8)
	syscall
	ret

	# long syscall6(long a1, long a2, long a3, long a4, long a5, long a6, long n)
	.global syscall6
syscall6:
	mov    r10,rcx
	mov    rax,[rsp + 8]        # move syscall number to rax (a5..a6 already in r8, r9)
	syscall
	ret
