bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, 0       ; Initialise total
    mov rcx, r8      ; Copy repetition count

.loop:
    cmp rcx, 0   ; Check if all repetitions are complete
    je .done     ; Exit if counter is zero

    add rax, r9  ; Add the value to the total
    dec rcx      ; Decrease remaining count
    jmp .loop    ; Repeat

.done:
    ret
