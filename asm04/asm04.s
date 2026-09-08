global _start

section .data
buff:	db 0, 0, 0, 0

section .text
_start:
	mov rax, 0
	mov rdi, 0
	mov rsi, buff
	mov rdx, 4
	syscall

	mov rcx, 0
	cmp byte [buff], "-"
	je .inc
.inc:
	inc rcx
.loop:
	cmp byte [buff + rcx], 10
	je .end

	cmp byte [buff + rcx], "-"
	je .loop
	
	cmp byte [buff + rcx], "0"
	jb .nan

	cmp byte [buff + rcx], "9"
	ja .nan

	inc rcx	
	jmp .loop
	
.end:
	dec rax
	dec rax
	movzx rbx, byte [buff + rax]
	sub rbx, '0'
	
	
	test rbx, 1
	jz .even

	mov rax, 60
	mov rdi, 1
	syscall
	
.even:	
	mov rax, 60
	mov rdi, 0
	syscall

.nan:
	mov rax, 60
	mov rdi, 2
	syscall
