global _start

section .bss
buff:	resb 4

section .data
res: 	db 0x31, 0x33, 0x33, 0x37, 0x0A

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
