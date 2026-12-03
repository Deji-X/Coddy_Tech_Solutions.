; Their solution.

bits 64
section .text
global solve
extern values
solve:
    mov rax, 0
    mov rcx, 1
.loop:
    cmp rcx, r8
    jg .done
    cmp rcx, r9
    je .done
    add rax, rcx
    inc rcx
    jmp .loop
.done:
    ret
