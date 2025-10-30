section .text
    global factorial

; Function to calculate factorial
; Input: RDI = n
; Output: RAX = n!
factorial:
    mov rax, 1          ; Initialize result to 1
    mov rcx, rdi        ; Counter = n
    cmp rcx, 0          ; Handle 0! = 1 case
    je .done

.multiply_loop:
    imul rax, rcx       ; result *= counter
    dec rcx             ; counter--
    jnz .multiply_loop  ; if counter != 0, continue

.done:
    ret                 ; Return result in RAX
