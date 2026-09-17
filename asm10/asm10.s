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
	xor r15, r15


.isnum1pr:
	cmp byte [r12], '-'
	jne .isnum1
	or r15, 1
	mov rcx, 1
.isnum1:
	cmp byte [r12 + rcx], 0x00
	je .check1

	cmp byte [r12 + rcx], 0x30
	jb .err

	cmp byte [r12 + rcx], 0x39
	ja .err

	inc rcx
	jmp .isnum1
.check1:
	test r15, 1
	jz .next1
	cmp rcx, 1
	je .err
.next1:
	xor rbx, rbx
	xor r8, r8
	test r15, 1
	jz .toint1
	mov rbx, 1
.toint1:
	cmp rbx, rcx
	je .sign1

	imul r8, 10
	movzx rdx, byte [r12 + rbx]
	sub rdx, 0x30
	add r8, rdx

	inc rbx
	jmp .toint1
.sign1:
	test r15, 1
	jz .isnum2pr
	neg r8
	jmp .isnum2pr




.isnum2pr:
	xor rcx, rcx
	xor r15, r15
	cmp byte [r13], '-'
	jne .isnum2
	or r15, 1
	mov rcx, 1
.isnum2:
	cmp byte [r13 + rcx], 0x00
	je .check2

	cmp byte [r13 + rcx], 0x30
	jb .err

	cmp byte [r13 + rcx], 0x39
	ja .err

	inc rcx
	jmp .isnum2
.check2:
	test r15, 1
	jz .next2
	cmp rcx, 1
	je .err
.next2:
	xor rbx, rbx
	xor r9, r9
	xor rdx, rdx
	test r15, 1
	jz .toint2
	mov rbx, 1
.toint2:
	cmp rbx, rcx
	je .sign2

	imul r9, 10
	movzx rdx, byte [r13 + rbx]
	sub rdx, 0x30
	add r9, rdx

	inc rbx
	jmp .toint2
.sign2:
	test r15, 1
	jz .isnum3pr
	neg r9
	jmp .isnum3pr




.isnum3pr:
	xor r15, r15
	xor rcx, rcx
	cmp byte [r14], '-'
	jne .isnum3
	or r15, 1
	mov rcx, 1
.isnum3:
	cmp byte [r14 + rcx], 0x00
	je .check3

	cmp byte [r14 + rcx], 0x30
	jb .err

	cmp byte [r14 + rcx], 0x39
	ja .err

	inc rcx
	jmp .isnum3
.check3:
	test r15, 1
	jz .next3
	cmp rcx, 1
	je .err
.next3:
	xor rbx, rbx
	xor rdx, rdx
	xor r10, r10
	test r15, 1
	jz .toint3
	mov rbx, 1
.toint3:
	cmp rbx, rcx
	je .sign3

	imul r10, 10
	movzx rdx, byte [r14 + rbx]
	sub rdx, 0x30
	add r10, rdx

	inc rbx
	jmp .toint3
.sign3:
	test r15, 1
	jz .maximum
	neg r10



.maximum:
	xor r15, r15

	cmp r8, r9
	jge .s1

	cmp r9, r10
	jge .s3

	mov r15, r10
	jmp .wr
.s1:
	cmp r8, r10
	jge .s2

	mov r15, r10
	jmp .wr
.s2:
	mov r15, r8
	jmp .wr
.s3:
	mov r15, r9
	jmp .wr

.wr:
	xor r11, r11
	mov rax, r15
	test rax, rax
	jns .convert
	neg rax
	mov r11, 1

.convert:
	lea rdi, [buff + 20]
	mov byte [rdi], 0x0a
	mov rcx, 1

.conv_loop:
	dec rdi
	xor rdx, rdx
	mov rbx, 10
	div rbx
	add dl, 0x30
	mov [rdi], dl
	inc rcx
	test rax, rax
	jnz .conv_loop

	test r11, r11
	jz .write
	dec rdi
	mov byte [rdi], '-'
	inc rcx

.write:
	mov rax, 1
	mov rsi, rdi
	mov rdx, rcx
	mov rdi, 1
	syscall
	jmp .end

.end:
	mov rax, 60
	mov rdi, 0
	syscall

.err:
	mov rax, 60
	mov rdi, 1
	syscall
