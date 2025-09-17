extern malloc

;########### SECCION DE DATOS
section .data

;########### SECCION DE TEXTO (PROGRAMA)
section .text

; Completar las definiciones (serán revisadas por ABI enforcer):
USUARIO_ID_OFFSET EQU 0
USUARIO_NIVEL_OFFSET EQU 4
USUARIO_SIZE EQU 8

CASO_CATEGORIA_OFFSET EQU 0
CASO_ESTADO_OFFSET EQU 4
CASO_USUARIO_OFFSET EQU 8
CASO_SIZE EQU 16

SEGMENTACION_CASOS0_OFFSET EQU 0
SEGMENTACION_CASOS1_OFFSET EQU 8
SEGMENTACION_CASOS2_OFFSET EQU 16
SEGMENTACION_SIZE EQU 24

;segmentacion_t* segmentar_casos(caso_t* arreglo_casos, int largo) 
; OJO NO ES UN ARRAY DE PUNTEROS SINO UN ARRAY DE STRUCT
global segmentar_casos
segmentar_casos:
    push rbp
    mov rbp, rsp
    push r12
    push r13
    push r14
    push r15
    push rbx 
    sub rsp, 8

    
    mov r12, rdi;  Arreglo de casos = r12
    mov r13, rsi; largo = r13

    xor rbx, rbx; cantidad nivel 0
    mov r14, 0; cantidad nivel 1
    mov qword[rsp], 0;cantidad nivel 2

    ;creo segmentacion_t*
    mov rdi, 24; lo que ocupa
    call malloc
    mov qword[rax], 0
    mov r15, rax; Puntero de segmentacio == r15

   ; Veo si el arreglo esta vacio
    cmp r13, 0
    je .epilogo_vacio


    xor r14, r14; indice arreglo
    xor rbx, rbx; cantidad nivel 0
    mov qword[rsp], 0; cantidad nivel 1
    

    .contar_casos_por_nivel:
    mov rdi, r12; le paso el arreglo
    mov rsi, r13; le paso el largo
    mov rdx, 0; le paso el nivel 
    call contar_casos
    mov rbx, rax
    
    mov rdi, r12; le paso el arreglo
    mov rsi, r13; le paso el largo
    mov rdx, 1; le paso el nivel 
    call contar_casos
    mov r14, rax

    mov rdi, r12; le paso el arreglo
    mov rsi, r13; le paso el largo
    mov rdx, 2; le paso el nivel 
    call contar_casos
    mov qword[rsp], rax


    ;Creamos los punteros 
    .crear_punteros:
    cmp rbx, 0
    je .nivel1
    imul rdi, rbx,16 ; creo el espacio para los casos nivel 0
    call malloc
    mov [r15], rax; muevo el puntero 
    jmp .nivel1 
    
    .nivel1:
    cmp r14, 0
    je .nivel2
    imul rdi, r14, 16 ; creo el espacio para los casos nivel 1
    call malloc
    mov [r15+8], rax; muevo el puntero
    jmp .nivel2

    .nivel2:
    mov rdi, qword[rsp]; creo el espacio para los casos nivel 2
    cmp rdi, 0
    je .reinicio_punteros
    imul rdi, rdi, 16
    call malloc
    mov [r15+16], rax; muevo el puntero 
    jmp .reinicio_punteros 


       
    ;reinicio los punteros 
    .reinicio_punteros:
    xor r14, r14; indice arreglo
    xor rbx, rbx; cantidad nivel 0
    mov qword[rsp], 0; cantidad nivel 1

    .segmentar:; menos nivel 2
    imul r8, r14, 16; indice * 16 (SIZE caso)
    lea r9, [r12+r8]; base del arreglo + indice * 16 (obtengo el PUntero a Caso)
    mov r10, [r9+8]; Obtengo el puntero a Usuario 
    mov r11, [r10+4]; Obtengo el nivel 
    cmp r11, 0
    je .casoNivel0
    cmp r11, 1
    je .casoNivel1
    .seguimos:
    inc r14
    cmp r14,r13; Veo si llege al final del arreglo
    je .seg_nviel2
    jmp .segmentar

    .casoNivel0:
    imul r10, r14, 16; indice * 16 (SIZE caso)
    mov r11, [r12+r10]; base del arreglo + indice * 16 (obtengo el PUntero a Caso)

    mov r8, [r15]; accedo a casos nivel 0
    imul r10, rbx, 16; indice nivel 0 * 16 (SIZE caso)
    
    mov [r8+r10], r11; (dirrecion nivel 0 + indice +16) y muevo a la direccion de arreglo de punteros el puntero al caso
    inc rbx
    jmp .seguimos
    
    .casoNivel1:
    imul r10, r14, 16; indice * 16 (SIZE caso)
    mov r11, [r12+r10]; obtengo el PUntero a Caso

    mov r8, [r15+8]; accedo a casos nivel 1
    mov r10, qword[rsp]
    imul r10, r10,16;yndice nivel 1 * 16 (SIZE caso)

    mov [r8+r10], r11; muevo a la direccion de arreglo de punteros el puntero al caso
    inc qword[rsp]
    jmp .seguimos


    .seg_nviel2:
    xor r14, r14 
    xor rbx, rbx
    .ciclo:
    imul r8, r14, 16; indice * 16 (SIZE caso)
    lea r9, [r12+r8]; base del arreglo + indice * 16 (obtengo el PUntero a Caso)
    mov r10, [r9+8]; Obtengo el puntero a Usuario 
    mov r11, [r10+4]; Obtengo el nivel 
    cmp r11, 2
    je .casoNivel2
    .seguimos2:
    inc r14
    cmp r14,r13; Veo si llege al final del arreglo
    je .epilogo
    jmp .ciclo


    .casoNivel2:
    imul r10, r14, 16; indice * 16 (SIZE caso)
    mov r11, [r12+r10]; base del arreglo + indice * 16 (obtengo el PUntero a Caso)

    mov r8, [r15+16]; accedo a casos nivel 2
    imul r10, rbx, 16; indice nivel 2 * 16 (SIZE caso)
    
    mov [r8+r10], r11; (dirrecion nivel 2 + indice +16) y muevo a la direccion de arreglo de punteros el puntero al caso
    inc rbx
    jmp .seguimos2
    
    .epilogo_vacio:
    mov qword[r15], 0
    mov qword[r15+8], 0
    mov qword[r15+16], 0
    .epilogo:
    mov rax, r15
    add rsp, 8
    pop rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

; revcibe en rdi el arreglo
; en rsi el larfo
; en rdx, el nivel 
; devuelve en rax la cantidad 
global contar_casos
contar_casos:
    push rbp
    mov rbp, rsp
    push r12
    push r13
    
    xor r12, r12; indice del arreglo 
    xor rax, rax ; contador 

    .contar_casos_por_nivel:
    imul r8, r12, 16; indice * 16 (SIZE caso)
    lea r9, [rdi+r8]; base del arreglo +  (obtengo la direccion a inico )

    mov r10, [r9+8]; Obtengo el puntero a Usuario 

    mov r11, [r10+4]; Obtengo el nivel 

    cmp r11, rdx ; si el nivel coincide con el pasado a parametro 
    je .nievlIgual
    .avanzamos:
    inc r12
    cmp r12,rsi; Veo si llege al final del arreglo
    je .epilogo
    jmp .contar_casos_por_nivel
    
    .nievlIgual:
    inc rax
    jmp .avanzamos

    .epilogo:
    pop r13
    pop r12
    pop rbp
    ret
