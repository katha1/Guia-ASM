; Definiciones comunes
TRUE  EQU 1
FALSE EQU 0

; Identificador del jugador rojo
JUGADOR_ROJO EQU 1
; Identificador del jugador azul
JUGADOR_AZUL EQU 2

; Ancho y alto del tablero de juego
tablero.ANCHO EQU 10
tablero.ALTO  EQU 5

; Marca un OFFSET o SIZE como no completado
; Esto no lo chequea el ABI enforcer, sirve para saber a simple vista qué cosas
; quedaron sin completar :)
NO_COMPLETADO EQU -1

extern strcmp

;########### ESTOS SON LOS OFFSETS Y TAMAÑO DE LOS STRUCTS
; Completar las definiciones (serán revisadas por ABI enforcer):
carta.en_juego EQU 0
carta.nombre   EQU 1
carta.vida     EQU 14
carta.jugador  EQU 16
carta.SIZE     EQU 18

tablero.mano_jugador_rojo EQU 0
tablero.mano_jugador_azul EQU 8
tablero.campo             EQU 16
tablero.SIZE              EQU 416

accion.invocar   EQU 0
accion.destino   EQU 8
accion.siguiente EQU 16
accion.SIZE      EQU 24

; Variables globales de sólo lectura
section .rodata

; Marca el ejercicio 1 como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - hay_accion_que_toque
global EJERCICIO_1_HECHO
EJERCICIO_1_HECHO: db TRUE

; Marca el ejercicio 2 como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - invocar_acciones
global EJERCICIO_2_HECHO
EJERCICIO_2_HECHO: db TRUE

; Marca el ejercicio 3 como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - contar_cartas
global EJERCICIO_3_HECHO
EJERCICIO_3_HECHO: db TRUE

section .text

; Dada una secuencia de acciones determinar si hay alguna cuya carta tenga un
; nombre idéntico (mismos contenidos, no mismo puntero) al pasado por
; parámetro.
;
; El resultado es un valor booleano, la representación de los booleanos de C es
; la siguiente:
;   - El valor `0` es `false`
;   - Cualquier otro valor es `true`
;
; ```c
; bool hay_accion_que_toque(accion_t* accion, char* nombre);
; ```
global hay_accion_que_toque
hay_accion_que_toque:
push rbp
mov rbp, rsp
push r12
push r13
mov r12, rdi; accion* = rdi
mov r13, rsi; char == r13
cmp r12, 0
je .no_nombre_igual



.ciclo:
mov rax, [r12+8]; Accedo a carta_t* 
cmp rax, 0
je .no_nombre_igual 
add rax, 1
mov rdi, rax; accedo a nombre[12];
mov rsi, r13
call strcmp
cmp eax, 0
je .nombre_igual
;si no tiene el nombre igual
mov r12, [r12+16]; muevo la nueva carta a r12
;chekeo si es null
mov r9, r12
cmp r9, 0
je .no_nombre_igual
jmp .ciclo

.nombre_igual:
xor rax,rax
mov rax, 1
jmp .epilogo

.no_nombre_igual:
xor rax, rax
mov rax, 0
jmp .epilogo

.epilogo:
pop r13
pop r12
pop rbp
ret

