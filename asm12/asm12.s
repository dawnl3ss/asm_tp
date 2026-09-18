global _start

section .bss
text:	resb 512

section .data
nline:	db 0x0A


section .text
_start:
	mov rax, 0
	mov rdi, 0
	mov rsi, text
	mov rdx, 512
	syscall

	xor rcx, rcx
	xor rbx, rbx
	xor r8, r8

.store:
	cmp byte [text + rcx], 0x0A
	je .next

	movzx r8, byte [text + rcx]
	push r8

	inc rcx
	jmp .store
.next:
	mov r10, rcx


.write:
	cmp rbx, r10
	je .end

	pop r9
	push r9

	mov rax, 1
	mov rdi, 1
	mov rsi, rsp
	mov rdx, 1
	syscall

	pop r9

	inc rbx
	jmp .write

.end:
	mov rax, 1
	mov rdi, 1
	mov rsi, nline
	mov rdx, 1
	syscall

	mov rax, 60
	mov rdi, 0
	syscall

.err:
	mov rax, 60
	mov rdi, 1
	syscall
