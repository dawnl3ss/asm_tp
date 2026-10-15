global _start


section .bss
buff: 	resb 512

section .text
_start:
	cmp qword [rsp], 2
	jne .err

	mov r12, [rsp + 16]

	mov rax, 2
	mov rdi, r12
	xor rsi, rsi
	xor rdx, rdx
	syscall

	cmp rax, 0
	jl .err
	mov r13, rax

	mov rax, 0
	mov rdi, r13
	mov rsi, buff
	mov rdx, 64
	syscall

	push rax
	mov rax, 3
	mov rdi, r13
	syscall
	pop rax

	cmp rax, 20
	jl .no

	cmp dword [rel buff], 0x464c457f
	jne .no

	cmp byte [rel buff + 4], 2
	jne .no

	cmp word [rel buff + 18], 0x3e
	jne .no

.yes:
	mov rax, 60
	mov rdi, 0
	syscall

.no:
	mov rax, 60
	mov rdi, 1
	syscall
.err:

	mov rax, 60
	mov rdi, 2
	syscall
