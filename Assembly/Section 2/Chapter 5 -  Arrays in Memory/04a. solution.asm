bits 64
section .text
global solve
extern values
solve:
    mov rax, [values]
    mov rcx, 1
.loop:
    cmp rcx, 4
    jae .done
    mov rbx, [values + rcx * 8]
    cmp rbx, rax
    jle .next
    mov rax, rbx
.next:
    inc rcx
    jmp .loop
.done:
    ret
