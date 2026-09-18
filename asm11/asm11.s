global _start

section .bss
text:	resb 512
numstr:	resb 20

section .text
_start:
	mov rax, 0
	mov rdi, 0
	mov rsi, text
	mov rdx, 512
	syscall

	xor rcx, rcx
	xor r8, r8

.count:
	cmp byte [text + rcx], 0x0A
	je .next
	
	cmp byte [text + rcx], 'a'
	je .add

	cmp byte [text + rcx], 'e'
	je .add

	cmp byte [text + rcx], 'i'
	je .add

	cmp byte [text + rcx], 'o'
	je .add
	
	cmp byte [text +  rcx], 'u'
	je .add

	inc rcx
	jmp .count

.add:
	add r8, 1
	inc rcx
	jmp .count


.next:
	lea rsi, [numstr + 19]
	mov byte [rsi], 0x0A
	mov rax, r8

.itoa:
	xor rdx, rdx
	mov rbx, 10
	div rbx
	add dl, '0'
	dec rsi
	mov [rsi], dl
	test rax, rax
	jnz .itoa

.write:
	lea rdx, [numstr + 20]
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
