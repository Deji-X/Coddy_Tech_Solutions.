bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0
    mov rax, [values + 24]
    mov rbx, [values + 0]
    sub rax, rbx
    ret
