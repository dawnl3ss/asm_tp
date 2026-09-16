global _start

section .bss
buff: 	resb 512

section .text
_start:

	cmp qword [rsp], 4
	jne .err

	mov r12, [rsp + 16]
	mov r13, [rsp + 24]
	mov r14, [rsp + 32]

	xor rcx, rcx


.isnum1:
	cmp byte [r12 + rcx], 0x00
	je .next1

	cmp byte [r12 + rcx], 0x30
	jb .err

	cmp byte [r12 + rcx], 0x39
	ja .err
	
	inc rcx
	jmp .isnum1
.next1:
	xor rbx, rbx
	xor r8, r8
.toint1:
	cmp rbx, rcx
	je .isnum2

	imul r8, 10
	movzx rdx, byte [r12 + rbx]
	sub rdx, 0x30
	add r8, rdx
	
	inc rbx
	jmp .toint1


.isnum2:
	cmp byte [r13 + rcx], 0x00
	je .next2
	
	cmp byte [r13 + rcx], 0x30
	jb .err
	
	cmp byte [r13 + rcx], 0x39
	ja .err

	inc rcx
	jmp .isnum2

.next2:
	xor rbx, rbx
	xor r9, r9
	xor rdx, rdx
.toint2:
	cmp rbx, rcx
	je .isnum3

	imul r9, 10
	movzx rdx, byte [r13 + rbx]
	sub rdx, 0x30
	add r9, rdx
	
	inc rbx
	jmp .toint2
	



.isnum3:
	cmp byte [r13 + rcx], 0x00
	je .next3

	cmp byte [r13 + rcx], 0x30
	jb .err
	
	cmp byte [r13 + rcx], 0x39
	ja .err

	inc rcx
	jmp .isnum3
.next3:
	xor rcx, rcx
	xor rdx, rdx
	xor r10, r10
.toint3:
	cmp rbx, rcx
	je .isnum2

	imul r10, 10
	movzx rdx, byte [r14 + rbx]
	sub rdx, 0x30
	add r10, rdx
	
	inc rbx
	jmp .toint3


	
.end:
	mov rax, 60
	mov rdi, 0
	syscall

.err:
	mov rax, 60
	mov rdi, 1
	syscall
