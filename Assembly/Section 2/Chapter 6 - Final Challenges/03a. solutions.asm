bits 64
section .text
global solve
extern values
solve:
    mov rax, [values]
    mov rdx, rax
    mov rcx, 1
.loop:
    cmp rcx, 4
    jae .finish
    mov rbx, [values + rcx * 8]
    cmp rbx, rax
    jle .minimum
    mov rax, rbx
.minimum:
    cmp rbx, rdx
    jge .next
    mov rdx, rbx
.next:
    inc rcx
    jmp .loop
.finish:
    sub rax, rdx
    ret
