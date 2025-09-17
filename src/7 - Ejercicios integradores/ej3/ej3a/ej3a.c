#include "../ejs.h"

// Función auxiliar para contar casos por nivel
void contar_casos_por_nivel(caso_t* arreglo_casos, int largo, int* contadores) {
}


segmentacion_t* segmentar_casos(caso_t* arreglo_casos, int largo) {
}


/*
extern malloc
extern memcpy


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
; el arreglo me lo dan en rdi y el int en rsi global segmentar_casos segmentar_casos: 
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


mov r15, rdi 
mov rbx, rsi 
xor r8,r8; mi indice 
xor r12,r12; comtador nivel 0 
xor r13, r13; comtador nivel 1 
xor r14, r14; contador nivel 2 
cmp rbx, 0; si el arreglo es vacio
je .epilogo


.ciclo: ; aca quiero contar niveles 
mov r10,r8 
shl r10, 4 ; el indice *tamapño del struct 
lea rax, [r15 + r10] ; rax apunta al caso_t i 
mov rdx, [rax + 8] ; rdx apunta al usuario_t 
MOV rcx, [rdx + 4]; aca consigo el nivel 
test rcx, rcx; si nivel es == 0 
je .nivel0 
cmp rcx, 1; si nivel es == 1 
je .nivel1 
cmp rcx, 2 
je .nivel2; si nivel es == 2 
.seguimos: 
inc r8 
cmp r8, rsi 
je .crearSegmento 
jmp .ciclo 


.nivel0: 
inc r12 
jmp .seguimos 

.nivel1: 
inc r13 
jmp .seguimos 

.nivel2: 
inc r14 
jmp .seguimos 


.crearSegmento:
test r12, r12
je .vuevlo1
mov rdi, r12 
shl rdi, 4 
call malloc 
mov r12, rax; pòngo el puntero de nivel 0 en r12 
.vuevlo1: 
test r13, r13
je .vuevlo2
mov rdi, r13 
shl rdi, 4 
call malloc 
mov r13, rax; pòngo el puntero de nivel 1 en r13
.vuevlo2: 
test r14, r14
je .vuevlo3
mov rdi, r14 
shl rdi, 4 
call malloc 
mov r14, rax; pòngo el puntero de nivel 2 en r14
.vuevlo3: 
xor r8,r8 
xor r9,r9 
xor r10,r10 
xor r11,r11 
mov rdx, 16 


.cargarNivel: 
mov rsi, r8 
shl rsi, 4 
lea rax, [r15 + rsi] ; rax apunta al caso_t i 
mov rdx, [rax + 8] ; rdx apunta al usuario_t 
mov rcx, [rdx + 4] 
cmp rcx, 0 
je .cargar0 
cmp rcx, 1; si nivel es == 1 
je .cargar1 
cmp rcx, 2 
je .cargar2; si nivel es == 2 
.seguimos2: 
inc r8 
cmp r8, rbx 
je .epilogo 
jmp .cargarNivel 



.cargar0:
mov rsi, r8
shl rsi, 4
lea rsi, [r15 + rsi]    ; origen

mov rdi, r12
mov rax, r9
shl rax, 4
add rdi, rax  ; destino

; copiar primer qword (8 bytes)
mov rax, [rsi]
mov [rdi], rax

; copiar segundo qword (8 bytes)
mov rax, [rsi + 8]
mov [rdi + 8], rax

inc r9
jmp .seguimos2

.cargar1:
mov rsi, r8
shl rsi, 4
lea rsi, [r15 + rsi]    ; origen

mov rdi, r13
mov rax, r10
shl rax, 4
add rdi, rax ; destino

mov rax, [rsi]
mov [rdi], rax

mov rax, [rsi + 8]
mov [rdi + 8], rax

inc r10
jmp .seguimos2

.cargar2:
mov rsi, r8
shl rsi, 4
lea rsi, [r15 + rsi]    ; origen

mov rdi, r14
mov rax, r11
shl rax, 4
add rdi, rax; destino

mov rax, [rsi]
mov [rdi], rax
mov rax, [rsi + 8]
mov [rdi + 8], rax

inc r11
jmp .seguimos2

.epilogo: 
mov rdi, 24 
call malloc 

mov [rax], r12 
mov [rax+8], r13 
mov [rax+16], r14 ;cargo los casos 

add rsp, 8 
pop rbx 
pop r15 
pop r14 
pop r13 
pop r12 
pop rbp 
ret
*/