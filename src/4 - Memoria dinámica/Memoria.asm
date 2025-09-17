extern malloc
extern free
extern fprintf

section .data

section .text

global strCmp
global strClone
global strDelete
global strPrint
global strLen

; ** String **

; int32_t strCmp(char* a, char* b)
strCmp:
	Push rbp
	mov rbp, rsp 
	xor eax,eax

	.ciclo
	mov r8b, byte[rdi]
	test r8b, r8b ; veo si es null a
	je .chekeo ;cchekeo si a es el unico null 
	mov r9b, byte[rsi]
	test r9b, r9b ; veo si es null
	je .mayorfin; si el primero tiene algo y el segundo no entoces 
	cmp r8b , r9b
	je .seguimos
	jl .menorfin
	jg .mayorfin
	.seguimos
	inc rdi
	inc rsi
	jmp .ciclo

	.mayorfin
	add eax, -1 
	jmp .epilogo
	.menorfin
	add eax, 1 
	jmp .epilogo

	.chekeo
	mov r9b, byte[rsi]
	test r9b, r9b 
	je .epilogo ; si los dos son vacios entoces 
	jmp .menorfin ;sino el primero es menor


	.epilogo
	POP rbp
	ret

; char* strClone(char* a)
strClone:
	push rbp
	push rbx
	mov rbp, rsp
	mov rbx, rdi
	xor rax,rax;inicaliso el contador  de Len
	
	.cicloLen
	mov r8b,byte[rdi]
	test r8b,r8b
	je .continuar
	inc rdi
	inc rax
	jmp .cicloLen
	
	.continuar
	mov rdi, rax ; paso len a rdi xq de ahi toma el valor malloc
	inc rdi
	call malloc ; rax = destino
	mov rdi, rbx  ;reacomodo 
	mov rdx, rax; guardo el punto de ret

	.ciclo
	mov r8b,byte[rdi] 
	test r8b, r8b
	je .epilogo
	mov byte[rdx], r8b ;arracamos a copiar 
	inc rdi
	inc rdx
	jmp .ciclo

	.epilogo
	mov byte [rdx], 0
	pop rbx
	pop rbp
	ret


; void strDelete(char* a)
strDelete:
	push rbp
	mov rbp,rsp
	.ciclo
	mov r8b, [rdi]
	test r8b, r8b
	je .epilogo
	mov byte[rdi],0
	inc rdi
	jmp .ciclo

	.epilogo
	pop rbp
	ret

 ; void strPrint(char* a, FILE* pFile)
strPrint: ;bue casi pero no no se muy bien xqw falla
;	push rbp
;	push rbx
;	mov rbp,rsp
;	xor r9,r9;indicie    
;	mov rbx, rdi
;	mov r8b, byte [rdi]
;	test r8b, r8b
;	je .escribir_null

;	.cicloLen
;	mov r8b, byte[rbx+r9]
;	test r8b,r8b
;	je .epilogo
;	inc r9
;	jmp .cicloLen

;	mov rdi,r9
;	call malloc
;	.cicloIncluir
;	mov r8b, byte[rbx+r9]
;	test r8b,r8b
;	je .epilogo
;	mov [rax+r9],r8b
;	inc r9
;	jmp .cicloIncluir
	

;	.epilogo
;	mov rax, 1
;	mov rdi, pFile   
;    mov rsi, rax          ; puntero al byte
;	mov rdx, r9
;    syscall
;	.escribir_null
;	mov rax, 1          ; syscall: write
;	mov rdi, pFile      ; 
;	mov rsi, null_msg   ; pointer en "NULL"
;	mov rdx, 4         ; largo de "NULL"
	;syscall ; no se si se hace asi 

	;pop rbp
	;pop rbx
	ret

; uint32_t strLen(char* a)
strLen:
	push rbp
	mov rbp,rsp
	xor rax,rax;inicaliso el contador 
	.ciclo
	mov r8b,byte[rdi+rax]
	test r8b,r8b
	je .epilogo
	inc rax
	jmp .ciclo

	.epilogo
	pop rbp
	ret


