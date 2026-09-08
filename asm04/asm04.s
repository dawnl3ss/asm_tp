global _start

section .data
buff:	db 0, 0, 0, 0

section .text
_start:
	; sys_read to get the input
	mov rax, 0
	mov rdi, 0
	mov rsi, buff
	mov rdx, 4
	syscall

	; loop to check if the input is a number ot not
	mov rcx, 0
.loop:
	cmp byte [buff + rcx], 10
	je .end
	
	cmp byte [buff + rcx], "0"
	jb .nan

	cmp byte [buff + rcx], "9"
	ja .nan

	inc rcx	
	jmp .loop
	
.end:
	; we decrement rax because if not, its gonna be 'len' + \n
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
