section .data
    fmt_msg  db "Ingresa un numero (un solo digito): ", 0
    fmt_in   db " %c", 0             ; Leemos como caracter para cumplir 'un solo digito'
    msg_par  db 10, "Es par", 10, 0
    msg_imp  db 10, "Es impar", 10, 0
    msg_pau  db 10, "Presiona Enter para salir...", 0

section .bss
    char_in resb 1                 ; Reserva 1 byte para el caracter

section .text
    global _main
    extern _printf
    extern _scanf
    extern _getchar

_main:
    push ebp
    mov ebp, esp

    ; --- 1. Entrada de datos ---
    push fmt_msg
    call _printf
    add esp, 4

    push char_in
    push fmt_in
    call _scanf
    add esp, 8

    ; --- 2. Lógica de Paridad (Nivel de Bits) ---
    ; Convertir el caracter ASCII a valor numérico (ej: '5' es 53 en ASCII)
    movzx eax, byte [char_in]
    sub eax, '0'        ; Restamos 48 (valor ASCII de '0') para obtener el número real

    ; Aplicar máscara lógica AND con 1
    ; Si el bit 0 es 1 -> Impar. Si es 0 -> Par.
    test eax, 1         
    jnz es_impar        ; Salta si el resultado no es cero (ZF=0)

    ; Caso Par
    push msg_par
    call _printf
    add esp, 4
    jmp pausa_final

es_impar:
    ; Caso Impar
    push msg_imp
    call _printf
    add esp, 4

pausa_final:
    ; --- 3. Pausa para el .exe ---
    push msg_pau
    call _printf
    add esp, 4
    
    call _getchar       ; Limpia buffer
    call _getchar       ; Espera tecla

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret