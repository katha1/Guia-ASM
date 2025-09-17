#include "../ejs.h"

void resolver_automaticamente(funcionCierraCasos_t* funcion, caso_t* arreglo_casos, caso_t* casos_a_revisar, int largo){
}

/*extern strncmp

;#include <string.h>
;########### SECCION DE DATOS
section .data
str1 db "CLT",0
str2  db "RBO",0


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

global resolver_automaticamente

;void resolver_automaticamente(funcionCierraCasos* funcion, caso_t* arreglo_casos, caso_t* casos_a_revisar, int largo)
resolver_automaticamente:

Push rbp
Mov rbp,rsp
Push r12
Push r13
Push r14
Push r15
Push rbx
sub rsp, 8 

Xor r8,r8; mi indice 
Mov r12, rdi ;funcion´
Mov r13, rsi ;el arreglo de casos
Mov r14, rdx ;arreglod e casos a reviosar
Mov r15, rcx ; largo 
Xor rbx, rbx ; indice de casos a revisar (agrego los q son 0? )
cmp rcx, 0
je .epilogo

.cicloNivel:
Mov r9, r8
Shl r9,4; mul r8*16
lea rax, [r13+r9]; accedo al array de caso 
Mov rax, [rax +8];accedo a usuario
Mov rax, [rax+4]; accedo a nivel 
Cmp rax,1
Je .caso1o2
Cmp rax,2
Je .caso1o2
jmp .casosarevisar
.continuamos:
Inc r8
Cmp r8, r15
Je .epilogo
Jmp .cicloNivel


.caso1o2:
lea rdi, [r13+r9]
Push r8
Call r12
Pop r8
Cmp rax, 1; si es uno 
Je .cierre1
Mov r9, r8
Shl r9,4; mul r8*16
lea rdi, [r13+r9]; accedo a categoria 
xor r9,r9; indice temporal para contar variables
jmp .contarCaracteres
.seguimos:
Lea rsi,  [rel str1]
Mov rdx,3
Push r8
Call strncmp
Pop r8
cmp eax, 0
Je .cierre2
Mov r9, r8
Shl r9,4; mul r8*16
lea rdi, [r13+r9]; accedo a cat
Lea rsi,  [rel str2]
Mov rdx,3
Push r8
Call strncmp
Pop r8
cmp eax, 0
Je .cierre2 

.casosarevisar:
Mov r9, r8 ;si no coincide nada entimces no sw cierra acregamos a casos a revisar
Shl r9,4; mul r8*16
lea ax, [r13+r9]; accedo a caso
mov r10, rbx; indice de casos a rev 
shl r10, 4; ; multiplicamos el indice por 16 
add r10, r14; sumamos [base arreglo+ indice*size_caso]
Mov [r10], ax
Inc rbx 
Jmp .continuamos

.cierre1:
Mov r9, r8
Shl r9,4; mul r8*16
lea rax, [r13+r9+4]; accedo al array de caso 
xor r9,r9
mov r9w,1 
mov [rax], r9w
jmp .continuamos

.cierre2:
Mov r9, r8
Shl r9,4; mul r8*16
lea rax, [r13+r9+4]; accedo al array de caso 
xor r9,r9
mov r9w, 2
mov [rax], r9w
jmp .continuamos

.contarCaracteres:;en rdi esta el string que debe valer 3 sin contar \0
mov r10b, byte[rdi+r9]
cmp r10b, 0
je .aux
inc r9
jmp .contarCaracteres

.aux:
cmp r9, 3
je .seguimos
jmp .casosarevisar

.epilogo:
add rsp, 8 
Pop rbx
Pop r15
Pop r14
Pop r13
Pop r12
Pop rbp
ret
*/