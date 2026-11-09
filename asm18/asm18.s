global _start
default abs

section .rodata
requete: db "Hello"
longueur equ $ - requete
delai: dq 1, 0
adresse: dw 2
dw 0x3905
dd 0x0100007F
dq 0

section .bss
reponse: resb 65536

section .text
_start:
mov rax, 41
mov rdi, 2
mov rsi, 2
xor edx, edx
syscall

test rax, rax
js erreur
mov r12, rax

mov rax, 54
mov rdi, r12
mov rsi, 1
mov rdx, 20
lea r10, [delai]
mov r8, 16
syscall

test rax, rax
js erreur_fermer

envoyer:
mov rax, 44
mov rdi, r12
lea rsi, [requete]
mov rdx, longueur
xor r10d, r10d
lea r8, [adresse]
mov r9, 16
syscall

cmp rax, -4
je envoyer
test rax, rax
js erreur_fermer

recevoir:
mov rax, 45
mov rdi, r12
lea rsi, [reponse]
mov rdx, 65536
xor r10d, r10d
xor r8d, r8d
xor r9d, r9d
syscall

cmp rax, -4
je recevoir
test rax, rax
js erreur_fermer
mov r13, rax
xor r14, r14

afficher:
cmp r14, r13
jae succes
mov rax, 1
mov rdi, 1
lea rsi, [reponse + r14]
mov rdx, r13
sub rdx, r14
syscall

cmp rax, -4
je afficher
test rax, rax
jle erreur_fermer
add r14, rax
jmp afficher

succes:
mov rax, 3
mov rdi, r12
syscall
mov rax, 60
xor edi, edi
syscall

erreur_fermer:
mov rax, 3
mov rdi, r12
syscall

erreur:
mov rax, 60
mov rdi, 1
syscall
