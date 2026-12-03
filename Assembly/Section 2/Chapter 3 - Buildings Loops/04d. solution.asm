bits 64
section .text
global solve
extern values
solve:
    mov rax, 0          ; running total
    mov rcx, 1          ; start at 1

.loop:
    cmp rcx, r8         ; have we passed the limit?
    jg .done

    cmp rcx, r9         ; have we reached the stop value?
    je .done            ; stop before adding r9

    add rax, rcx        ; add current integer to total

    cmp rcx, r8         ; have we reached the limit?
    je .done            ; stop after including the limit

    inc rcx             ; move to the next integer
    jmp .loop

.done:
    ret
