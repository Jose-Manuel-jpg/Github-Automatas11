section .data
    fmt_msg    db "Ingresa un numero decimal: ", 0
    fmt_in     db "%u", 0
    fmt_res    db "Binario: ", 0
    fmt_bit    db "%d", 0
    fmt_nl     db 10, 0
    cmd_pause  db "pause", 0          ; Comando para evitar el cierre

section .bss
    numero     resd 1
    contador   resd 1

section .text
    global _main
    extern _printf
    extern _scanf
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; --- 1. Entrada de datos ---
    push fmt_msg
    call _printf
    add esp, 4

    push numero
    push fmt_in
    call _scanf
    add esp, 8

    ; --- 2. Algoritmo de Divisiones Sucesivas ---
    mov eax, [numero]
    mov ecx, 0          ; Contador de bits generados
    mov ebx, 2          ; Divisor constante

    ; Caso especial: si el número es 0
    cmp eax, 0
    jne dividir
    push 0
    inc ecx
    jmp imprimir_resultado

dividir:
    cmp eax, 0
    je imprimir_resultado
    
    xor edx, edx        ; Limpiar EDX para la división
    div ebx             ; Cociente en EAX, Residuo en EDX
    
    push edx            ; Guardar el bit (residuo) en la pila
    inc ecx             ; Incrementar contador de bits
    jmp dividir

imprimir_resultado:
    mov [contador], ecx 
    
    push fmt_res
    call _printf
    add esp, 4

bucle_impresion:
    mov ecx, [contador]
    cmp ecx, 0
    je fin_prog

    pop eax             ; Sacar el bit (están en orden inverso)
    
    ; Imprimir el bit
    push ecx            ; Guardar contador
    push eax
    push fmt_bit
    call _printf
    add esp, 8
    pop ecx             ; Recuperar contador
    
    dec ecx
    mov [contador], ecx
    jmp bucle_impresion

fin_prog:
    push fmt_nl
    call _printf
    add esp, 4

    ; --- 3. PAUSA FINAL ---
    push cmd_pause
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret