extern malloc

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
;   - es_indice_ordenado
global EJERCICIO_1A_HECHO
EJERCICIO_1A_HECHO: db TRUE ; Cambiar por `TRUE` para correr los tests.

; Marca el ejercicio 1B como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - indice_a_inventario
global EJERCICIO_1B_HECHO
EJERCICIO_1B_HECHO: db TRUE ; Cambiar por `TRUE` para correr los tests.

;########### ESTOS SON LOS OFFSETS Y TAMAÑO DE LOS STRUCTS
; Completar las definiciones (serán revisadas por ABI enforcer):
ITEM_NOMBRE EQU 0
ITEM_FUERZA EQU 20
ITEM_DURABILIDAD EQU 24
ITEM_SIZE EQU 28

;; La funcion debe verificar si una vista del inventario está correctamente 
;; ordenada de acuerdo a un criterio (comparador)

;; bool es_indice_ordenado(item_t** inventario, uint16_t* indice, uint16_t tamanio, comparador_t comparador);

;; Dónde:
;; - `inventario`: Un array de punteros a ítems que representa el inventario a
;;   procesar.
;; - `indice`: El arreglo de índices en el inventario que representa la vista.
;; - `tamanio`: El tamaño del inventario (y de la vista).
;; - `comparador`: La función de comparación que a utilizar para verificar el
;;   orden.
;; 
;; Tenga en consideración:
;; - `tamanio` es un valor de 16 bits. La parte alta del registro en dónde viene
;;   como parámetro podría tener basura.
;; - `comparador` es una dirección de memoria a la que se debe saltar (vía `jmp` o
;;   `call`) para comenzar la ejecución de la subrutina en cuestión.
;; - Los tamaños de los arrays `inventario` e `indice` son ambos `tamanio`.
;; - `false` es el valor `0` y `true` es todo valor distinto de `0`.
;; - Importa que los ítems estén ordenados según el comparador. No hay necesidad
;;   de verificar que el orden sea estable.

global es_indice_ordenado
es_indice_ordenado:
	; Te recomendamos llenar una tablita acá con cada parámetro y su
	; ubicación según la convención de llamada. Prestá atención a qué
	; valores son de 64 bits y qué valores son de 32 bits o 8 bits.
	;
	; r/m64 = item_t**     inventario    rdi 
	; r/m64 = uint16_t*    indice        rsi
	; r/m16 = uint16_t     tamanio		 dx
	; r/m64 = comparador_t comparador	 rcx
	push rbp
	push rbx
	push r12
	push r13
	push r14
	sub rsp, 8
	mov rbp, rsp 
	xor r8, r8 ; este es mi indice
	mov rbx, rdi; muevo inventario a no volatil
	mov r12, rsi ; muevo indice a no volatil 
	mov r13, rcx; comparador no volatil
	movzx r14, dx; tamaño no volatil 

	.ciclo:
	movzx r9,word [r12 + r8*2 ]; recorro el indice 
	movzx r10, WORD [r12+ r8*2 + 2];  y multipilico x 2 porque el array es de 2bytes
	mov rdi, [rbx+ r9*8]; agarro el item en marcado x el indice 
	mov rsi, [rbx+ r10*8]; aca hago * xq es un array de punteros (8)
	call r13; la funcion comparar 
	cmp al, 0; si son iguale el orden esta mal
	je .epilogo_false
	inc r8
	mov rax, r8
	inc rax
	cmp r14, rax ;aca pregutno, hay un elemen mas? Si no, fin
	je .epilogoTrue 
	jmp .ciclo

	.epilogoTrue:
	mov rax, 1
	jmp .epilogo

	.epilogo_false:
	mov rax, 0
	
	.epilogo:
	add rsp, 8
	pop r14
	pop r13
	pop r12
	pop rbx
	mov rsp, rbp
	pop rbp
	ret


;; Dado un inventario y una vista, crear un nuevo inventario que mantenga el
;; orden descrito por la misma.

;; La memoria a solicitar para el nuevo inventario debe poder ser liberada
;; utilizando `free(ptr)`.

;; item_t** indice_a_inventario(item_t** inventario, uint16_t* indice, uint16_t tamanio);

;; Donde:
;; - `inventario` un array de punteros a ítems que representa el inventario a
;;   procesar.
;; - `indice` es el arreglo de índices en el inventario que representa la vista
;;   que vamos a usar para reorganizar el inventario.
;; - `tamanio` es el tamaño del inventario.
;; 
;; Tenga en consideración:
;; - Tanto los elementos de `inventario` como los del resultado son punteros a
;;   `ítems`. Se pide *copiar* estos punteros, **no se deben crear ni clonar
;;   ítems**

global indice_a_inventario
indice_a_inventario:
	; Te recomendamos llenar una tablita acá con cada parámetro y su
	; ubicación según la convención de llamada. Prestá atención a qué
	; valores son de 64 bits y qué valores son de 32 bits o 8 bits.
	;
	; r/m64 = item_t**  inventario rdi
	; r/m64 = uint16_t* indice rsi
	; r/m16 = uint16_t  tamanio dx
	push rbp
	push rbx
	push r12
	push r13
	push r14
	sub rsp, 8
	mov rbp, rsp 
	xor r14, r14 ; este es mi indice
	mov rbx, rdi; muevo inventario a no volatil
	mov r12, rsi ; muevo indice a no volatil 
	movzx r13, dx; tamaño no volatil 
	lea rdi, [r13*8]; el tamaño de malloc es cant * bytes q en este caso en 8 
	call malloc 

	.ciclo:
	movzx r9,word[r12 + r14*2 ]; recorro el indice 
	mov rdi, [rbx+ r9*8]; agarro el item en marcado x el indice 
	mov [rax + r14*8], rdi
	inc r14
	cmp r13, r14 ;aca pregutno, recorri todo?
	je .epilogo
	jmp .ciclo

	.epilogo:
	add rsp, 8
	pop r14
	pop r13
	pop r12
	pop rbx
	mov rsp, rbp
	pop rbp
	ret
