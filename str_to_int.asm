section .text
global int_to_string

int_to_string:
    push ebp
    mov ebp, esp

    push ebx
    push esi
    push edi

    ; Obtener parametros
    mov eax, [ebp+8]      ; Numero
    mov edi, [ebp+12]     ; Arreglo de caracteres

    xor esi, esi          ; pos = 0

    ; Comprobar signo
    cmp eax, 0
    jge L1

    mov byte [edi+esi], '-'
    inc esi
    neg eax

L1:
    ; Comprobar si es cero
    cmp eax, 0
    jne L2

    mov byte [edi+esi], '0'
    inc esi
    jmp L3

L2:
    ; Obtener digito
    xor edx, edx
    mov ecx, 10
    div ecx

    ; Convertir a ASCII
    add dl, '0'
    mov [edi+esi], dl
    inc esi

    ; Continuar mientras queden digitos
    cmp eax, 0
    jne L2

L3:
    ; Terminador nulo
    mov byte [edi+esi], 0

    ; Invertir solamente los digitos
    xor ebx, ebx

    ; Si hay signo negativo, comenzar desde posicion 1
    cmp byte [edi], '-'
    jne L4
    inc ebx

L4:
    mov ecx, esi
    dec ecx

L5:
    cmp ebx, ecx
    jge L6

    mov al, [edi+ebx]
    mov dl, [edi+ecx]

    mov [edi+ebx], dl
    mov [edi+ecx], al

    inc ebx
    dec ecx
    jmp L5

L6:
    ; Devolver direccion del arreglo en EAX
    mov eax, edi

    ; Restaurar registros
    pop edi
    pop esi
    pop ebx

    mov esp, ebp
    pop ebp
    ret
