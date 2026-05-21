section .data
    cadena      db "", 0
    msg_orig    db "Original: ", 0
    msg_conv    db 10, "Convertida: ", 0
    fmt_s       db "%s", 0
    cmd_pause   db "pause", 0    ; Comando de Windows

section .text
    global _main
    extern _printf
    extern _system      ; Usaremos system("pause")

_main:
    push ebp
    mov ebp, esp

    ; --- 1. Mostrar original ---
    push msg_orig
    call _printf
    add esp, 4

    push cadena
    push fmt_s
    call _printf
    add esp, 8

    ; --- 2. Conversión ---
    mov esi, cadena
bucle_conversion:
    mov al, [esi]
    cmp al, 0
    je mostrar_resultado
    cmp al, 'A'
    jl siguiente_byte
    cmp al, 'Z'
    jg siguiente_byte
    add al, 32
    mov [esi], al
siguiente_byte:
    inc esi
    jmp bucle_conversion

mostrar_resultado:
    ; --- 3. Mostrar convertida ---
    push msg_conv
    call _printf
    add esp, 4

    push cadena
    push fmt_s
    call _printf
    add esp, 8

    ; --- 4. PAUSA SEGURA (Windows System Pause) ---
    ; Esto evita el error de 'stdin' y garantiza que no se cierre
    push cmd_pause
    call _system
    add esp, 4

fin:
    mov esp, ebp
    pop ebp
    xor eax, eax
    ret