bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0
    mov rax, [values + r11 * 8]
    imul rax, 2
    ; another way would be ---> add rax, rax
    ret
