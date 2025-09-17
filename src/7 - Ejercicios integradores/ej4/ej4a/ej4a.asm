extern malloc
extern sleep
extern wakeup
extern create_dir_entry

section .rodata
; Acá se pueden poner todas las máscaras y datos que necesiten para el ejercicio
sleep_name: DB "sleep", 0
wakeup_name: DB "wakeup", 0

section .text
; Marca un ejercicio como aún no completado (esto hace que no corran sus tests)
FALSE EQU 0
; Marca un ejercicio como hecho
TRUE  EQU 1

; Marca el ejercicio 1A como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - init_fantastruco_dir
global EJERCICIO_1A_HECHO
EJERCICIO_1A_HECHO: db TRUE ; Cambiar por `TRUE` para correr los tests.

; Marca el ejercicio 1B como hecho (`true`) o pendiente (`false`).
;
; Funciones a implementar:
;   - summon_fantastruco
global EJERCICIO_1B_HECHO
EJERCICIO_1B_HECHO: db TRUE ; Cambiar por `TRUE` para correr los tests.

;########### ESTOS SON LOS OFFSETS Y TAMAÑO DE LOS STRUCTS
; Completar las definiciones (serán revisadas por ABI enforcer):
DIRENTRY_NAME_OFFSET EQU 0
DIRENTRY_PTR_OFFSET EQU 16
DIRENTRY_SIZE EQU 24

FANTASTRUCO_DIR_OFFSET EQU 0
FANTASTRUCO_ENTRIES_OFFSET EQU 8
FANTASTRUCO_ARCHETYPE_OFFSET EQU 16
FANTASTRUCO_FACEUP_OFFSET EQU 24
FANTASTRUCO_SIZE EQU 32

; void init_fantastruco_dir(fantastruco_t* card);
global init_fantastruco_dir
init_fantastruco_dir:
	; Te recomendamos llenar una tablita acá con cada parámetro y su
	; ubicación según la convención de llamada. Prestá atención a qué
	; valores son de 64 bits y qué valores son de 32 bits o 8 bits.
	;
	; rdi = fantastruco_t*     card
	push rbp 
	mov rbp, rsp
	push r12
	push r13
	push r14
	sub rsp, 8
	mov r12, rdi
	mov rdi, 16; porque directory_t; es un puntero a 2 puntero
	call malloc 
	mov r13, rax; puntero a directory_t = r13
	;creo directory entr para sleep
	lea rdi, [rel sleep_name]
	mov rsi, sleep
	call create_dir_entry; rax = puntero a directory_entry_t
	mov [r13], rax; muevo el punero de directory_entry_t a directory_t 
	;creo directory_t entr para weak
	lea rdi, [rel wakeup_name]
	mov rsi, wakeup 
	call create_dir_entry; rax = puntero a directory_entry_t
	mov [r13+8], rax; muevo el punero de directory_entry_t a directory_t + 8
	; muevo el directory_t a __dir
	mov rsi, [r13]
	mov [r12],  r13
	mov word[r12+8], 2; hago q __dir_entries == 2
	add rsp, 8
	pop r14
	pop r13
	pop r12
	pop rbp
	ret

; fantastruco_t* summon_fantastruco();
global summon_fantastruco
summon_fantastruco:
	push rbp 
	mov rbp, rsp
	push r12
	sub rsp, 8
	mov rdi, 32; porque fanrtasiic_t tiene ese size
	call malloc 
	mov r12, rax; ùntero a fantasir  = r12
	mov qword[r12+16], 0
	mov byte[r12+24], 1
	mov rdi, rax
	call init_fantastruco_dir; uso mi funcion anterior para completar eso
	mov rax, r12; muevo a rax = puntero de fantastic
	add rsp, 8
	pop r12
	pop rbp
	ret
