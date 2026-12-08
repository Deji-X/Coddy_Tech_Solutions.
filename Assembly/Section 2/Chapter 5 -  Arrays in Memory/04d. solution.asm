bits 64
section .text
global solve
extern values
solve:
    ; Write your instructions here.
    mov rax, [values]
    mov rcx, 1

.loop:
    cmp rcx, 4
    jae .finish
    mov rbx, [values + rcx * 8]
    cmp rbx, rax
    jge .next
    mov rax, rbx

.next:
    inc rcx
    jmp .loop

.finish:
    cmp rax, 0
    jl .below
    mov rax, 0
    jmp .done

.below:
    mov rbx, 0
    sub rbx, rax
    mov rax, rbx

.done:
    ret




