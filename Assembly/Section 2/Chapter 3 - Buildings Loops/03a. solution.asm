Sum every integer from r8 through r9, including both endpoints.
Inputs satisfy 0 <= first <= last <= 50.

bits 64
section .text
global solve
extern values
solve:
    mov rax, 0       ; Initialise running total
    mov rcx, r8      ; Start at the first endpoint

.loop:
    cmp rcx, r9      ; Compare current number with last endpoint
    jg .done         ; Stop if RCX > R9

    add rax, rcx     ; Add current number to total
    inc rcx          ; Advance to next integer
    jmp .loop        ; Repeat

.done:
    ret
