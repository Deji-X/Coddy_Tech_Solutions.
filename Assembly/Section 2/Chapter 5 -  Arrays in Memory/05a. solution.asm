bits 64
section .text
global solve
extern values
solve:
    mov rax, 0                  ; Running sum
    mov rcx, 0                  ; Array index

.loop:
    cmp rcx, 4
    jae .done                   ; Stop after four elements

    mov rbx, [values + rcx*8]   ; Load current element
    cmp rbx, 0
    jle .next                   ; Skip if value <= 0

    add rax, rbx                ; Add positive value

.next:
    inc rcx
    jmp .loop

.done:
    ret
