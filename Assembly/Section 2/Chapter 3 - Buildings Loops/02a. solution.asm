bits 64
section .text
global solve
extern values
solve:
    mov rax, 0       ; Number of additions
    mov rbx, 0       ; Starting value

.loop:
    cmp rbx, r8      ; Have we reached the target?
    jge .done        ; Stop if RBX >= R8

    add rbx, 5       ; Add 5
    inc rax          ; Count the addition
    jmp .loop        ; Check again

.done:
    ret
