global _start

section .data
msg:	db "Listening on port 1337", 0x0A
len:	equ $ - msg
file:	db "messages", 0x00
addr:	dw 2
	dw 0x3905
	dd 0
	dq 0

section .bss
buff:	resb 65536

section .text
_start:
	mov rax, 41
	mov rdi, 2
	mov rsi, 2
	xor rdx, rdx
	syscall

	cmp rax, 0
	jl .err
	mov r12, rax

	mov rax, 49
	mov rdi, r12
	mov rsi, addr
	mov rdx, 16
	syscall

	cmp rax, 0
	jl .close_sock

	mov rax, 2
	mov rdi, file
	mov rsi, 0x441
	mov rdx, 0644o
	syscall

	cmp rax, 0
	jl .close_sock
	mov r13, rax

	mov rax, 1
	mov rdi, 1
	mov rsi, msg
	mov rdx, len
	syscall

.recv:
	mov rax, 45
	mov rdi, r12
	mov rsi, buff
	mov rdx, 65536
	xor r10, r10
	xor r8, r8
	xor r9, r9
	syscall

	cmp rax, -4
	je .recv
	cmp rax, 0
	jl .close_all
	je .recv
	mov r14, rax
	xor r15, r15

.write:
	cmp r15, r14
	jge .recv

	mov rax, 1
	mov rdi, r13
	lea rsi, [buff + r15]
	mov rdx, r14
	sub rdx, r15
	syscall

	cmp rax, -4
	je .write
	cmp rax, 0
	jle .close_all
	add r15, rax
	jmp .write

.close_all:
	mov rax, 3
	mov rdi, r13
	syscall

.close_sock:
	mov rax, 3
	mov rdi, r12
	syscall

.err:
	mov rax, 60
	mov rdi, 1
	syscall
