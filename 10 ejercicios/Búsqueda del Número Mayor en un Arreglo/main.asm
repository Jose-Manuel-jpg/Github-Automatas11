section .data
    ; El arreglo predefinido y su longitud
    arreglo    dd 157, 842, 39, 921, 564, 218, 703, 447, 12, 889, 335, 672, 51, 994, 206, 758, 413, 62, 530, 915
    longitud   equ ($ - arreglo) / 4  
    
    msg_lista  db "Analizando la siguiente secuencia:", 10, 0
    fmt_item   db "%d ", 0             ; Formato para cada número de la lista
    fmt_res    db 10, 10, "El numero mayor encontrado es: %d", 10, 0
    cmd_pause  db "pause", 0

section .text
    global _main
    extern _printf
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; --- 1. Mostrar la secuencia primero ---
    push msg_lista
    call _printf
    add esp, 4

    mov esi, arreglo        ; Apuntar al inicio
    mov ecx, longitud       ; Cargar cantidad de elementos

bucle_mostrar:
    push ecx                ; Guardar contador (printf lo altera)
    push dword [esi]        ; Valor actual del arreglo
    push fmt_item
    call _printf
    add esp, 8
    
    pop ecx                 ; Recuperar contador
    add esi, 4              ; Siguiente número
    loop bucle_mostrar

    ; --- 2. Lógica para encontrar el Mayor ---
    mov esi, arreglo        
    mov eax, [esi]          ; EAX = El primer número (asumimos que es el mayor)
    mov ecx, longitud       
    dec ecx                 ; Restamos 1 porque ya tomamos el primero

bucle_busqueda:
    add esi, 4              
    mov ebx, [esi]          

    cmp ebx, eax            
    jle siguiente_iteracion 
    
    mov eax, ebx            ; Si ebx > eax, tenemos nuevo campeón

siguiente_iteracion:
    loop bucle_busqueda     

imprimir_resultado:
    ; --- 3. Salida del resultado final ---
    push eax                
    push fmt_res
    call _printf
    add esp, 8

    ; --- 4. Pausa ---
    push cmd_pause
    call _system
    add esp, 4

fin:
    mov esp, ebp
    pop ebp
    xor eax, eax            
    ret