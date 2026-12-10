extern print_str

section .data
    nl  db 10, 0                
    msg db "faltan.....", 0    

section .text
    global _start

_start:
    push ebp
    mov ebp, esp
    sub esp, 4                  

    mov eax, [ebp + 4]       
    cmp eax, 2
    jge .mostrar_args           

    push msg                    
    call print_str
    add esp, 4

    mov esp, ebp                
    pop ebp
    mov eax, 1                  
    mov ebx, -1                 
    int 0x80

.mostrar_args:
    mov dword [ebp - 4], 0   

.b_w:
    cmp [ebp - 4], eax         
    jge .e_w                    

    mov ebx, [ebp - 4]          
    mov ecx, [ebp + ebx*4 + 8]  

    push eax                    
    push ecx                    
    call print_str
    add esp, 4

    push nl                     
    call print_str
    add esp, 4
    pop eax                    

    inc dword [ebp - 4]         
    jmp .b_w

.e_w:
    mov esp, ebp                
    pop ebp
    mov eax, 1                  
    xor ebx, ebx                
    int 0x80