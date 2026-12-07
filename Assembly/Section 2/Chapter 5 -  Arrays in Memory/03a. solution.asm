bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0
    mov rcx, 0

.loop:
    add raxx, [values + rcx * 8]
    inc rcx,
    cmp rcx, 4
    jl .loop
    ret
