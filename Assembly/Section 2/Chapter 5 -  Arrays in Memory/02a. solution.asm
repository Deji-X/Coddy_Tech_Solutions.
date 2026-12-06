bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0
    mov rax, r11
    mov rax, [values + rcx * 8]
    ret
