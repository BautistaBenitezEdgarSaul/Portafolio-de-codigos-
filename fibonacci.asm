section .text
    global fibonacci

fibonacci:
    push ebp
    mov ebp, esp
    push ebx                   

    mov eax, [ebp + 12]         
    cmp eax, 0
    jnz .if_2
    mov dword [ebp + 8], 0      
    jmp .end

.if_2:
    cmp eax, 1
    jne .ret
    mov dword [ebp + 8], 1      
    jmp .end

.ret:
    dec eax                     
    push eax                    
    sub esp, 4                  
    call fibonacci
    pop ebx                     
    add esp, 4                  

    mov eax, [ebp + 12]         
    dec eax
    dec eax                    
    push eax                    
    sub esp, 4                  
    call fibonacci
    pop eax                     
    add esp, 4                  

    add eax, ebx                
    mov [ebp + 8], eax

.end:
    pop ebx                     
    mov esp, ebp
    pop ebp
    ret