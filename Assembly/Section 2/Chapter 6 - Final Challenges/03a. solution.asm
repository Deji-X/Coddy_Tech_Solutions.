bits 64
section .text
global solve
extern values

solve:
    mov rax, [values]        ; Assume first value is largest
    mov rbx, [values]        ; Assume first value is smallest
    mov rcx, 1               ; Start from second element

.loop:
    cmp rcx, 4
    jge .done                ; Stop after four elements

    mov rdx, [values + rcx*8] ; Load current reading

    cmp rdx, rax
    jle .check_min           ; If current <= largest, check minimum
    mov rax, rdx             ; Otherwise, update largest

.check_min:
    cmp rdx, rbx
    jge .next                ; If current >= smallest, continue
    mov rbx, rdx             ; Otherwise, update smallest

.next:
    inc rcx
    jmp .loop

.done:
    sub rax, rbx             ; Largest - smallest
    ret
