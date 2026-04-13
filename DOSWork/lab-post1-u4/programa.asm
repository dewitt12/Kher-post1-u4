; programa.asm — Laboratorio Post-Contenido 1, Unidad 4
; Curso: Arquitectura de Computadores — Ingeniería de Sistemas, UFPS
; Propósito: Demostrar directivas de sección, datos y constantes en NASM,
;            inicialización de registros de segmento y salida por INT 21h.

; ── Constantes EQU (no reservan memoria, se sustituyen en tiempo de ensamblado)
CR          EQU 0Dh     ; Carriage Return: retorno de carro
LF          EQU 0Ah     ; Line Feed: salto de línea
TERMINADOR  EQU 24h     ; '$' — terminador de cadena requerido por DOS (función 09h)
ITERACIONES EQU 5       ; Número de elementos en tabla_bytes

; ════════════════════════════════════════════════════════════════════════════════
; SECCIÓN .data — datos inicializados (se cargan en memoria con su valor)
; ════════════════════════════════════════════════════════════════════════════════
section .data

    ; Cadenas de texto para mostrar en pantalla (terminadas en '$' = 24h)
    bienvenida  db "=== Laboratorio NASM - Unidad 4 ===", CR, LF, TERMINADOR
    separador   db "----------------------------------------", CR, LF, TERMINADOR
    etiqueta_a  db "Variable A (word):  ", TERMINADOR
    etiqueta_b  db "Variable B (dword): ", TERMINADOR
    msg_tabla   db "Tabla de bytes: ", TERMINADOR
    fin_msg     db "Programa finalizado correctamente.", CR, LF, TERMINADOR

    ; Variables de distintos tamaños — demuestran DB, DW y DD
    var_byte    db  42          ; 1 byte  | valor decimal 42 (0x2A)
    var_word    dw  1234h       ; 2 bytes | valor hexadecimal 0x1234
    var_dword   dd  0DEADBEEFh  ; 4 bytes | constante hex clásica

    ; Arreglo de 5 bytes consecutivos en memoria
    tabla_bytes db  10, 20, 30, 40, 50

; ════════════════════════════════════════════════════════════════════════════════
; SECCIÓN .bss — datos NO inicializados (se reserva espacio, sin valor asignado)
; ════════════════════════════════════════════════════════════════════════════════
section .bss

    buffer      resb 80     ; Reserva 80 bytes (buffer de entrada, sin uso aún)
    resultado   resw 1      ; Reserva 1 word (2 bytes) para un cálculo futuro

; ════════════════════════════════════════════════════════════════════════════════
; SECCIÓN .text — código ejecutable
; ════════════════════════════════════════════════════════════════════════════════
section .text
    global main

main:
    ; ── Inicialización del segmento de datos ─────────────────────────────────
    ; DS no se puede cargar directamente con un valor inmediato;
    ; se usa AX como registro intermedio.
    mov  ax, seg bienvenida ; AX = valor del segmento donde vive .data
    mov  ds, ax             ; DS apunta a la sección de datos

    ; ── Bloque 1: imprimir encabezado con función 09h ─────────────────────────
    ; INT 21h / AH=09h: imprime cadena terminada en '$' apuntada por DS:DX
    mov  ah, 09h
    mov  dx, bienvenida
    int  21h

    mov  ah, 09h
    mov  dx, separador
    int  21h

    ; ── Bloque 2: etiqueta + carácter de var_byte con función 02h ────────────
    ; INT 21h / AH=02h: imprime el carácter cuyo código ASCII está en DL
    mov  ah, 09h
    mov  dx, etiqueta_a
    int  21h

    mov  al, [var_byte]     ; AL = 42 (0x2A)
    add  al, 30h            ; Conversión simple a ASCII: 42 + 48 = 90 → 'Z' (solo demo)
    mov  ah, 02h
    mov  dl, al
    int  21h

    ; Salto de línea después del carácter
    mov  ah, 02h
    mov  dl, CR
    int  21h
    mov  dl, LF
    int  21h

    ; ── Bloque 3: imprimir tabla de bytes recorriendo con SI y LOOP ───────────
    mov  ah, 09h
    mov  dx, separador
    int  21h

    mov  ah, 09h
    mov  dx, msg_tabla
    int  21h

    lea  si, [tabla_bytes]  ; SI = dirección del primer elemento de la tabla
    mov  cx, ITERACIONES    ; CX = contador del bucle (5 iteraciones)

imprimir_tabla:
    mov  al, [si]           ; AL = byte actual apuntado por SI
    add  al, 30h            ; Conversión a ASCII (válida para valores 0–9)
    mov  ah, 02h            ; Función DOS: imprimir carácter
    mov  dl, al
    int  21h

    mov  ah, 02h            ; Imprimir espacio separador entre elementos
    mov  dl, 20h
    int  21h

    inc  si                 ; SI++ → avanzar al siguiente byte de la tabla
    loop imprimir_tabla     ; CX--; si CX != 0, repetir el bucle

    ; Salto de línea al terminar la tabla
    mov  ah, 02h
    mov  dl, CR
    int  21h
    mov  dl, LF
    int  21h

    ; ── Bloque 4: mensaje de fin y terminación del programa ──────────────────
    mov  ah, 09h
    mov  dx, separador
    int  21h

    mov  ah, 09h
    mov  dx, fin_msg
    int  21h

    ; INT 21h / AH=4Ch: terminar programa y devolver código de salida a DOS
    mov  ax, 4C00h          ; AH=4Ch (terminar), AL=00h (código de salida 0)
    int  21h
