bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0        ; Running total
    mov rcx, 1        ; Starts from here

.loop:
    cmp rcx, r8       ; Compare rcx with r8
    jg .done          ; Jump to done if greater
    cmp rcx, r9       ; Compare rcx with r9
    je .advance       ; Jump if equal
    add rax, rcx      ; Add rax and rcx and store in rax

.advance:
    inc rcx           ; Increment rcx
    jmp .loop         ; Jump back to loop, to restart

.done:
    ret
