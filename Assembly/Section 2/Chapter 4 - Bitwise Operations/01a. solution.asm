bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, r8
    and rax, 0xF
    ;and rax, 15 ;another approach
    ret
