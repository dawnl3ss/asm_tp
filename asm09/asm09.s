global _start

section .bss
buff: 	resb 1
divi: 	resb 1

section .data
nline:	db 0x0A

section .text
_start:
	cmp qword [rsp], 3
	je .bin

	cmp qword [rsp], 2
	jne .err

	mov byte [divi], 16
	mov r12, [rsp + 16]
	xor rcx, rcx
	jmp .isnum

.bin:
	mov r8, [rsp + 16]
	cmp word [r8], '-b'
	jne .err

	mov byte [divi], 2
	mov r12, [rsp + 24]
	xor rcx, rcx
	
.isnum:
	cmp byte [r12 + rcx], 0x00
	je .next

	cmp byte [r12 + rcx], 0x30
	jb .err

	cmp byte [r12 + rcx], 0x39
	ja .err

	inc rcx
	jmp .isnum

.next:
	xor rax, rax
	xor rbx, rbx
	
.convert:
	cmp rbx, rcx
	je .next2

	imul rax, 10
	movzx rdx, byte [r12 + rbx]
	sub rdx, 0x30
	add rax, rdx

	inc rbx
	jmp .convert

.next2:

	xor rdx, rdx
	xor rcx, rcx
	movzx rbx, byte [divi]

.tohex:
	cmp rax, rbx
	jb .next3

	xor rdx, rdx
	div rbx
	push rdx
	
	inc rcx
	jmp .tohex

.next3:
	push rax
	inc rcx
	mov r9, rcx
	xor rbx, rbx

.tostr:
	cmp rbx, r9
	je .end

	pop r8
	
	cmp r8, 10
	jae .sup

	add r8b, 0x30
	mov [buff], r8b

	mov rax, 1
	mov rdi, 1
	mov rsi, buff
	mov rdx, 1
	syscall	

	inc rbx
	jmp .tostr

.sup:
	add r8b, 'A' - 10
	mov [buff], r8b
	
	mov rax, 1
	mov rdi, 1
	mov rsi, buff
	mov rdx, 1
	syscall

	inc rbx
	jmp .tostr
	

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
