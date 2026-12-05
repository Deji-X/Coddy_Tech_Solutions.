bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0

    mov rax, r8
    and rax, 1

    mov rbx, r9
    and rbx, 1
    
    add rax, rbx
    ret
