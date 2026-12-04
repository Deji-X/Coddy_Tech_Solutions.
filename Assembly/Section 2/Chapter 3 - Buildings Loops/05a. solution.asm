bits 64
section .text
global solve
extern values

solve:
    mov rax, 0
    mov rbx, r8
.loop:
    cmp rbx, r10
    jge .done
    add rbx, r9
    inc rax
    jmp .loop
.done:
    ret
    mov rax, 0
    ret
