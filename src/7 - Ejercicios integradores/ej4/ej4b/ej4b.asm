extern strcmp
global invocar_habilidad

DIRENTRY_NAME_OFFSET        EQU 0
DIRENTRY_PTR_OFFSET         EQU 16

FANTASTRUCO_DIR_OFFSET      EQU 0
FANTASTRUCO_ENTRIES_OFFSET  EQU 8
FANTASTRUCO_ARCHETYPE_OFFSET EQU 16

section .text

invocar_habilidad:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15

    mov r12, rdi    ; r12 = carta actual
    mov r13, rsi    ; r13 = habilidad (nombre buscado)

.buscar:
    ; Obtener __dir_entries (uint16_t)
    movzx r14, word [r12 + FANTASTRUCO_ENTRIES_OFFSET]

    ; Obtener __dir (directory_t = pointer to array of pointers)
    mov r15, [r12 + FANTASTRUCO_DIR_OFFSET]

    xor rbx, rbx    ; índice = 0

.recorremos:
    cmp rbx, r14
    jae .ver_arquetipo

    ; r15 + rbx*8 → puntero a directory_entry_t
    mov rdi, [r15 + rbx*8]          ; rdi = entry

    ; comparar habilidad con entry->ability_name
    mov rsi, r13                    ; rsi = habilidad buscada
    add rdi, DIRENTRY_NAME_OFFSET   ; rdi = &entry->ability_name
    call strcmp
    cmp eax, 0
    je .encontrado

    inc rbx
    jmp .recorremos

.ver_arquetipo:
    ; subir un nivel: carta = carta->__archetype
    mov r12, [r12 + FANTASTRUCO_ARCHETYPE_OFFSET]
    test r12, r12
    jnz .buscar
    jmp .fin

.encontrado:
    ; llamar a entry->ability_ptr(carta actual)
    ; r15 + rbx*8 → puntero a entry
    mov rdi, [r15 + rbx*8]
    mov rax, [rdi + DIRENTRY_PTR_OFFSET]  ; rax = función
    mov rdi, r12                          ; pasar la carta donde se encontró
    call rax

.fin:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret
