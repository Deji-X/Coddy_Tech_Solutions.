bits 64
section .text
global solve
extern values
solve:
    mov rax, 0       ; Addition counter
    mov rbx, r8      ; Starting value

.loop:
    cmp rbx, r9      ; Have we reached the target?
    jge .done        ; Stop if RBX >= R9

    add rbx, r10     ; Add the positive step
    inc rax          ; Count the addition
    jmp .loop        ; Repeat

.done:
    ret
