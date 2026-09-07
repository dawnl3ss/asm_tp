global _start

section .data
buff:	db 0, 0, 0, 0
res: 	db "1337", 10

section .text
_start:
	mov rax, 0
	mov rdi, 0
	mov rsi, buff
	mov rdx, 4
	syscall

	cmp word [buff], "42"
	jne .nequal

	cmp byte [buff+2], 10
	jne .nequal

	mov rax, 1
	mov rdi, 1
	mov rsi, res
	mov rdx, 5
	syscall
	
	mov rax, 60
	mov rdi, 0
	syscall

.nequal:
	mov rax, 60
	mov rdi, 1
	syscall
