global _start

section .data
msg:	db "Hello Universe!", 0x0A

section .text
_start:
	cmp qword [rsp], 2
	jne .argerr

	mov r8, [rsp + 16]
	
	mov rax, 2
	mov rdi, r8
	mov rsi, 0102h
	mov rdx, 0644h
	syscall

	test rax, rax
	js .fileerr

	mov r9, rax

	mov rax, 1
	mov rdi, r9
	mov rsi, msg
	mov rdx, 16
	syscall
	
	mov rax, 3
	mov rdi, r9
	syscall


.end:
	mov rax, 60
	mov rdi, 0
	syscall

.argerr:
	mov rax, 60
	mov rdi, 2
	syscall

.fileerr:
	mov rax, 60
	mov rdi, 1
	syscall
