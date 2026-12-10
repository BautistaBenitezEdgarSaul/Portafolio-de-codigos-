extern print_int
extern print_str
extern print_ln

section .data
    str1 db ", "            ; Separador de 2 bytes (coma + espacio)

section .text
    global print_array

print_array:
    push ebp
    mov ebp, esp
    push esi
    push ebx

    mov esi, 0              ; Índice i = 0
    mov ebx, [ebp + 8]      ; Dirección base del arreglo

.begin_print:
    cmp esi, [ebp + 12]     ; Comparar i con n (longitud del arreglo)
    jge .end_print          ; Si i >= n, salir del ciclo

    mov eax, 4
    mul esi                 ; eax = i * 4 bytes (nota: mul modifica edx)
    mov ecx, [ebp + 8]      ; Dirección base del arreglo
    add ecx, eax            ; ecx = &arr[i]

    push dword [ecx]        ; Valor de arr[i]
    call print_int
    add esp, 4

    push dword 2            ; Longitud de str1 (2 caracteres)
    push str1               ; Dirección de ", "
    call print_str
    add esp, 8

    inc esi                 ; i++
    jmp .begin_print

.end_print:
    call print_ln           ; Salto de línea final
    pop ebx
    pop esi
    mov esp, ebp
    pop ebp
    ret