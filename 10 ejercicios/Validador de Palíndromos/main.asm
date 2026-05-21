section .data
    msg_input  db "Ingresa una palabra: ", 0
    msg_es     db "Es palindromo", 10, 0
    msg_no     db "No es palindromo", 10, 0
    fmt_scan   db "%s", 0
    cmd_pause  db "pause", 0          ; Comando para evitar el cierre

section .bss
    buffer resb 100    ; Espacio para la cadena

section .text
    global _main
    extern _printf
    extern _scanf
    extern _strlen
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; --- 1. Entrada: Leer la cadena ---
    push msg_input
    call _printf
    add esp, 4

    push buffer
    push fmt_scan
    call _scanf
    add esp, 8

    ; --- 2. Obtener longitud con strlen ---
    push buffer
    call _strlen
    add esp, 4
    ; EAX contiene la longitud de la cadena

    ; --- 3. Configurar punteros ---
    mov esi, buffer         ; ESI apunta al inicio (carácter 0)
    mov edi, buffer
    add edi, eax
    dec edi                 ; EDI apunta al final (carácter n-1)

    ; Caso base: cadena vacía o de 1 letra
    cmp eax, 1
    jle es_pal_final

bucle_punteros:
    cmp esi, edi            ; ¿Se cruzaron o igualaron los punteros?
    jae es_pal_final        ; Si llegamos al centro sin fallos, es palíndromo

    mov al, [esi]           ; Carácter izquierdo
    mov bl, [edi]           ; Carácter derecho

    cmp al, bl              ; Comparar carácteres
    jne no_es_pal_final     ; Si no coinciden, abortar

    inc esi                 ; Mover puntero izquierdo hacia adelante
    dec edi                 ; Mover puntero derecho hacia atrás
    jmp bucle_punteros

no_es_pal_final:
    push msg_no
    call _printf
    add esp, 4
    jmp pausa_final

es_pal_final:
    push msg_es
    call _printf
    add esp, 4

pausa_final:
    ; --- 4. PAUSA SEGURA ---
    push cmd_pause
    call _system
    add esp, 4

fin_todo:
    mov esp, ebp
    pop ebp
    xor eax, eax
    ret