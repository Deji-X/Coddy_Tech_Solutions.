bits 64
section .text
global solve
extern values
solve:
    mov rax, [values]           ; Initialise maximum with first element
    mov rcx, 1                  ; Start at index 1

.loop:
    cmp qword [values + rcx*8], rax
    jle .next                   ; Skip if current value <= maximum

    mov rax, [values + rcx*8]   ; Update maximum

.next:
    inc rcx                     ; Move to next index
    cmp rcx, 4                  ; Have we checked all four?
    jl .loop

    ret
