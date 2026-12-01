bits 64
section .text
global solve
extern values
solve:
    mov rax, 0       ; Initialise sum
    mov rcx, 1       ; Start counting from 1

.loop:
    cmp rcx, r8      ; Have we passed the limit?
    jg .done         ; If RCX > R8, stop

    add rax, rcx     ; Add current integer to sum
    inc rcx          ; Move to the next integer
    jmp .loop        ; Repeat

.done:
    ret
