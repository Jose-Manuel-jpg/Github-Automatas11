section .data
    msg_input  db "Ingresa una frase: ", 0
    fmt_res    db 10, "Vocales: %d", 10, "Consonantes: %d", 10, "Digitos: %d", 10, 0
    msg_exit   db 10, "Presiona Enter para salir...", 0
    fmt_pau    db " ", 0

section .bss
    buffer      resb 100    ; Espacio para la frase
    cont_voc    resd 1      ; Contador de vocales
    cont_cons   resd 1      ; Contador de consonantes
    cont_dig    resd 1      ; Contador de dígitos

section .text
    global _main
    extern _printf, _gets, _getchar

_main:
    push ebp
    mov ebp, esp

    ; Inicializar contadores a 0
    mov dword [cont_voc], 0
    mov dword [cont_cons], 0
    mov dword [cont_dig], 0

    ; --- 1. Entrada de datos ---
    push msg_input
    call _printf
    add esp, 4

    push buffer
    call _gets      ; Lee la cadena incluyendo espacios
    add esp, 4

    mov esi, buffer ; ESI apunta al inicio de la cadena

analizar_caracter:
    movzx eax, byte [esi]   ; Cargar caracter actual
    cmp al, 0               ; ¿Es el fin de la cadena?
    je mostrar_resultados

    ; --- 2. Clasificación ---
    
    ; ¿Es dígito? ('0'=48, '9'=57)
    cmp al, '0'
    jl siguiente_char
    cmp al, '9'
    jle es_digito

    ; Convertir a minúscula si es letra (A-Z -> a-z)
    ; Para simplificar la comparación de vocales
    or al, 0x20             

    ; ¿Es vocal?
    cmp al, 'a'
    je es_vocal
    cmp al, 'e'
    je es_vocal
    cmp al, 'i'
    je es_vocal
    cmp al, 'o'
    je es_vocal
    cmp al, 'u'
    je es_vocal

    ; ¿Es consonante? (si es letra y no fue vocal)
    cmp al, 'a'
    jl siguiente_char
    cmp al, 'z'
    jg siguiente_char
    ; Si llegó aquí, es letra y no vocal
    inc dword [cont_cons]
    jmp siguiente_char

es_digito:
    inc dword [cont_dig]
    jmp siguiente_char

es_vocal:
    inc dword [cont_voc]

siguiente_char:
    inc esi
    jmp analizar_caracter

mostrar_resultados:
    ; --- 3. Salida de datos ---
    push dword [cont_dig]
    push dword [cont_cons]
    push dword [cont_voc]
    push fmt_res
    call _printf
    add esp, 16

    ; --- PAUSA FINAL ---
    push msg_exit
    call _printf
    add esp, 4
    call _getchar

fin:
    mov esp, ebp
    pop ebp
    xor eax, eax
    ret