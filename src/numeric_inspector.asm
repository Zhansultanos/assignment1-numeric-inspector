default rel

section .data
; defining integers
byte_value db 0x2A
word_value dw 0x1234
dword_value dd 0x12345678
qword_value dq 0x1122334455667788
; arithmetic operands
first_number dq 125
second_number dq 8
signed_number dq -37
; Define a constant without allocating memory
MULTIPLIER equ 3 

section .bss
; Reserve memory for copies and results
byte_copy resq 1
word_copy resq 1
dword_copy resq 1
qword_copy resq 1
first_copy resq 1 
second_copy resq 1
addition_result  resq 1
subtraction_result  resq 1
multiplication_result resq 1
quotient resq 1
remainder resq 1
signed_result resq 1
section .text
 ; Section containing executable instructions
global main 
main:
    mov rbp, rsp
  ; Loading stuff into 64-bit register using movzx
    movzx rax, byte [byte_value]
    mov [byte_copy], rax

    movzx rax, word [word_value]
    mov [word_copy], rax

    mov eax, [dword_value]
    mov [dword_copy], rax

    mov rax, [qword_value]
    mov [qword_copy], rax

    mov rax, [first_number]
    mov [first_copy], rax

    mov rcx, [second_number]
    mov [second_copy], rcx
    ; Addition
    mov rax, [first_number]
    mov rcx, [second_number]
    add rax, rcx
    mov [addition_result], rax
    ; Subtraction
    mov rax, [first_number]
    mov rcx, [second_number]
    sub rax, rcx
    mov [subtraction_result], rax
    ; Multiplication
    mov rax, [first_number]
    mov rcx, [second_number]
    imul rax, rcx
    mov [multiplication_result], rax
    ; Unsigned division
    mov rax, [first_number]
    mov rcx, [second_number]
    xor rdx, rdx
    div rcx
    mov [quotient], rax
    mov [remainder], rdx
    ; Signed addition
    mov rax, [signed_number]
    mov rcx, [second_number]
    add rax, rcx
    mov [signed_result], rax
    


    xor eax, eax
    ret



