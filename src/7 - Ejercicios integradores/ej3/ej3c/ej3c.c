#include "../ejs.h"

estadisticas_t* calcular_estadisticas(caso_t* arreglo_casos, int largo, uint32_t usuario_id){
}

/*extern strncmp
extern malloc
;########### SECCION DE DATOS
section .data
str1 db "CLT",0
str2 db "RBO",0
str3 db "KSC", 0
str4 db "KDT",0 

;########### SECCION DE TEXTO (PROGRAMA)
section .text
; Completar las definiciones (serán revisadas por ABI enforcer):
USUARIO_ID_OFFSET EQU 0
USUARIO_NIVEL_OFFSET EQU 0
USUARIO_SIZE EQU 0

CASO_CATEGORIA_OFFSET EQU 0
CASO_ESTADO_OFFSET EQU 0
CASO_USUARIO_OFFSET EQU 0
CASO_SIZE EQU 0 

SEGMENTACION_CASOS0_OFFSET EQU 0
SEGMENTACION_CASOS1_OFFSET EQU 0
SEGMENTACION_CASOS2_OFFSET EQU 0
SEGMENTACION_SIZE EQU 0

ESTADISTICAS_CLT_OFFSET EQU 0
ESTADISTICAS_RBO_OFFSET EQU 0
ESTADISTICAS_KSC_OFFSET EQU 0
ESTADISTICAS_KDT_OFFSET EQU 0
ESTADISTICAS_ESTADO0_OFFSET EQU 0
ESTADISTICAS_ESTADO1_OFFSET EQU 0
ESTADISTICAS_ESTADO2_OFFSET EQU 0
ESTADISTICAS_SIZE EQU 0

global calcular_estadisticas

;void calcular_estadisticas(caso_t* arreglo_casos, int largo, uint32_t usuario_id)
calcular_estadisticas:
    push rbp
    mov rbp, rsp
    push r12
    push r13
    push r14
    push r15
    push rbx
    sub rsp, 8; contador 

    xor r15, r15; incice de arreglo_casos
    mov r12, rdi; el arreglo
    mov r13, rsi; largo
    mov r14, rdx; usuario
    mov rdi, 8
    call malloc
    mov  rbx, rax
    mov qword[rbx], 0; saco la basura
    cmp r13, 0
    je .epilogo

    cmp r14, 0
    je .ciclo0
    jmp .cicloNo0

    .ciclo0: 
    mov qword [rsp], 0
    jmp .igualID
    .seguimos0: 
    inc r15
    cmp r15, r13; compara indice con largo
    je .epilogo
    jmp .ciclo0

    .cicloNo0: 
    mov qword [rsp], 1
    mov r9, r15
    shl r9, 4; indice*size_caso
    mov rax,  [r12 + r9 + 8]; accedes al caso
    mov rax, [rax]
    cmp rax, r14;vemos si id == user 
    je .igualID
    .seguimosNo0: 
    inc r15
    cmp r15, r13; compara indice con largo
    je .epilogo
    jmp .cicloNo0

    .igualID:
    mov r9, r15
    shl r9, 4; indice*size_caso
    lea rsi,  [r12 + r9]; accedo a caso y char
    lea rdi,  [rel str1]
    mov rdx, 3
    call strncmp
    cmp eax, 0
    je .catCLT
    lea rsi,  [r12 + r9]; accedo a caso y char
    lea rdi,  [rel str2]
    mov rdx, 3
    call strncmp
    cmp eax, 0
    je .catRBO
    lea rdi,  [rel str3]
    mov rdx, 3
    call strncmp
    cmp eax, 0
    je .catKSC
    lea rdi,  [rel str4]
    mov rdx, 3
    call strncmp
    cmp eax, 0
    je .catKDT
    .seguimosCat:
    mov r9, r15
    shl r9, 4; indice*size_caso
    mov si,  word [r12 + r9+ 4 ]; accedo a caso y estado
    cmp si, 0; estoy tenitnedo un rpoblema apra acceder a caso y estado el rax apunta a cualquier lado 
    je .estado0
    cmp si, 1
    je .estado1
    cmp si, 2
    je .estado2
    .seguimosestado:
    cmp  qword[rsp], 0
    je .seguimos0
    jmp .seguimosNo0

    .catCLT:
    mov dil,byte[rbx]
    inc dil
    mov byte[rbx], dil
    jmp .seguimosCat
    .catRBO:
    mov dil, byte[rbx + 1]
    inc dil
    mov byte[rbx+1], dil
    jmp .seguimosCat
    .catKSC:
    mov dil, byte[rbx +2]
    inc dil
    mov byte[rbx + 2], dil
    jmp .seguimosCat
    .catKDT:
    mov dil, byte[rbx +3]
    inc dil 
    mov byte[rbx + 3], dil
    jmp .seguimosCat
    .estado0:
    mov dil, byte[rbx + 4]
    inc dil 
    mov byte[rbx + 4], dil
    jmp .seguimosestado
    .estado1:
    mov dil, byte[rbx +5]
    inc dil 
    mov byte[rbx + 5], dil
    jmp .seguimosestado
    .estado2:
    mov dil, byte[rbx + 6]
    inc dil 
    mov byte[rbx + 6], dil
    jmp .seguimosestado

    .epilogo:
    MOV rax, rbx
    add rsp, 8
    Pop rbx
    Pop r15
    Pop r14
    pop r13
    pop r12
    pop rbp
    ret
*/