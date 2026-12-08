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
    jae .done

    mov rbx, [values + rcx * 8]
    cmp rbx, rax
    jge .next

    mov rax, rbx

.next:
    inc rcx
    jmp .loop

.done:
    cmp rax, 0
    jge .zero

    neg rax
    ret

.zero:
    mov rax, 0
    ret