; Invoca las acciones que fueron encoladas en la secuencia proporcionada en el
; primer parámetro.
;
; A la hora de procesar una acción esta sólo se invoca si la carta destino
; sigue en juego.
;
; Luego de invocar una acción, si la carta destino tiene cero puntos de vida,
; se debe marcar ésta como fuera de juego.
;
; Las funciones que implementan acciones de juego tienen la siguiente firma:
; ```c
; void mi_accion(tablero_t* tablero, carta_t* carta);
; ```
; - El tablero a utilizar es el pasado como parámetro
; - La carta a utilizar es la carta destino de la acción (`accion->destino`)
;
; Las acciones se deben invocar en el orden natural de la secuencia (primero la
; primera acción, segundo la segunda acción, etc). Las acciones asumen este
; orden de ejecución.
;
; ```c
; void invocar_acciones(accion_t* accion, tablero_t* tablero);
; ```
global invocar_acciones
invocar_acciones:
	; Te recomendamos llenar una tablita acá con cada parámetro y su
	; ubicación según la convención de llamada. Prestá atención a qué
	; valores son de 64 bits y qué valores son de 32 bits o 8 bits.
	;
	; rdi = accion_t*  accion
	; rsi = tablero_t* tableropus
	push rbp
	mov rbp, rsp
	push r12
	push r13
	mov r12, rdi
	mov r13, rsi ;los guardo en no volatiles 
	cmp r12, 0
	je .epilogo

	.analisis:
	mov rax, [r12 + 8]; accedo a carta
	cmp rax, 0
	je .epilogo
	mov r9b, byte[rax];accedo a en juego
	cmp r9b, 0
	je .continuar
	;mov r10w, [rax+14]; accedo a vida 
	;cmp r10w,0
	;je .sacarDeJuego

	mov r9, [r12]
	mov rdi, r13
	mov rsi, [r12 + 8]
	call r9
	;vuevlo a chekear vida 
	mov rax, [r12+8]; accedo a vida 
	mov r10w, [rax+14]; accedo a vida 
	cmp r10w,0
	je .sacarDeJuego
	.continuar:
	mov r12, [r12+16]; muevo a la porccima accion
	cmp r12, 0
	je .epilogo
	jmp .analisis

	.sacarDeJuego:
	mov rax, [r12 + 8]; accedo a carta
	mov byte[rax],0;accedo a en juego
	jmp .continuar

	.epilogo:
	pop r13
	pop r12
	pop rbp
	ret

; Cuenta la cantidad de cartas rojas y azules en el tablero.
;
; Dado un tablero revisa el campo de juego y cuenta la cantidad de cartas
; correspondientes al jugador rojo y al jugador azul. Este conteo incluye tanto
; a las cartas en juego cómo a las fuera de juego (siempre que estén visibles
; en el campo).
;
; Se debe considerar el caso de que el campo contenga cartas que no pertenecen
; a ninguno de los dos jugadores.
;
; Las posiciones libres del campo tienen punteros nulos en lugar de apuntar a
; una carta.
;
; El resultado debe ser escrito en las posiciones de memoria proporcionadas
; como parámetro.
;
; ```c
; void contar_cartas(tablero_t* tablero, uint32_t* cant_rojas, uint32_t* cant_azules);
; ```
global contar_cartas
contar_cartas:
	; Te recomendamos llenar una tablita acá con cada parámetro y su
	; ubicación según la convención de llamada. Prestá atención a qué
	; valores son de 64 bits y qué valores son de 32 bits o 8 bits.
	;
	; r/rdi = tablero_t* tablero
	; r/rsi = uint32_t*  cant_rojas
	; r/rdx = uint32_t*  cant_azules

	; Completar las definiciones (serán revisadas por ABI enforcer):

	push rbp
	mov rbp, rsp
	push r12
	push r13
	xor r9,r9; mi indice rojo
	xor r10, r10; indice azul 
	XOR r8, r8; mi indice de tablero
	cmp rdi, 0
	je .epilogo

	.recorrerTablero
	lea r11, [rdi + 16]; acedo al inicio del array (mater)
	cmp r11, 0
	je .epilogo
	imul rax, r8, 8; indice
	mov r13, [r11+rax]; veo si no es null
	cmp r13, 0
	je .seguimos
	mov al, byte[r13+16]; aca entro a jugador
	cmp al, 1
	je .cartaRoja
	cmp al, 2
	je .cartaAzul
	.seguimos:
	inc r8
	cmp r8, 50
	je .epilogo
	jmp .recorrerTablero 

	.cartaRoja:
	inc r9
	jmp .seguimos

	.cartaAzul:
	inc r10
	jmp .seguimos

	.epilogo:
	pop r12
	pop r13
	mov [rsi], r9
	mov [rdx], r10
	pop rbp
	ret
