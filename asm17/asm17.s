global _start

section .data
new:	db "H4CK"

section .bss
buff:	resb 65536

section .text
_start:
	cmp qword [rsp], 2
	jne .err

	mov r12, [rsp + 16]

	mov rax, 2
	mov rdi, r12
	mov rsi, 2
	xor rdx, rdx
	syscall

	cmp rax, 0
	jl .fail
	mov r13, rax

	mov rax, 0
	mov rdi, r13
	mov rsi, buff
	mov rdx, 65536
	syscall

	cmp rax, 4
	jl .close_fail
	mov r14, rax

	sub r14, 3
	xor rcx, rcx
.search:
	cmp rcx, r14
	jge .close_fail
	cmp dword [buff + rcx], 0x37333331
	je .found
	inc rcx
	jmp .search

.found:
	mov rax, 18
	mov rdi, r13
	mov rsi, new
	mov rdx, 4
	mov r10, rcx
	syscall

	cmp rax, 4
	jne .close_fail

	mov rax, 3
	mov rdi, r13
	syscall

.end:
	mov rax, 60
	mov rdi, 0
	syscall

.close_fail:
	mov rax, 3
	mov rdi, r13
	syscall

.fail:
	mov rax, 60
	mov rdi, 1
	syscall

.err:
	mov rax, 60
	mov rdi, 2
	syscall
