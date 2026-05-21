section .data
    fmt_msg    db "Ingresa un numero entero (>1): ", 0
    fmt_in     db "%d", 0
    msg_primo  db "El numero es primo", 10, 0
    msg_comp   db "El numero es compuesto", 10, 0
    cmd_pause  db "pause", 0          ; Comando para la pausa

section .bss
    n          resd 1
    limite     resd 1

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

    push n
    push fmt_in
    call _scanf
    add esp, 8

    ; --- 2. Casos base ---
    mov eax, [n]
    cmp eax, 2
    jl terminar         ; Menor a 2 no se evalúa
    je es_primo         ; 2 es el único par primo

    ; --- 3. Calcular raíz cuadrada (Límite de búsqueda) ---
    fild dword [n]      ; Cargar entero en la FPU
    fsqrt               ; Raíz cuadrada
    fistp dword [limite]; Guardar parte entera y limpiar FPU

    ; --- 4. Bucle de división ---
    mov ecx, 2          ; Empezamos probando con el divisor 2

bucle_div:
    mov eax, [limite]
    cmp ecx, eax
    jg es_primo         ; Si pasamos la raíz sin divisores, es primo

    xor edx, edx        ; Limpiar EDX para división de 32 bits
    mov eax, [n]
    div ecx             ; EAX / ECX -> Residuo en EDX

    cmp edx, 0
    je es_compuesto     ; Si el residuo es 0, es compuesto

    inc ecx             ; Siguiente divisor
    jmp bucle_div

es_compuesto:
    push msg_comp
    call _printf
    add esp, 4
    jmp terminar

es_primo:
    push msg_primo
    call _printf
    add esp, 4

terminar:
    ; --- 5. PAUSA FINAL ---
    push cmd_pause
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret