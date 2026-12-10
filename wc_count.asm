extern print_str
extern print_int
extern print_ln

section .data
    msg_err_args db "Error fatal: faltan argumentos", 10, 0
    msg_err_open db "Error: no se pudo abrir el archivo", 10, 0
    msg_err_read db "Error: fallo durante la lectura del archivo", 10, 0

    msg_words    db "Palabras: ", 0
    msg_chars    db "Caracteres: ", 0
    msg_lines    db "Lineas: ", 0

section .text
    global _start

_start:
    push ebp
    mov ebp, esp
    sub esp, 20                 ; [ebp-4]:  words (4 bytes)
                                ; [ebp-8]:  chars (4 bytes)
                                ; [ebp-12]: lines (4 bytes)
                                ; [ebp-16]: fd    (4 bytes)
                                ; [ebp-17]: c     (1 byte)

    cmp dword [ebp + 4], 2
    jl .error_args

    mov dword [ebp - 4], 0      ; words = 0
    mov dword [ebp - 8], 0      ; chars = 0
    mov dword [ebp - 12], 0     ; lines = 0

    mov eax, 5                  
    mov ebx, [ebp + 12]         
    mov ecx, 0                  
    int 0x80

    test eax, eax
    js .error_apertura          
    mov [ebp - 16], eax         

.ciclo:
    mov eax, 3                  
    mov ebx, [ebp - 16]         
    lea ecx, [ebp - 17]         
    mov edx, 1                  
    int 0x80

    test eax, eax
    js .error_lectura          
    jz .fin                     

    movzx ebx, byte [ebp - 17]  

    cmp ebx, 10
    jne .case_2
    inc dword [ebp - 4]         ; words++
    inc dword [ebp - 8]         ; chars++
    inc dword [ebp - 12]        ; lines++
    jmp .ciclo

.case_2:
    cmp ebx, 32
    jne .case_3
    inc dword [ebp - 4]         ; words++
    inc dword [ebp - 8]         ; chars++
    jmp .ciclo

.case_3:
    cmp ebx, 9
    jne .default
    inc dword [ebp - 4]         
    inc dword [ebp - 8]         
    jmp .ciclo

.default:
    inc dword [ebp - 8]         ; chars++
    jmp .ciclo

.fin:
    mov eax, 6                  ; sys_close
    mov ebx, [ebp - 16]         ; fd
    int 0x80

.print:
    push msg_words
    call print_str
    add esp, 4
    push dword [ebp - 4]
    call print_int
    add esp, 4
    call print_ln

    push msg_chars
    call print_str
    add esp, 4
    push dword [ebp - 8]
    call print_int
    add esp, 4
    call print_ln

    push msg_lines
    call print_str
    add esp, 4
    push dword [ebp - 12]
    call print_int
    add esp, 4
    call print_ln
    jmp .salir

.error_args:
    push msg_err_args
    call print_str
    add esp, 4
    jmp .salir_error

.error_apertura:
    push msg_err_open
    call print_str
    add esp, 4
    jmp .salir_error

.error_lectura:
    mov eax, 6
    mov ebx, [ebp - 16]
    int 0x80

    push msg_err_read
    call print_str
    add esp, 4

.salir_error:
    mov esp, ebp
    pop ebp
    mov eax, 1                  
    mov ebx, -1                 
    int 0x80

.salir:
    mov esp, ebp
    pop ebp
    mov eax, 1                  
    xor ebx, ebx                
    int 0x80