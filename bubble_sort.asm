section .data
    array dd 5, 1, 4, 2, 8      ; sample array
    len   equ 5                 ; number of elements

section .text
    global _start

_start:

    mov ecx, len                ; outer loop counter (n)

outer_loop:
    dec ecx                     ; n-1 passes
    jz done                     ; if 0, sorting finished

    mov esi, 0                  ; inner loop index

inner_loop:
    mov eax, [array + esi*4]        ; load array[i]
    mov ebx, [array + esi*4 + 4]    ; load array[i+1]

    cmp eax, ebx
    jle no_swap

    ; swap array[i] and array[i+1]
    mov [array + esi*4], ebx
    mov [array + esi*4 + 4], eax

no_swap:
    inc esi
    cmp esi, ecx                ; loop until i < current pass limit
    jl inner_loop

    jmp outer_loop

done:
    ; exit program
    mov eax, 1      ; sys_exit
    xor ebx, ebx    ; status 0
    int 0x80