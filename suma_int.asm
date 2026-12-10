section .text
global Suma_int

Suma_int:
    ; Crear marco de pila
    push ebp
    mov ebp, esp

    ; Reservar espacio para resultado
    sub esp, 4

    ; Inicializar resultado
    mov dword [ebp-4], 0

    ; Obtener primer numero
    mov eax, [ebp+8]

    ; Obtener segundo numero
    mov ebx, [ebp+12]

    ; Realizar suma
    add eax, ebx

    ; Guardar resultado
    mov [ebp-4], eax

    ; Enviar resultado a print_int
    push dword [ebp-4]
    call print_int
    add esp, 4

    ; Devolver resultado
    mov eax, [ebp-4]

    ; Restaurar pila
    mov esp, ebp
    pop ebp
    ret
