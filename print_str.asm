section .text
global print_str

print_str:
    ; Crear marco de pila
    push ebp
    mov ebp, esp

    ; Reservar espacio para len
    sub esp, 4

    ; Obtener longitud de la cadena
    push dword [ebp+8]
    call str_len
    add esp, 4

    ; Guardar longitud
    mov [ebp-4], eax

    ; Imprimir cadena
    mov eax, 4
    mov ebx, 1
    mov ecx, [ebp+8]
    mov edx, [ebp-4]
    int 0x80

    ; Restaurar pila
    mov esp, ebp
    pop ebp
    ret
