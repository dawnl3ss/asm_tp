global _start

section .bss
buff:	resb 512

section .data
nl:	db 0x0A

section .text
_start:
	cmp qword [rsp], 2
	jne .err

	xor rcx, rcx
	mov r12, [rsp + 16]
	
	cmp byte [r12], '-'
	jne .isnum
	or r15, 1
	mov rcx, 1


.isnum:
	cmp byte [r12 + rcx], 0x00
	je .check

	cmp byte [r12 + rcx], 0x30
	jb .nan

	cmp byte [r12 + rcx], 0x39
	ja .nan

	inc rcx
	jmp .isnum
.check:
	test r15, 1
	jz .toint
	cmp rcx, 1
	je .nan
.toint:
	xor rbx, rbx
	xor r8, r8
	test r15, 1
	jz .convert
	mov rbx, 1
.convert:
	cmp rbx, rcx
	je .sign

	imul r8, 10
	movzx rdx, byte [r12 + rbx]
	sub rdx, 0x30
	add r8, rdx
	
	inc rbx
	jmp .convert
.sign:
	test r15, 1
	jz .next
	neg r8


.next:
	mov rax, r8
	mov rbx, 26
	cqo
	idiv rbx
	mov r8, rdx
	test r8, r8
	jns .read
	add r8, 26
.read:
	mov rax, 0
	mov rdi, 0
	mov rsi, buff
	mov rdx, 512
	syscall

	mov r9, rax
	xor r10, r10

	test r9, r9
	jz .exit
	cmp r9, 1
	jne .encrypt
	cmp byte [rel buff], 0x0A
	je .exit

.encrypt:

	cmp r10, r9
	jge .end

	movzx rax, byte [buff + r10]
	cmp rax, 0x0a
	je .skip

	cmp rax, 'A'
	jb .print
	cmp rax, 'Z'
	ja .check_lower
	sub rax, 'A'
	add rax, r8
	mov rbx, 26
	cqo
	idiv rbx
	test rdx, rdx
	jns .wrap_upper
	add rdx, 26
.wrap_upper:
	add rdx, 'A'
	mov [buff + r10], dl
	jmp .print

.check_lower:
	cmp rax, 'a'
	jb .print
	cmp rax, 'z'
	ja .print
	sub rax, 'a'
	add rax, r8
	mov rbx, 26
	cqo
	idiv rbx
	test rdx, rdx
	jns .wrap_lower
	add rdx, 26
.wrap_lower:
	add rdx, 'a'
	mov [buff + r10], dl

.print:
	mov rax, 1
	mov rdi, 1
	lea rsi, [buff + r10]
	mov rdx, 1
	syscall

	inc r10
	jmp .encrypt

.skip:
	inc r10
	jmp .encrypt

.end:
	mov rax, 1
	mov rdi, 1
	mov rsi, nl
	mov rdx, 1
	syscall
.exit:
	mov rax, 60
	mov rdi, 0
	syscall


.nan:
	mov rax, 60
	mov rdi, 1
	syscall

.err:
	mov rax, 60
	mov rdi, 2
	syscall
