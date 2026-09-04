global _start

section .data
msg:	db "1337", 10
mlen:	equ $ - msg 

section .text
_start:
	mov rax, 1
	mov rdi, 1
	mov rsi, msg
	mov rdx, mlen
	syscall

	mov rax, 60
	xor rdi, rdi
	syscall
