section .text
global int_to_string

int_to_string:
    ; Crear marco de pila
    push ebp
    mov ebp, esp

    ; Guardar registros
    push esi
    push ebx

    ; Reservar espacio para pos
    sub esp, 4

    ; Obtener direccion del arreglo
    mov esi, [ebp+8]

    ; Inicializar posicion
    mov dword [ebp-12], 0

    ; Comprobar si el numero es negativo
    cmp eax, 0
    jge L1

    ; Guardar signo negativo
    mov byte [esi], '-'
    inc dword [ebp-12]

    ; Convertir a positivo
    neg eax

L1:
    ; Comprobar si el numero es cero
    cmp eax, 0
    jne L2

    mov ebx, [ebp-12]
    mov byte [esi+ebx], '0'
    inc dword [ebp-12]

    jmp L3

L2:
    ; Comprobar si quedan digitos
    cmp eax, 0
    je L3

    ; Dividir entre 10
    xor edx, edx
    mov ecx, 10
    div ecx

    ; Convertir residuo a ASCII
    add dl, '0'

    ; Guardar caracter
    mov ebx, [ebp-12]
    mov [esi+ebx], dl

    ; Incrementar posicion
    inc dword [ebp-12]

    jmp L2

L3:
    ; Agregar terminador nulo
    mov ebx, [ebp-12]
    mov byte [esi+ebx], 0

    ; Invertir la cadena
    push esi
    call str_rev
    add esp, 4

    ; Restaurar registros
    add esp, 4
    pop ebx
    pop esi

    ; Restaurar marco de pila
    mov esp, ebp
    pop ebp
    ret
