section .data
    fmt_msg    db "Cuantos terminos de Fibonacci desea generar?: ", 0
    fmt_in     db "%d", 0
    fmt_fib    db "%u", 0
    fmt_comma  db ", ", 0
    fmt_nl     db 10, 0
    cmd_pause  db "pause", 0          ; Comando para evitar el cierre

section .bss
    n         resd 1
    term_a    resd 1
    term_b    resd 1
    siguiente resd 1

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

    mov ecx, [n]
    cmp ecx, 0
    jle finalizar_pausa

    ; --- 2. Inicialización ---
    mov dword [term_a], 0
    mov dword [term_b], 1

    ; Imprimir el primer término (0)
    push dword [term_a]
    push fmt_fib
    call _printf
    add esp, 8

    mov ecx, [n]
    dec ecx
    jz fin_nl

bucle_fibo:
    push ecx                ; Guardar contador de iteraciones

    ; Cálculo del siguiente término: sig = a + b
    mov eax, [term_a]
    add eax, [term_b]
    mov [siguiente], eax

    ; Actualización de variables (Desplazamiento)
    mov edx, [term_b]
    mov [term_a], edx       ; El viejo B ahora es A
    mov eax, [siguiente]
    mov [term_b], eax       ; El nuevo resultado ahora es B

    ; Imprimir coma y el siguiente número
    push fmt_comma
    call _printf
    add esp, 4

    push dword [term_a]     
    push fmt_fib
    call _printf
    add esp, 8

    pop ecx                 ; Recuperar contador
    loop bucle_fibo

fin_nl:
    push fmt_nl
    call _printf
    add esp, 4

finalizar_pausa:
    ; --- 3. PAUSA FINAL ---
    push cmd_pause
    call _system
    add esp, 4

fin:
    mov esp, ebp
    pop ebp
    xor eax, eax
    ret