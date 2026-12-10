section .text
global str_len

str_len:
    ; Crear marco de pila
    push ebp
    mov ebp, esp

    ; Guardar registros
    push esi
    push ebx

    ; Reservar espacio para len
    sub esp, 4

    ; Inicializar longitud
    mov dword [ebp-12], 0

    ; Obtener direccion de la cadena
    mov esi, [ebp+8]

.start:
    ; Comprobar terminador nulo
    cmp byte [esi], 0
    je .end

    ; Avanzar al siguiente caracter
    inc esi

    ; Incrementar longitud
    inc dword [ebp-12]

    ; Repetir
    jmp .start

.end:
    ; Devolver longitud en EAX
    mov eax, [ebp-12]

    ; Liberar variable local
    add esp, 4

    ; Restaurar registros
    pop ebx
    pop esi

    ; Restaurar marco de pila
    mov esp, ebp
    pop ebp
    ret
