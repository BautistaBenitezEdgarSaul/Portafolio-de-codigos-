extern print_str

section .data
    msg_error_1 db "Error fatal: faltan argumentos", 10, 0
    msg_error_2 db "Error: no se pudo abrir ", 0
    msg_error_3 db "Error: fallo al leer el archivo", 10, 0
    nl          db 10, 0

section .text
    global _start

_start:
    push ebp
    mov ebp, esp
    sub esp, 6          

    mov byte [ebp - 5], 0    
    cmp dword [ebp + 4], 2      
    jl .error_1

    mov eax, 5                  
    mov ebx, [ebp + 12]        
    mov ecx, 0                 
    int 0x80

    mov [ebp - 4], eax          
    test eax, eax
    js .error_apertura         

ciclo_lectura:
    mov eax, 3                  
    mov ebx, [ebp - 4]          
    lea ecx, [ebp - 6]         
    mov edx, 1                  
    int 0x80

    test eax, eax
    js .error_lectura          
    jz .fin_ciclo_lectura      

    lea ebx, [ebp - 6]          
    push ebx
    call print_str
    add esp, 4
    jmp ciclo_lectura

.error_lectura:
    push msg_error_3           
    call print_str
    add esp, 4

.fin_ciclo_lectura:
    mov eax, 6                  
    mov ebx, [ebp - 4]          
    int 0x80
    jmp .salir

.error_apertura:
    push msg_error_2
    call print_str
    add esp, 4

    push dword [ebp + 12]       
    call print_str
    add esp, 4

    push nl                     
    call print_str
    add esp, 4
    jmp .salir

.error_1:
    push msg_error_1
    call print_str
    add esp, 4

.salir:
    mov esp, ebp
    pop ebp
    mov eax, 1                  
    xor ebx, ebx                
    int 0x80