bits 64
section .text
global solve
extern values
solve:
    mov rax, 0                  ; Reorder counter
    mov rcx, 0                  ; Array index

.loop:
    cmp rcx, 4
    jae .done                   ; Stop after four elements

    mov rbx, [values + rcx*8]   ; Load current stock count
    cmp rbx, 5
    jae .next                   ; Skip if stock >= 5

    inc rax                     ; Count reorder

.next:
    inc rcx
    jmp .loop

.done:
    ret
