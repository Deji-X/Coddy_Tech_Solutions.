bits 64
section .text
global solve

solve:
    push rdi        ; Save first number
    push rsi        ; Save second number

    pop rdi         ; Move second number into RDI
    pop rsi         ; Move first number into RSI

    mov rax, rdi    ; Copy RDI into RAX
    sub rax, rsi    ; Calculate RDI - RSI

    ret
