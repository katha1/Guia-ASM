extern strncmp
;#include <string.h>
;########### SECCION DE DATOS
section .data
str1 db "CLT",0
str2 db "RBO",0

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

ESTADISTICAS_CLT_OFFSET EQU 0
ESTADISTICAS_RBO_OFFSET EQU 0
ESTADISTICAS_KSC_OFFSET EQU 0
ESTADISTICAS_KDT_OFFSET EQU 0
ESTADISTICAS_ESTADO0_OFFSET EQU 0
ESTADISTICAS_ESTADO1_OFFSET EQU 0
ESTADISTICAS_ESTADO2_OFFSET EQU 0
ESTADISTICAS_SIZE EQU 0

global resolver_automaticamente

;void resolver_automaticamente(funcionCierraCasos* funcion, caso_t* arreglo_casos, caso_t* casos_a_revisar, int largo)
resolver_automaticamente:
    push rbp
    mov rbp, rsp
    push r12
    push r13
    push r14
    push r15
    push rbx
    sub rsp, 8

    mov r12, rdi; funcion cerrar casos = r12
    mov r13, rsi; arreglo de casos = r13
    mov r14, rdx; arreglo casos a revisar = r14
    mov r15, rcx; largo arreglo casos = r15

    xor rbx, rbx; indice 
    mov qword[rsp],0; indice a revisar 

    cmp r15,0
    je .epilogo

    .ciclo:
    imul r8, rbx, 16; indice * 16 = r8
    lea rdi, [r13+r8]; base del arreglo + r8 = accedpo a casp
    mov r10, [rdi+8]; accedo a usuario
    mov r11, [r10+4]
    cmp r11, 0
    je .a_revisar
    jmp .ciclo_nivel_1y2
    .seguimos:
    inc rbx
    cmp rbx, r15
    je .epilogo
    jmp .ciclo
    

    .ciclo_nivel_1y2:
    imul r8, rbx, 16; indice * 16 = r8
    lea rdi, [r13+r8]; base del arreglo + r8 = accedpo a casp
    call r12; llamo a la funcion
    cmp rax, 1
    je .estado_1

    ;en caso de no ser 1 debemos comparar las categorias 
    imul r8, rbx, 16; indice * 16 = r8
    lea r9, [r13+r8]; base del arreglo + r8 = accedpo a caso
    mov rdi, r9
    lea rsi, [rel str1 ]
    mov rdx, 4
    call strncmp
    cmp eax, 0; si son iguales
    je .estado_2

    imul r8, rbx, 16; indice * 16 = r8
    lea r9, [r13+r8]; base del arreglo + r8 = accedpo a caso
    mov rdi, r9
    lea rsi, [rel str2]
    mov rdx, 4
    call strncmp
    cmp eax, 0; si son iguales
    je .estado_2

    jmp .a_revisar
    
    .estado_1:
    imul r8, rbx, 16; indice * 16 = r8
    lea rdi, [r13+r8]; base del arreglo + r8 = accedpo a casp
    mov word[rdi+4], 1
    jmp .seguimos

    .estado_2:
    imul r8, rbx, 16; indice * 16 = r8
    lea rdi, [r13+r8]; base del arreglo + r8 = accedpo a casp
    mov word[rdi+4], 2
    lea r9, word[rdi+4]
    lea r10, word[rdi]
    jmp .seguimos

    .a_revisar:
    imul r10, rbx, 16; indice * 16 = r8
    mov r11w, word[r13+r10]; base del arreglo + r8 = accedpo a caso
    mov r8, qword[rsp]
    imul r9, r8, 16; acceo a casos a revisar y hago base + indice * 16
    mov word[r14+r9], r11w
    inc qword[rsp]
    jmp .seguimos


    .epilogo:
    add rsp, 8
    pop rbx
    pop r15
    pop r14
    pop r13 
    pop r12
    pop rbp
    ret