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

	xor rcx, rcx
.isnum:
	cmp byte [buff + rcx], 0x0A
	je .next

	cmp byte [buff + rcx], 0x30
	jb .end

	cmp byte [buff + rcx], 0x39
	ja .end

	inc rcx
	jmp .isnum

.next:
	xor rax, rax
	xor rbx, rbx

.convert:
	cmp rbx, rcx
	je .next2
	
	imul rax, rax, 10
	movzx rdx, byte [buff + rbx]
	sub rdx, 0x30
	add rax, rdx

	inc rbx
	jmp .convert

.next2:
	cmp rax, 2
	jl .end

	mov r8, rax
	mov rcx, 2

.isprime:
	mov rax, rcx
	imul rax, rcx
	cmp rax, r8
	jg .prime

	mov rax, r8
	xor rdx, rdx
	div rcx

	cmp rdx, 0
	je .end

	inc rcx
	jmp .isprime

.prime:
	mov rax, 60
	xor rdi, rdi
	syscall


.end:
	mov rax, 60
	mov rdi, 1
	syscall	
