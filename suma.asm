Suma:
    ; Crear marco de pila
    push ebp
    mov ebp, esp

    ; Reservar 4 bytes para variable local
    sub esp, 4

    ; Obtener primer parametro
    mov eax, [ebp+8]

    ; Obtener segundo parametro
    mov ebx, [ebp+12]

    ; Realizar suma
    add eax, ebx

    ; Guardar resultado en variable local
    mov [ebp-4], eax

    ; Restaurar pila
    mov esp, ebp
    pop ebp

    ; Regresar al llamador
    ret
