global _start
default abs

section .text
_start:
	cmp qword [rsp], 2
	jne .err

	mov r12, [rsp + 16]

	xor rcx, rcx
.strlen:
	cmp byte [r12 + rcx], 0x00
	je .alloc
	inc rcx
	jmp .strlen

.alloc:
	mov r13, rcx

	mov rax, 9
	xor rdi, rdi
	mov rsi, r13
	mov rdx, 7
	mov r10, 0x22
	mov r8, -1
	xor r9, r9
	syscall

	cmp rax, 0
	jl .err
	mov r14, rax

	xor rcx, rcx
.copy:
	cmp rcx, r13
	jge .run
	mov al, [r12 + rcx]
	mov [r14 + rcx], al
	inc rcx
	jmp .copy

.run:
	jmp r14

.err:
	mov rax, 60
	mov rdi, 2
	syscall
