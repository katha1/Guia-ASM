extern malloc
extern memcpy
section .rodata
; Acá se pueden poner todas las máscaras y datos que necesiten para el ejercicio

section .text
; Marca un ejercicio como aún no completado (esto hace que no corran sus tests)
FALSE EQU 0
; Marca un ejercicio como hecho
TRUE  EQU 1

; Marca el ejercicio 1A como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - optimizar
global EJERCICIO_2A_HECHO
EJERCICIO_2A_HECHO: db TRUE ; Cambiar por `TRUE` para correr los tests.

; Marca el ejercicio 1B como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - contarCombustibleAsignado
global EJERCICIO_2B_HECHO
EJERCICIO_2B_HECHO: db FALSE ; Cambiar por `TRUE` para correr los tests.

; Marca el ejercicio 1C como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - modificarUnidad
global EJERCICIO_2C_HECHO
EJERCICIO_2C_HECHO: db FALSE ; Cambiar por `TRUE` para correr los tests.

;########### ESTOS SON LOS OFFSETS Y TAMAÑO DE LOS STRUCTS
; Completar las definiciones (serán revisadas por ABI enforcer):
ATTACKUNIT_CLASE EQU 0
ATTACKUNIT_COMBUSTIBLE EQU 12
ATTACKUNIT_REFERENCES EQU 14
ATTACKUNIT_SIZE EQU 16

global optimizar
optimizar:
	; Te recomendamos llenar una tablita acá con cada parámetro y su
	; ubicación según la convención de llamada. Prestá atención a qué
	; valores son de 64 bits y qué valores son de 32 bits o 8 bits.
	;
	; rdi = mapa_t           mapa rdi
	; rsi = attackunit_t*    compartida rsi
	; rdx = uint32_t*        fun_hash(attackunit_t*) edx 
	push rbp
	mov rbp, rsp
	push r12
	push r13
	push r14
	push r15
	push rbx
	sub rsp, 8

;LOS GUARDO EN NO VOLATILES	
	mov r12, rdi ; mapa == r12
	mov r13, rsi; copartido == rsi
	mov r14, rdx; fun_ahash == edx

	;Me guardo el valor q retorna mi personaje
	mov rdi, rsi
	call r14
	mov ebx, eax; esta es el valro a comparar

	;en rdi esta la direccion dnd arranca el array de puntero 

	xor r15, r15; indice de mapa
	mov qword[rsp], 0; indice de valores iguales

	.ciclo:
	mov rax, [r12+r15*8]; Accedo al puntero con (base del array + indice * offset de puntero)
	cmp rax, 0
	je .siguimos; vamos al porximo
	mov rdi, rax; le paso el puntero 
	call r14; llamo fun hash
	cmp ebx, eax
	je .sonIgueles
	.siguimos:
	inc r15
	cmp r15, 65025; 255*255
	je .epilogo
	jmp .ciclo

	.sonIgueles:
	mov r11, r13; muevo mi puntero a r11
	mov [r12+r15*8], r11; le paso mi puntero y lo pongo en el array
	inc qword[rsp]; incremento la cantidad de referencias 
	jmp .siguimos

	.epilogo:
	mov r8, qword[rsp]
	cmp r8, 0; confimo si hay alguna referenvia 
	je .mapaVaio

	mov [r13+14], r8; pongo la referencia donde apuntan todos los punteros 
	
	.mapaVaio:
	mov rax, r12
	add rsp, 8
	pop rbx
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbp
 	ret

global contarCombustibleAsignado
contarCombustibleAsignado:
	; r/m64 = mapa_t           mapa
	; r/m64 = uint16_t*        fun_combustible(char*)
	ret

global modificarUnidad
modificarUnidad:
	; r/m64 = mapa_t           mapa
	; r/m8  = uint8_t          x
	; r/m8  = uint8_t          y
	; r/m64 = void*            fun_modificar(attackunit_t*)
	ret
