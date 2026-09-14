global _start

section .bss
buff:	resb 512

section .data
nline: 	db 0x0A

section .text
_start:
	cmp qword [rsp], 2
	jb .end

	cmp qword [rsp], 2
	ja .end

	mov r12, [rsp + 16]
	xor rcx, rcx
	
.isnum:
	cmp byte [r12 + rcx], 0x00
	je .next

	cmp byte [r12 + rcx], 0x30
	jb .end

	cmp byte [r12 + rcx], 0x39
	ja .end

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
	mov r8, rax
	xor rcx, rcx
	xor r9, r9
	
.sum:
	cmp r8, rcx
	je .next3

	add r9, rcx

	inc rcx
	jmp .sum


.next3:
	mov rax, r9
	mov rcx, 10
	lea rbx, [rel buff + 511]
	mov rsi, rbx 
	
.convertstr:
	xor rdx, rdx
   	div rcx
    	add dl, '0'
    	dec rsi
   	mov [rsi], dl
   	test rax, rax
   	jnz .convertstr
	
	mov rdx, rbx
	sub rdx, rsi

	mov rax, 1
	mov rdi, 1
	syscall

	mov rax, 1
	mov rdi, 1
	mov rsi, nline
	mov rdx, 1
	syscall
	
	mov rax, 60
	xor rdi, rdi
	syscall
	

.end:
	mov rax, 60
	mov rdi, 1
	syscall
