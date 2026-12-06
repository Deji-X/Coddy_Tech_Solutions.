bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0
    mov rax, r8
    or rax,  4    ; Bit 2 is 2^2 = 4. In the binary numbering system.
    xor rax, 1    ; Bit 0 is 2^0 = 1. In the binary numbering system.
    and rax, 0xF
    ret
