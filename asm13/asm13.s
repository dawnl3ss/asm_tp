global _start

section .bss
buff:	resb 512


section .text
_start:
	mov rax, 0
	mov rdi, 0
	mov rsi, buff
	mov rdx, 512
	syscall

	xor rbx, rbx
	xor rcx, rcx

.len:
	cmp byte [buff + rcx], 0x0A
	je .loop

	inc rcx
	jmp .len

.loop:
	cmp rbx, rcx
	je .ispal

	
	mov al, byte [buff + rbx]
	mov rdi, rcx
	sub rdi, rbx
	dec rdi
	cmp al, byte [buff + rdi]
	jne .notpal

	inc rbx
	jmp .loop


.ispal:
	mov rax, 60
	mov rdi, 0
	syscall
.notpal:
	mov rax, 60
	mov rdi, 1
	syscall
