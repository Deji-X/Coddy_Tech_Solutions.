bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0
    mov rcx, 0

.loop:
    cmp qword [values + rcx * 8], 0
    jle .next

    inc rax

.next:
    inc rcx,
    cmp rcx, 4
    jl .loop
    
    ret
