;THEIR OWN SOLUTION TO THE QUIZ/QUESTION

bits 64
section .text
global solve
extern values
solve:
    mov rax, 0
    mov rcx, 0
.loop:
    cmp rcx, 4
    jae .done
    add rax, [values + rcx * 8]
    inc rcx
    jmp .loop
.done:
    ret
