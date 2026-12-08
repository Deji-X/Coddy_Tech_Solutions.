bits 64
section .text
global solve
extern values
solve:
    mov rax, 0
    mov rcx, 0
.loop:
    cmp rcx, 4
    jae .done
    cmp qword [values + rcx * 8], 0
    jle .next
    inc rax
.next:
    inc rcx
    jmp .loop
.done:
    ret
