global _start

section .data
nline:	db 10
	
section .text
_start:
	cmp qword [rsp], 2
	jb .end

	mov r12, [rsp + 16]

.loop:
	cmp byte [r12], 0x00
	je .end
	
	mov rax, 1
	mov rdi, 1
	mov rsi, r12
	mov rdx, 1
	syscall

	inc r12
	jmp .loop

.end:

	mov rax, 1
	mov rdi, 1
	mov rsi, nline
	mov rdx, 1
	syscall

	mov rax, 60
	mov rdi, 0
	syscall

