global _start

section .data
res: 	db "1337", 10

section .text
_start:
	mov rax, [rsp+16]

	cmp byte [rax], "4"
	jne .nequal

	cmp byte [rax+1], "2"
	jne .nequal

	cmp byte [rax+2], 0x00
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
