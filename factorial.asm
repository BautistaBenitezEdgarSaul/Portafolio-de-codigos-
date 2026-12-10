section .text
    global factorial

factorial:
    push ebp
    mov ebp, esp
    push ebx                    

    mov eax, [ebp + 12]         
    cmp eax, 0
    je .base_case               
    cmp eax, 1
    jne .if                     

.base_case:
    mov dword [ebp + 8], 1      
    jmp .end

.if:
    dec eax                     
    push eax                    
    sub esp, 4                  
    call factorial

    pop eax                     
    add esp, 4                  

    mov ebx, [ebp + 12]         
    mul ebx                     
    mov [ebp + 8], eax         

.end:
    pop ebx                     
    mov esp, ebp
    pop ebp
    ret