
bits 64
section .text
global solve
extern values

solve:
    mov rax, 0                  ; Sum of odd values
    mov rcx, 0                  ; Array index

.loop:
    cmp rcx, 4
    jae .done                   ; Stop after four elements

    mov rbx, [values + rcx*8]   ; Load current array value

    test rbx, 1                 ; Check if value is odd
    jz .next                    ; Skip if value is even

    add rax, rbx                ; Add odd value to sum

.next:
    inc rcx                     ; Move to next array element
    jmp .loop

.done:
    ret                         ; Return sum in RAX

