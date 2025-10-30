section .data
    result_msg db 'The sum of numbers from 25 down to 15 is: ', 0
    newline db 10, 0
    buffer resb 16  ; Buffer to store the number as string

section .text
    global _start

_start:
    mov rax, 0      ; Initialize sum to 0
    mov rbx, 25     ; Starting number
    mov rcx, 15     ; Ending number

sum_loop:
    add rax, rbx    ; Add current number to sum
    dec rbx         ; Decrement the number
    cmp rbx, rcx    ; Compare with end number
    jge sum_loop    ; If greater than or equal, continue loop

    ; Convert the number to string
    mov rdi, buffer
    call int_to_string

    ; Print the result message
    mov rax, 1      ; sys_write
    mov rdi, 1      ; stdout
    mov rsi, result_msg
    mov rdx, 42     ; Length of the message
    syscall

    ; Print the number
    mov rax, 1      ; sys_write
    mov rdi, 1      ; stdout
    mov rsi, buffer
    mov rdx, 16     ; Maximum length of a 64-bit number
    syscall

    ; Print newline
    mov rax, 1      ; sys_write
    mov rdi, 1      ; stdout
    mov rsi, newline
    mov rdx, 1      ; Length of newline
    syscall

    ; Exit
    mov rax, 60     ; sys_exit
    xor rdi, rdi    ; status 0
    syscall

; Function to convert integer to string (same as in sum_15_to_25.asm)
int_to_string:
    mov r8, 10         ; base 10
    mov r9, rdi        ; save the buffer pointer
    add rdi, 15        ; point to the end of buffer
    mov byte [rdi], 0  ; null terminator
    dec rdi
    mov byte [rdi], 10 ; newline
    dec rdi

.convert_loop:
    xor rdx, rdx
    div r8             ; divide by 10
    add dl, '0'        ; convert to ASCII
    mov [rdi], dl      ; store digit
    dec rdi            ; move pointer left
    test rax, rax      ; check if quotient is 0
    jnz .convert_loop

    ; Adjust the pointer to the start of the number
    inc rdi
    mov rsi, rdi       ; return the start of the string in RSI
    sub r9, rdi        ; calculate length
    mov rdx, r9
    neg rdx
    add rdx, 15        ; total length = 15 - (start - buffer)
    ret
