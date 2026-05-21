section .data
    fmt_in  db "%d", 0
    fmt_msg db "Ingresa la altura (1-9): ", 0
    fmt_s   db " ", 0
    fmt_a   db "*", 0
    fmt_nl  db 10, 0
    msg_fin db 10, "Presiona Enter para salir...", 0

section .bss
    n resd 1
    dummy resd 1 ; Variable para la pausa

section .text
    global _main
    extern _printf
    extern _scanf
    extern _getchar ; Usaremos getchar para pausar

_main:
    push ebp
    mov ebp, esp

    push fmt_msg
    call _printf
    add esp, 4

    push n
    push fmt_in
    call _scanf
    add esp, 8

    mov esi, 1      

bucle_principal:
    mov eax, [n]
    cmp esi, eax
    jg pausa_final

    mov edi, [n]
    sub edi, esi    

bucle_espacios:
    cmp edi, 0
    jle preparar_asteriscos
    push edi
    push esi
    push fmt_s
    call _printf
    add esp, 4
    pop esi
    pop edi
    dec edi
    jmp bucle_espacios

preparar_asteriscos:
    mov ebx, esi
    shl ebx, 1      
    dec ebx         

bucle_asteriscos:
    cmp ebx, 0
    jle siguiente_fila
    push ebx        
    push esi
    push fmt_a
    call _printf
    add esp, 4
    pop esi
    pop ebx
    dec ebx
    jmp bucle_asteriscos

siguiente_fila:
    push esi
    push fmt_nl
    call _printf
    add esp, 4
    pop esi
    inc esi
    jmp bucle_principal

pausa_final:
    ; Imprimir mensaje de salida
    push msg_fin
    call _printf
    add esp, 4
    
    ; Doble getchar (uno para limpiar el buffer del enter anterior y otro para esperar)
    call _getchar
    call _getchar

fin:
    mov esp, ebp
    pop ebp
    xor eax, eax
    ret