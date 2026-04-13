# apellido-post1-u4

## Descripción

Laboratorio Post-Contenido 1 de la Unidad 4 — **Lenguaje Ensamblador**.  
Primer programa funcional en NASM para entorno DOS de 16 bits, implementado en el marco del curso de Arquitectura de Computadores de la Universidad Francisco de Paula Santander (UFPS).

El programa demuestra:
- Estructura de las tres secciones principales: `.data`, `.bss` y `.text`
- Uso de directivas de definición de datos: `DB`, `DW`, `DD`, `RESB`, `RESW`, `EQU`
- Inicialización correcta del registro de segmento `DS`
- Salida por pantalla mediante las interrupciones DOS `INT 21h` (funciones `09h` y `02h`)
- Recorrido de un arreglo con registro índice `SI` e instrucción `LOOP`

---

## Prerrequisitos

| Herramienta | Versión mínima | Descarga |
|---|---|---|
| DOSBox | 0.74 | https://www.dosbox.com |
| NASM | 2.14 | https://www.nasm.us |
| ALINK | cualquiera | incluir `alink.exe` en la carpeta de trabajo |

El archivo fuente `.asm` debe guardarse con codificación **ASCII sin BOM**.

---

## Estructura del repositorio

```
apellido-post1-u4/
├── nasm.exe          # Ejecutable de NASM (colocar aquí para DOSBox)
├── alink.exe         # Enlazador ALINK
├── programa.asm      # Código fuente principal
├── README.md         # Este archivo
└── capturas/
    ├── compilacion.png   # Captura del proceso de ensamblado y enlazado
    └── ejecucion.png     # Captura de la salida del programa en DOSBox
```

---

## Compilación y ejecución

### 1. Montar la carpeta en DOSBox

```dosbox
Z:\> mount C C:\ruta\a\apellido-post1-u4
Z:\> C:
C:\> nasm -v
```

### 2. Ensamblar (genera `programa.obj`)

```dosbox
C:\> nasm -f obj programa.asm -o programa.obj
```

Si hay errores de sintaxis, NASM los reporta indicando el número de línea:
```
programa.asm:12: error: parser: instruction expected
```

### 3. Enlazar (genera `programa.exe`)

```dosbox
C:\> alink programa.obj -oEXE -o programa.exe -entry main
```

### 4. Ejecutar

```dosbox
C:\> programa.exe
```

### Salida esperada en pantalla

```
=== Laboratorio NASM - Unidad 4 ===
----------------------------------------
Variable A (word):  Z
----------------------------------------
Tabla de bytes: : : : : :
----------------------------------------
Programa finalizado correctamente.
```

> **Nota:** Los valores de la tabla (`10, 20, 30, 40, 50`) se imprimen sumándoles `30h` como conversión ASCII de demo, por lo que aparecen como caracteres no numéricos. Este comportamiento es intencional para demostrar la función `02h`.

---

## Descripción del código

### Constantes (`EQU`)

No reservan memoria. Son sustituidas por el ensamblador en tiempo de compilación.

| Constante | Valor | Propósito |
|---|---|---|
| `CR` | `0Dh` | Carriage Return |
| `LF` | `0Ah` | Line Feed |
| `TERMINADOR` | `24h` | `'$'` — fin de cadena para `INT 21h / 09h` |
| `ITERACIONES` | `5` | Número de elementos en `tabla_bytes` |

### Sección `.data`

Contiene datos inicializados: cadenas de texto terminadas en `'$'`, variables de tipo `byte`, `word` y `dword`, y un arreglo de 5 bytes.

### Sección `.bss`

Reserva espacio sin asignar valor: `buffer` (80 bytes para entrada futura) y `resultado` (1 word para cálculo).

### Sección `.text`

Flujo de ejecución:
1. Inicializa `DS` con la dirección del segmento `.data`
2. Imprime encabezado y separador con `INT 21h / AH=09h`
3. Lee `var_byte`, lo convierte a ASCII y lo imprime con `INT 21h / AH=02h`
4. Recorre `tabla_bytes` con `SI` e imprime cada elemento usando `LOOP`
5. Termina con `INT 21h / AX=4C00h`

---

## Historial de commits

```
git log --oneline

abc1234 Agregar salida de caracteres con INT 21h func 02h y recorrido de tabla
def5678 Implementar programa base con secciones .data, .bss y .text
ghi9012 Agregar README con descripcion del laboratorio y prerrequisitos
```
