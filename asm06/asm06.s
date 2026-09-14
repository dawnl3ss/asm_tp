global _start

section .bss
buff:	resb 512

section .text
_start:

	cmp qword [rsp], 3
	jb .err

	cmp qword [rsp], 3
	ja .err
	
	mov r12, [rsp + 16]
	mov r13, [rsp + 24]

	xor r14, r14
	xor r15, r15

	xor r8, r8
	xor rcx, rcx

	cmp byte [r12], '-'
	jne .loop1
	mov r8, 1
	inc rcx

.loop1:
	cmp byte [r12 + rcx], 0x00
	je .next1

	cmp byte [r12 + rcx], '0'
	jb .err

	cmp byte [r12 + rcx], '9'
	ja .err

	movzx rbx, byte [r12 + rcx]
	sub rbx, '0'

	imul r14, 10
	add r14, rbx

	inc rcx
	jmp .loop1

.next1:
	test r8, r8
	jz .next2
	neg r14

.next2:
	xor r8, r8
	xor rcx, rcx

	cmp byte [r13], '-'
	jne .loop2
	mov r8, 1
	inc rcx

.loop2:
	cmp byte [r13 + rcx], 0x00
	je .next3

	cmp byte [r13 + rcx], '0'
	jb .err

	cmp byte [r13 + rcx], '9'
	ja .err

	movzx rbx, byte [r13 + rcx]
	sub rbx, '0'

	imul r15, 10
	add r15, rbx

	inc rcx
	jmp .loop2

.next3:
	test r8, r8
	jz .add
	neg r15

.add:
	add r14, r15

	lea rsi, [rel buff + 511]
	mov byte [rsi], 10
	dec rsi

	xor r8, r8
	test r14, r14
	jns .positive

	neg r14
	mov r8, 1

.positive:
	mov rax, r14
	mov rbx, 10

.convert:
	xor rdx, rdx
	div rbx

	add dl, '0'
	mov [rsi], dl
	dec rsi

	test rax, rax
	jnz .convert

	test r8, r8
	jz .write

	mov byte [rsi], '-'
	dec rsi

.write:
	inc rsi

	lea rdx, [rel buff + 512]
	sub rdx, rsi

	mov rax, 1
	mov rdi, 1
	syscall

.end:
	mov rax, 60
	mov rdi, 0
	syscall

.err:
	mov rax, 60
	mov rdi, 1
	syscall

