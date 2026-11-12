global _start
default abs

section .data
msg:	db "Listening on port 4242", 0x0A
len:	equ $ - msg
pong:	db "PONG", 0x0A
bye:	db "Goodbye!", 0x0A
unk:	db "Unknown command", 0x0A
unklen:	equ $ - unk
one:	dd 1
addr:	dw 2
	dw 0x9210
	dd 0
	dq 0

section .bss
line:	resb 1024
out:	resb 1024

section .text
_start:
	mov rax, 41
	mov rdi, 2
	mov rsi, 1
	xor rdx, rdx
	syscall

	cmp rax, 0
	jl .err
	mov r12, rax

	mov rax, 54
	mov rdi, r12
	mov rsi, 1
	mov rdx, 2
	mov r10, one
	mov r8, 4
	syscall

	mov rax, 49
	mov rdi, r12
	mov rsi, addr
	mov rdx, 16
	syscall

	cmp rax, 0
	jl .close_sock

	mov rax, 50
	mov rdi, r12
	mov rsi, 16
	syscall

	cmp rax, 0
	jl .close_sock

	mov rax, 1
	mov rdi, 1
	mov rsi, msg
	mov rdx, len
	syscall

.accept:
	mov rax, 43
	mov rdi, r12
	xor rsi, rsi
	xor rdx, rdx
	syscall

	cmp rax, 0
	jl .accept
	mov r13, rax

.newline:
	xor r14, r14

.readc:
	mov rax, 0
	mov rdi, r13
	lea rsi, [line + r14]
	mov rdx, 1
	syscall

	cmp rax, -4
	je .readc
	cmp rax, 0
	jle .close_client

	cmp byte [line + r14], 0x0A
	je .parse
	cmp r14, 1023
	jge .readc
	inc r14
	jmp .readc

.parse:
	test r14, r14
	jz .unknown
	cmp byte [line + r14 - 1], 0x0D
	jne .ping
	dec r14

.ping:
	cmp r14, 4
	jne .reverse
	cmp dword [line], 'PING'
	jne .exit

	mov rsi, pong
	mov rdx, 5
	call send
	cmp rax, 0
	jl .close_client
	jmp .newline

.exit:
	cmp dword [line], 'EXIT'
	jne .unknown

	mov rsi, bye
	mov rdx, 9
	call send
	jmp .close_client

.reverse:
	cmp r14, 8
	jl .unknown
	cmp dword [line], 'REVE'
	jne .unknown
	cmp dword [line + 4], 'RSE '
	jne .unknown

	mov rcx, r14
	xor rbx, rbx
.rev_loop:
	dec rcx
	cmp rcx, 8
	jl .rev_end
	mov al, [line + rcx]
	mov [out + rbx], al
	inc rbx
	jmp .rev_loop
.rev_end:
	mov byte [out + rbx], 0x0A
	inc rbx

	mov rsi, out
	mov rdx, rbx
	call send
	cmp rax, 0
	jl .close_client
	jmp .newline

.unknown:
	mov rsi, unk
	mov rdx, unklen
	call send
	cmp rax, 0
	jl .close_client
	jmp .newline

.close_client:
	mov rax, 3
	mov rdi, r13
	syscall
	jmp .accept

.close_sock:
	mov rax, 3
	mov rdi, r12
	syscall

.err:
	mov rax, 60
	mov rdi, 1
	syscall

send:
	mov rax, 44
	mov rdi, r13
	mov r10, 0x4000
	xor r8, r8
	xor r9, r9
	syscall

	cmp rax, -4
	je send
	ret
