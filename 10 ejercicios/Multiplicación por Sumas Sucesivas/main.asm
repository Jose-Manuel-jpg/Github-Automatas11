section .data
    fmt_in   db "%d %d", 0
    fmt_msg  db "Ingresa multiplicando y multiplicador: ", 0
    fmt_res  db "El resultado es: %d", 10, 0
    fmt_pau  db 10, "Escribe un numero y pulsa Enter para cerrar: ", 0
    fmt_wait db "%d", 0

section .bss
    num1 resd 1
    num2 resd 1
    temp resd 1 ; Para la pausa

section .text
    global _main
    extern _printf
    extern _scanf

_main:
    push ebp
    mov ebp, esp

    ; Entrada
    push fmt_msg
    call _printf
    add esp, 4

    push num2
    push num1
    push fmt_in
    call _scanf
    add esp, 12

    ; Lógica de multiplicación
    mov eax, 0         
    mov ebx, [num1]    
    mov ecx, [num2]    

    cmp ecx, 0
    je mostrar_resultado

bucle_suma:
    add eax, ebx       
    loop bucle_suma    

mostrar_resultado:
    push eax           
    push fmt_res
    call _printf
    add esp, 8

    ; --- SECCIÓN DE PAUSA ---
    push fmt_pau
    call _printf
    add esp, 4

    push temp
    push fmt_wait
    call _scanf
    add esp, 8
    ; ------------------------

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret