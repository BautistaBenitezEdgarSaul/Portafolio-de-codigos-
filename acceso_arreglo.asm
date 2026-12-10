section .data
    num     dd 0
    i       db 0
    signo   db 1
    msg     db "Ingresa un numero: "
    len     equ $ - msg

section .bss
    str     resb 12

section .text
    global _start

_start:

    ; Mostrar mensaje
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, len
    int 0x80

    ; Leer cadena desde teclado
    mov eax, 3
    mov ebx, 0
    mov ecx, str
    mov edx, 12
    int 0x80

    ; Comprobar si el numero es negativo
    cmp byte [str], '-'
    jne sin_signo

    mov byte [signo], -1
    inc byte [i]

sin_signo:

    ; Inicializar numero
    mov dword [num], 0

    ; Cargar direccion de la cadena
    mov ebx, str

    ; Convertir caracteres a entero
convertir:

    movzx esi, byte [i]

    ; Comprobar fin de cadena
    cmp byte [ebx + esi], 10
    je fin_conversion

    cmp byte [ebx + esi], 0
    je fin_conversion

    ; Obtener digito
    mov al, [ebx + esi]
    sub al, '0'

    ; Multiplicar numero anterior por 10
    mov eax, [num]
    imul eax, 10

    ; Sumar nuevo digito
    movzx edx, al
    add eax, edx

    ; Guardar resultado
    mov [num], eax

    ; Avanzar posicion
    inc byte [i]

    jmp convertir

fin_conversion:

    ; Aplicar signo
    cmp byte [signo], 1
    je salir

    neg dword [num]

salir:

    ; Terminar programa
    mov eax, 1
    mov ebx, 0
    int 0x80
