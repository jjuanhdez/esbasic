<p align="center">
  <img src="esbasic-banner.png" alt="es>BASIC - Educative & Scientific BASIC" width="100%">
</p>

<p align="center">
  <a href="https://github.com/jjuanhdez/esbasic/releases"><img src="https://img.shields.io/github/v/release/jjuanhdez/esbasic?release&color=00b4d8&style=flat" alt="Última versión"></a>&nbsp;<a href="https://aquiesta.org/esbasic/ide.html"><img src="https://img.shields.io/badge/IDE%20Online-WebAssembly-6f42c1?style=flat" alt="IDE WebAssembly"></a>&nbsp;<a href="https://aquiesta.org/esbasic/referencia.html"><img src="https://img.shields.io/badge/docs-v0.9.4-0969da?style=flat" alt="Documentación"></a>&nbsp;<a href="https://aquiesta.org/esbasic/LICENSE"><img src="https://img.shields.io/github/license/jjuanhdez/esbasic?label=license&color=8b949e&style=flat" alt="Licencia"></a>
</p>

<p align="center">
  <a href="https://github.com/jjuanhdez/esbasic/commits/main"><img src="https://img.shields.io/github/last-commit/jjuanhdez/esbasic?label=last%20commit&color=0969da&style=flat" alt="Último commit"></a>&nbsp;<a href="https://github.com/jjuanhdez/esbasic"><img src="https://img.shields.io/github/languages/code-size/jjuanhdez/esbasic?label=code%20size&color=0969da&style=flat" alt="Tamaño del código"></a>&nbsp;<a href="https://github.com/jjuanhdez/esbasic/stargazers"><img src="https://img.shields.io/github/stars/jjuanhdez/esbasic?style=social" alt="Estrellas"></a>&nbsp;<a href="https://github.com/jjuanhdez/esbasic/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/jjuanhdez/esbasic/ci.yml?branch=main&label=build%20%26%20tests&style=flat" alt="Build y tests"></a>
</p>

# es>BASIC - Educative & Scientific BASIC
Intérprete de lenguaje BASIC moderno, multiplataforma y embebible en la web (WebAssembly), escrito íntegramente en FreeBASIC. Combina la sencillez del BASIC clásico con racionales exactos, números complejos, álgebra matricial, programación estructurada y funcional.
 
---

## Enlaces

- [Manual de referencia completo](docs/MANUAL_COMPLETO.md)
- [Manual en texto plano](docs/BASIC_MANUAL.TXT)
- [Referencia web](https://www.aquiesta.org/esbasic/referencia.html)
- [IDE WebAssembly](https://www.aquiesta.org/esbasic/ide.html)
- [Últimas releases](https://github.com/jjuanhdez/esbasic/releases)
- [Changelog](changelog.log)
- [Gramática EBNF](docs/ebnf.md)
- [Tests de regresión](test/)

---

## Características principales

* **Tipos de datos nativos enriquecidos:**
  * Números reales de doble precisión (`Double`), cadenas dinámicas (`String`) y booleanos (`true` / `false`).
  * **Números complejos nativos** (`3 + 4i`, `-2i`) con aritmética estable y funciones trascendentes (`cabs`, `carg`, `conj`, `real`, `imag`, `csqrt`, `cexp`, `clog`, `csin`, `ccos`, `ctan`, etc.).
  * **Números racionales exactos** (`1/3r`, `355/113r`) sobre enteros de 64 bits con simplificación irreducible automática y aproximación por fracciones continuas (`rat(x)`).
* **Estructuras de datos modernas:**
  * **Arrays dinámicos 1D y 2D** con límites personalizados (`DIM a(-3 TO 3)`), listas dinámicas (`DIM lista()`), operaciones funcionales (`PUSH`, `POP`, `INSERT`, `DELETE`, `SORT`, `REVERSE`, `FIND`, `EMPTY`, `JOIN$`, `SPLIT`) y bucles `FOR IN` (`FOR item IN lista()`).
  * **Diccionarios asociativos clave-valor** (`DICT`, `DSET`, `DGET`, `DGET$`, `KEYEXISTS`, `KEYREMOVE`, `DCLEAR`, `DLEN`, `DKEYS`).
  * **Registros definidos por el usuario (`TYPE ... END TYPE`)** y arrays de estructuras.
* **Álgebra matricial integrada:**
  * Operaciones completas sobre matrices 2D y vectores 1D: creación (`MXDIM`, `MXZEROS`, `MXONES`, `MXID`, `MXLINSPACE`, `MXVANDER`), forma (`MXRESHAPE`, `MXOUTER`, `MXTRANS`), aritmética (`MXADD`, `MXSUB`, `MXPROD`, `MXPOW`, `MXINV`, `MXSOLVE`), descomposiciones y espectro (`MXLU`, `MXQR`, `MXCHOLESKY`, `MXJACOBI`) y salida formateada (`MAT PRINT`, `MXPRINT`).
  * `MXINV` y `MXSOLVE` devuelven `0` ante matrices singulares o sistemas inconsistentes, sin abortar el programa.
* **Programación estructurada y modular:**
  * Subrutinas y funciones con variables locales (`LOCAL`), parámetros `BYVAL` y `BYREF`, recursividad e inclusión de ficheros (`IMPORT "modulo.ebs"`).
  * Control de flujo completo: `IF / ELSEIF / ELSE / END IF`, `SELECT CASE`, `FOR / NEXT`, `FOR IN`, `WHILE / WEND`, `DO [WHILE|UNTIL] / LOOP [WHILE|UNTIL]`, `BREAK` y `CONTINUE`.
* **Programación funcional y operaciones de bits:**
  * Referencias a funciones (`@func`), funciones anónimas (`LAMBDA`), orden superior (`MAP`, `FILTER`, `REDUCE`, `CALLFUNC`) y operadores bit a bit de 64 bits (`SHL`, `SHR`, `BAND`, `BOR`, `BXOR`, `BNOT`).
* **Entrada/Salida de ficheros y consola:**
  * Lectura y escritura secuencial y binaria en disco (`OPEN`, `CLOSE`, `PRINT #`, `INPUT #`, `LINE INPUT #`, `PUT #`, `GET #`, `SEEK #`, `EOF`, `LOF`, `TELL`, `FREEFILE`, `FILEEXISTS`, `KILL`, `NAME`).
  * Consola con resaltado automático de tipos, control de color (`COLOR`), posicionamiento (`LOCATE`) y audio (`BEEP`, `SOUND`, `PLAY`, `PLAYSOUND`).
* **Multiplataforma y WebAssembly:**
  * Compila de forma nativa o cruzada con **FreeBASIC** en **Windows (x86, x64 y ARM64)**, **macOS (Universal Intel + Apple Silicon)**, **Linux (x86_64, ARM y RISC-V 64)**, **FreeBSD**, **Haiku OS**, **MS-DOS / FreeDOS**, **AmigaOS 3.x (m68k)**, **MorphOS (PowerPC)**, **RISC OS (ARM)** y en navegador web mediante **Emscripten (WASM)**.
* **Generación de ejecutables autónomos (`--bind`) y argumentos CLI:**
  * Empaqueta cualquier proyecto `.ebs` (resolviendo automáticamente todos sus `IMPORT`) dentro de un único ejecutable binario independiente (`esbasic --bind programa.ebs salida.exe`) sin dependencias externas.
  * Acceso transparente a los argumentos de línea de comandos mediante `argc`, `argv$(n)` y `command$`, tanto en modo intérprete como en ejecutables compilados.

```basic
print "Argumentos recibidos: "; argc
if argc >= 1 then
    print "Primer argumento: "; argv$(1)
    print "Linea completa: "; command$
end if
```

---

## Estructura del código, Etiquetas y Números de línea

es>BASIC permite programar de forma estructurada (sin números de línea) o al estilo clásico de Tiny BASIC / GW-BASIC (con números de línea), e incluso combinar ambos en el mismo programa:

* **Etiquetas:** Identificador seguido de `:` al inicio de línea (`inicio:`).
* **Números de línea:** Entero al inicio de línea (`10`, `20`, `100`...).
* **Múltiples sentencias por línea:** Separadas mediante dos puntos `:` (`10 x = 1 : print x : goto 10`).
* **Comentarios:** Todo el texto que sigue a una comilla simple (`'`) hasta el final de la línea es ignorado.
* **Inclusión de librerías (`import`):** Permite dividir programas grandes en varios archivos `.ebs` / `.bi` mediante `import "ruta/libreria.ebs"`. Las rutas relativas se resuelven respecto al archivo que realiza la llamada y se evita automáticamente la inclusión duplicada o circular.

```basic
10 x = 0 : print "Iniciando..."
bucle:
x = x + 1 : print "Paso: "; x
if x < 3 then goto bucle
```

---

## Tipos de datos y Variables

es>BASIC utiliza tipado estático por sufijo en el nombre de la variable:

* **Numérico (sin sufijo):** Almacena números enteros y decimales de punto flotante (`Double`). Valor inicial por defecto: `0`.
  ```basic
  x = 10
  pi = 3.14159
  ```
* **Cadena (sufijo `$`):** Almacena texto entre comillas dobles. Valor inicial por defecto: `""`.
  ```basic
  nombre$ = "juan"
  mensaje$ = "hola mundo"
  ```
  *(Intentar asignar un texto a una variable numérica o un número a una variable `$` genera un error `Type mismatch`).*

* **Booleano (`true` / `false`):** Literales lógicos nativos que se imprimen como `true` o `false`, pero mantienen compatibilidad numérica (`1` y `0`) en expresiones aritméticas (`true + 4` = `5`).
  ```basic
  activo = true
  print activo              ' imprime: true
  print (true xor false)    ' imprime: true
  ```
* **Racional (sufijo `r` o `rat(p, q)`):** Almacena fracciones exactas p/q sobre enteros de 64 bits (`LongInt`) con simplificación automática mediante el máximo común divisor (MCD). Evita errores de redondeo de punto flotante (`0.1r + 0.2r = 0.3r` es `true`) y permite aproximar decimales o constantes irracionales mediante fracciones continuas (`rat(pi)`).
  ```basic
  a = 1/3r
  b = rat(1, 6)
  print a + b          ' imprime: 1/2
  print rat(pi)        ' imprime: 817696623/260280919
  ```
* **Complejo (sufijo `i` / `j` o `complex(re, im)`):** Almacena números complejos de la forma a + bi en doble precisión. Se muestran formateados como `3 + 4i` y operan de forma natural con `+`, `-`, `*`, `/`, `^`, `=` y `<>` (incluso mezclados con reales).
  ```basic
  z1 = 3 + 4i
  z2 = complex(1, -2)
  print z1 * z2             ' imprime: 11 - 2i
  print cexp(1i * pi) + 1   ' identidad de Euler -> 0
  ```

### Constantes predefinidas
es>BASIC incluye constantes matemáticas y físicas de solo lectura (no pueden reasignarse):

| Constante | Valor aproximado        | Descripción |
| :---      | :---                    | :--- |
| `pi`      | `3.141592653589793`     | Razón entre la circunferencia y su diámetro |
| `tau`     | `6.283185307179586`     | Circunferencia completa en radianes (2pi) |
| `euler`   | `2.718281828459045`     | Número de Euler, base de los logaritmos naturales |
| `epsilon` | `2.220446049250313e-16` | Épsilon de máquina para coma flotante `Double` (IEEE 754) |
| `phi`     | `1.618033988749895`     | Razón áurea |
| `sqrt2`   | `1.414213562373095`     | Raíz cuadrada de 2 |
| `ln2`     | `0.693147180559945`     | Logaritmo natural de 2 |
| `ln10`    | `2.302585092994046`     | Logaritmo natural de 10 |
| `clight`  | `299792458`             | Velocidad de la luz en el vacío (m/s) |
| `gearth`  | `9.80665`               | Aceleración estándar de la gravedad (m/s²) |
| `null`    | `0` / `""`              | Valor nulo o vacío |
| `inf`     | `inf`                   | Infinito positivo en coma flotante IEEE 754 |
| `nan`     | `nan`                   | Valor no numérico (*Not a Number*) IEEE 754 |

```basic
print "area circulo (r=5): "; (pi * 5 ^ 2)
print "numero e: "; euler
```

#### Secuencias de escape en cadenas
Dentro de literales de texto entre comillas dobles se admiten las siguientes secuencias de escape (además de `""` para comilla doble):

| Secuencia | Carácter ASCII | Descripción |
| :---      | :---           | :--- |
| `\a`      | `Chr(7)`       | Pitido / Alerta sonora (*Beep*) |
| `\b`      | `Chr(8)`       | Retroceso (*Backspace*) |
| `\f`      | `Chr(12)`      | Salto de página (*Formfeed*) |
| `\n`      | `Chr(10)`      | Salto de línea (*Line Feed*) |
| `\r`      | `Chr(13)`      | Retorno de carro (*Carriage Return*) |
| `\t`      | `Chr(9)`       | Tabulador horizontal |
| `\v`      | `Chr(11)`      | Tabulador vertical |
| `\'`      | `'`            | Comilla simple |
| `\"`      | `"`            | Comilla doble |
| `\\`      | `\`            | Barra invertida literal |
| `\0`      | `Chr(0)`       | Carácter nulo (*NUL*) |

---

## Comandos y Ejemplos

### `print`
Imprime texto, variables, expresiones o líneas en blanco.
* `;` concatena elementos sin espacios.
* `,` avanza el cursor a la siguiente zona de tabulación.
* Si la línea termina en `;` o `,`, no se añade salto de línea al final.
* `tab(n)` mueve el cursor a la columna `n`.
* `spc(n)` / `space(n)` imprime `n` espacios en blanco.
* `color(fg [, bg])` dentro de `print`: cambia el color de texto y fondo en línea en medio de la misma salida (acepta códigos `0`..`15`, cadenas o nombres como `lightgreen`, `yellow`, `blue`).
* `print using formato$; expr1; expr2 ...`: Da formato numérico usando una cadena o variable de plantilla. Marcadores admitidos: `#` (dígito opcional, relleno con espacio), `0` (dígito obligatorio, relleno con cero), `.` (decimal), `,` (miles), `^^^^` (notación científica) y `+`/`-` (signo).
* `mat print M [, formato$]`: Imprime una matriz 2D o vector 1D formateado en cuadrícula alineada, con máscara numérica opcional.
```basic
print
print "hola mundo"
print "x = "; x
print "Estado: "; color(lightgreen); "ACTIVO"; color(white); " (100%)"
print "Juan"; tab(17); 55; space(10); "Salamanca"
print "cargando...";

print using "#,###.##"; 1250.5      ' 1,250.50
print using "0.000"; 45.8           ' 45.800
print using "##.######^^^^"; 0.0000123456   ' 1.2e-005

mat print A, "0.000"
```

### `input`
Lee una o varias variables desde teclado. Admite `;` opcional tras `input` (mantiene el cursor en la misma línea) y un texto de aviso (`prompt`) opcional seguido de `;` (muestra `? `) o `,` (sin `? `).
```basic
input nombre$
input "introduce tu edad: ", edad
input "dime tu nombre"; usuario$
input "dos numeros separados por coma: ", a, b
input ; "sin salto de linea: ", dato$
```

### Asignación (`let`), incremento/decremento (`++`, `--`) y operadores compuestos
* `let` asigna valores a variables escalares o elementos de arrays (la palabra `let` es opcional).
* `++` y `--` incrementan o decrementan en `1` una variable numérica o elemento de array (también disponibles como comandos `inc x [, paso]` y `dec x [, paso]`).
* **Asignación compuesta:** `+=`, `-=`, `*=`, `/=`, `\=`, `^=` para números y `&=` para concatenar cadenas.
* `swap` intercambia el valor de dos variables, dos elementos de array o dos arrays completos del mismo tipo.
```basic
let a = 10
a++                ' a = 11
a += 5             ' a = 16
a *= 2             ' a = 32
inc a, 8           ' a = 40

saludo$ = "Hola"
saludo$ &= " Mundo!"

swap a, b
```

### Arrays (1D y 2D) y Listas Dinámicas

#### Declaración y redimensionado: `dim`, `redim [preserve]`, `ubound`, `lbound` y `erase`
* `dim a(N)` o `dim a(inicio to fin)`: Crea un array 1D indexado de `0` a `N`, o con límites personalizados (incluidos índices negativos como `dim eje(-3 to 3)` o base 1 como `dim mes$(1 to 12)`).
* `dim a()`: Crea una **lista vacía** (`0` elementos, `ubound = -1`) lista para crecer con `push` / `append`.
* `dim a() = {e1, e2, ...}` o `dim a(N) = {e1, e2}`: Inicializa un array 1D con valores iniciales.
* `dim m(filas, cols)` o `dim m(f1 to f2, c1 to c2)`: Crea un array de 2 dimensiones con límites estándar o personalizados.
* `redim [preserve] a(N)`: Redimensiona un array; con `preserve` conserva los datos existentes.
* `ubound(array [, dim])` / `lbound(array [, dim])`: Límites superior e inferior declarados para esa dimensión.
* `erase a, b$`: Libera uno o varios arrays de memoria.
* `split texto$, sep$, destino$()`: Divide `texto$` usando el delimitador `sep$` y almacena cada fragmento en el array de cadenas `destino$` (redimensionándolo automáticamente al tamaño exacto).

#### Operaciones de lista (1D): `push`/`append`, `pop`, `insert`, `delete`, `sort`, `reverse` y `find`
* `push lista, valor` / `append lista, valor`: Añade `valor` al final de la lista 1D.
* `pop lista [, variable]`: Extrae el último elemento (guardándolo opcionalmente en `variable`) y reduce el tamaño.
* `insert lista, indice, valor`: Inserta `valor` en la posición `indice`.
* `delete lista, indice`: Elimina el elemento en la posición `indice`.
* `sort lista` o `sort array(), inicio, fin [, columna]`:
  * Sin rango (`sort lista`), ordena todo el array 1D de forma ascendente.
  * Con rango (`sort array(), i, j`), ordena desde `i` hasta `j`. Si `i > j` (ej. `sort array(), 10, 1`), ordena en **orden descendente**.
  * En arrays 2D (`sort matriz(), filaIni, filaFin, colClave`), ordena las filas completas según la columna clave indicada.
* `reverse lista`: Invierte el orden posicional actual de una lista 1D.
* `find(lista, valor)`: Función que devuelve el índice de `valor` en `lista`, o `-1` si no existe.

```basic
' Crear dinámica 1D vacía e ir añadiendo elementos
dim cola$()
push cola$, "Juan"
push cola$, "Rosario"
insert cola$, 1, "Lucia"

sort cola$
print "Posicion de Rosario: "; find(cola$, "Rosario")

' Redimensionar conservando contenido
dim nums() = {10, 20}
redim preserve nums(4)
nums(2) = 30

' Ordenación descendente y por columna clave en 2D
dim registro$(3, 2)
registro$(1, 1) = "Tom Maloney" : registro$(1, 2) = "1993-01-09"
registro$(2, 1) = "Mary Burns"  : registro$(2, 2) = "1993-01-10"
registro$(3, 1) = "Ed Dole"     : registro$(3, 2) = "1993-01-08"

sort registro$(), 1, 3, 2   ' ordena filas por fecha (columna 2)
sort registro$(), 3, 1, 1   ' ordena filas por nombre descendente (columna 1)

' Dividir texto en array con SPLIT
split "Madrid,Barcelona,Valencia", ",", ciudades$()
for c$ in ciudades$
    print c$
next
```

### Control de pantalla, colores, sonido y memoria: `cls`, `clear`, `color`, `locate`, `inverse`, `normal`, `alert`, `beep`, `sound`, `play`, `nop`
* `cls`: Limpia la pantalla.
* `clear`: Elimina todas las variables y arrays en memoria.
* `color fg [, bg]`: Cambia el color de primer plano y fondo de la consola (acepta códigos numéricos `0`..`15` o nombres como `yellow`, `blue`, `"white"`, `"black"`).
* `locate fila, col` / `at(fila, col)`: Posiciona el cursor de texto en las coordenadas indicadas (base 1).
* `inverse` / `normal`: Activa vídeo inverso (texto negro sobre fondo blanco) o restaura el modo normal.
* `beep` / `bell`: Emite un pitido estándar del sistema.
* `sound frecuencia_hz, duracion_ms`: Emite un tono de la frecuencia (Hz) y duración (ms) indicadas.
* `play mml$ [, "async"]`: Reproductor MML (Music Macro Language) con notas A-G, octavas O0-O6, tempo T, duración L, silencios P/R y modo asíncrono.
* `playsound archivo$ [, modo$]`: Reproduce WAV/MP3 en Windows, Linux, macOS y BSD (`"sync"`, `"async"` o `"loop"`).
* `alert expr`: Emite un pitido, muestra un recuadro destacado en vídeo inverso con el mensaje y espera a pulsar una tecla.
* `nop`: No realiza ninguna operación (*No Operation*); útil como marcador de posición en ramas o bucles vacíos.

```basic
cls
color yellow, blue
locate 2, 10
print " === PANEL INTERACTIVO ES>BASIC === "
color white, black
print

inverse
print " modo inverso "
normal

sound 440, 150
sound 554, 150
sound 659, 300
beep

play "T140 O4 L8 C D E G4", "async"
play ""                    ' detiene la reproducción MML asíncrona

playsound "musica.mp3", "async"
alert "Reproduciendo audio en segundo plano"
playsound ""

alert "Proceso finalizado correctamente"
```

### `sleep` / `wait` / `pause`
Pausa la ejecución. Sin argumentos espera a pulsar una tecla; con un argumento numérico espera los milisegundos indicados.

```basic
sleep 500   ' pausa de medio segundo
pause 1000  ' pausa de un segundo
wait        ' espera pulsación de tecla
```

### Saltos, Subrutinas y Terminación: `goto`, `gosub`, `return`, `end`, `stop` y `system`
* `gosub etiqueta` / `return`: Salta a una subrutina y regresa a la instrucción siguiente.
* `end`: Finaliza la ejecución del programa de forma limpia.
* `stop`: Detiene la ejecución mostrando la sentencia donde se produjo la interrupción (útil para depuración).
* `system [codigo]`: Cierra inmediatamente el intérprete devolviendo al sistema operativo el código de salida indicado (`0` por defecto).

```basic
gosub saludo
goto fin

saludo:
print "hola desde subrutina"
return

fin:
end
```

### Condicionales: `if ... then ... elseif ... else ... end if`
Soporta sentencias directas en una línea (incluso varias separadas por `:`), saltos a etiquetas o números de línea, y bloques multilínea:

```basic
' 1. Sentencia(s) directa(s) en una línea
if x = 10 then print "vale diez" : y = 20
if edad >= 18 then print "adulto" else print "menor"

' 2. Salto a etiqueta o número de línea
if a = b then iguales
if d < 1 then goto 10

' 3. Bloque multilínea
if nota >= 9 then
    inverse
    print "sobresaliente"
    normal
elseif nota >= 5 then
    print "aprobado"
else
    print "suspenso"
end if
```

### Selección múltiple: `select case ... case ... case else ... end select`
Evalúa una expresión numérica o de cadena y ejecuta el bloque `case` coincidente. Soporta valores individuales o listas separadas por comas, rangos inclusivos (`to`), comparaciones relacionales (`is <`, `is >=`, `is <>`, etc.) y rama por defecto (`case else`):

```basic
input "Introduce una nota (0-10): ", nota

select case nota
    case 9, 10
        color lightgreen
        print "Sobresaliente"
    case 7 to 8.99
        color lightcyan
        print "Notable"
    case 5 to 6.99
        color yellow
        print "Aprobado"
    case is < 0, is > 10
        color lightred
        print "Nota fuera de rango"
    case else
        color lightred
        print "Suspenso"
end select
color white, black
```

### Bucles: `for ... next`, `for ... in`, `while ... wend`, `do ... loop`, `break` y `continue`
* `for i = inicio to fin [step paso] ... next`: Bucle numérico con contador.
* `for item in array ... next`: Recorre todos los elementos de un array 1D.
* `while condicion ... wend`: Bucle condicional con evaluación al inicio.
* `do [while | until condicion] ... loop [while | until condicion]`: Bucle flexible con condición al inicio, al final (se ejecuta al menos una vez) o sin condición (bucle infinito controlado por `break`).
* `break [n]`: Sale inmediatamente del bucle actual (o de `n` bucles anidados si se indica `n`).
* `continue [n]` / `cycle [n]`: Salta inmediatamente a la siguiente iteración del bucle actual (o del n-ésimo bucle exterior).

```basic
' Saltar números pares con CONTINUE
for i = 1 to 6
    if i mod 2 = 0 then continue
    print "Impar: "; i
next

' Recorrer array con FOR ... IN
dim colores$() = {"rojo", "verde", "azul"}
for c$ in colores$
    print c$
next

' Bucle DO ... LOOP UNTIL (garantiza al menos una ejecución)
intentos = 0
do
    intentos = intentos + 1
    print "Intento #"; intentos
loop until intentos >= 3

' Bucle DO ... LOOP con salida mediante BREAK 2 desde bucles anidados
for i = 1 to 10
    do
        if i * 2 > 10 then break 2
        i = i + 1
    loop
next
```

### Diccionarios clave-valor (`dict`, `dset`, `keyremove`, `dclear`, `dkeys`)
Permite almacenar y consultar pares clave-valor de cualquier tipo (cadenas, números, booleanos, complejos y racionales exactos):
* `dict d`: Crea un diccionario vacío llamado `d`.
* `dset d, clave$, valor`: Inserta o actualiza `clave$` con `valor`.
* `dget$(d, clave$ [, defecto$])` / `dget(d, clave$ [, defecto])`: Recupera el valor como cadena o número (devolviendo el valor por defecto opcional si la clave no existe).
* `keyexists(d, clave$)` / `dhas(d, clave$)`: Devuelve `true` si la clave existe.
* `keyremove d, clave$` / `ddel d, clave$`: Elimina la clave indicada.
* `dlen(d)`: Número de elementos almacenados en el diccionario.
* `dclear d`: Vacía todas las entradas del diccionario.
* `dkeys d, arr$()`: Extrae todas las claves en un array 1D de cadenas.

```basic
dict usuario
dset usuario, "nombre", "Elena"
dset usuario, "edad", 29
dset usuario, "ratio", 3/4r

if keyexists(usuario, "edad") then
    print dget$(usuario, "nombre"); " -> "; dget(usuario, "edad")
end if
```

### Entrada/Salida y gestión de ficheros (`open`, `print #`, `input #`, `line input #`, `seek`, `close`, `name`, `kill`)
Soporta hasta 32 canales simultáneos (`#1`..`#32`) en modos secuencial y binario:
* `freefile`: Devuelve el primer número de canal libre disponible (`1`..`32`).
* `open archivo$ for input|output|append|binary as #n`: Abre un archivo para lectura (`input`), escritura nueva (`output`), adición al final (`append`) o acceso aleatorio/binario (`binary`).
* `print #n, expr...`: Escribe datos en el canal `#n` (soporta `;`, `,` y `using`).
* `input #n, var1, var2...`: Lee valores separados por comas o saltos de línea.
* `line input #n, var$`: Lee una línea completa de texto hasta el salto de línea.
* `eof(n)`: Devuelve `true` cuando el canal `#n` alcanza el final del archivo.
* `lof(n)`: Devuelve el tamaño total en bytes del archivo abierto en `#n`.
* `tell(n)` / `loc(n)` / `seek(n)`: Devuelve la posición actual en bytes del puntero de lectura/escritura.
* `seek #n, pos`: Mueve el puntero del canal `#n` al byte `pos` (base 1).
* `close [#n [, #m ...]]`: Cierra los canales indicados (o todos los abiertos si se omite `#n`).
* `fileexists(archivo$)`: Devuelve `true` si el archivo existe en disco.
* `name viejo$ as nuevo$`: Renombra o mueve un archivo en disco.
* `kill archivo$`: Elimina un archivo del disco.

```basic
ch = freefile
open "datos.txt" for output as #ch
print #ch, "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
close #ch

open "datos.txt" for input as #ch
print "Tamano: "; lof(ch); " bytes"
seek #ch, 11
line input #ch, resto$
print "Desde byte 11: "; resto$
close #ch

name "datos.txt" as "datos_old.txt"
kill "datos_old.txt"
```

### Bloques de datos estáticos (`data`, `read`, `restore`)
Permite incrustar tablas de valores constantes dentro del programa y leerlas secuencialmente hacia variables escalares o arrays 1D/2D:
* `data v1, v2, ...`: Define una lista de valores constantes (números, cadenas, booleanos, racionales `a/br` o complejos `a+bi`). Puede colocarse en cualquier parte del programa.
* `read var1, arr(i), ...`: Lee los siguientes valores pendientes desde el puntero interno de `DATA` y los asigna respetando su tipo.
* `restore [etiqueta | linea]`: Reinicia el puntero de lectura al primer `DATA` del programa, o al primer `DATA` situado tras la etiqueta o número de línea indicado.

```basic
dim primos(4)
for i = 0 to 4 : read primos(i) : next

restore constantes
read nombre$, aprox, exacto, z
print nombre$; ": "; aprox; " | "; exacto; " | "; z
end

data 2, 3, 5, 7, 11
constantes:
data "PI", 3.14159, 355/113r, 1+2i
```

### Mutación directa de subcadenas (`left$`, `mid$`, `right$`)
Permite reemplazar caracteres dentro de una variable de cadena existente sin reconstruirla manualmente:
* `left$(var$, n) = texto$`: Sustituye los primeros `n` caracteres de `var$`.
* `mid$(var$, inicio [, longitud]) = texto$`: Sustituye caracteres en `var$` a partir de `inicio` (base 1).
* `right$(var$, n) = texto$`: Sustituye los últimos `n` caracteres de `var$`.

```basic
frase$ = "Hola Mundo"
left$(frase$, 4)  = "Adio"
right$(frase$, 5) = "Tierra"
print frase$   ' imprime: Adio Tierra
```

### Estructuras / Registros personalizados (`type ... end type`)
Permite definir tipos de datos compuestos con múltiples campos numéricos o de cadena, instanciar variables escalares o arrays de estructuras, acceder mediante punto (`.`) y copiar registros completos (`p2 = p1`):

```basic
type Punto
    nombre$
    x
    y
end type

dim p1 as Punto
p1.nombre$ = "Origen" : p1.x = 10 : p1.y = 25

dim p2 as Punto
p2 = p1
p2.x += 5

dim ruta(1) as Punto
ruta(0).nombre$ = "A" : ruta(0).x = 0 : ruta(0).y = 0
```

### Subrutinas y Funciones con ámbito `local` (`sub`, `function`, `local`)
Soporta programación modular y recursividad (simple, múltiple y mutua) mediante aislamiento de variables locales por marco de pila, paso de estructuras `TYPE`, salida anticipada (`exit sub` / `exit function`) y retorno estilo BASIC (`nombreFunc = valor`):
Por seguridad estructural, GOTO, GOSUB, etiquetas y números de línea están bloqueados dentro de SUB y FUNCTION.

```basic
sub saludar(persona$, veces)
    local i
    for i = 1 to veces
        print i; ": Hola, "; persona$
    next
end sub

function factorial(n)
    local ant
    if n <= 1 then
        factorial = 1
        exit function
    end if
    ant = factorial(n - 1)
    factorial = n * ant
end function

saludar "Mundo", 3
print "10! = "; factorial(10)
```

### Arrays de Complejos y Racionales Exactos (`AS COMPLEX`, `AS RATIONAL`)
Permite crear vectores y matrices 1D/2D tipados de números complejos o racionales exactos, o inferir su tipo directamente mediante inicializadores `{...}`, con soporte completo para `REDIM PRESERVE`, `PUSH`, `POP`, `SHIFT`, `UNSHIFT` y bucles `FOR ... IN`:

```basic
dim z(1) as complex
z(0) = 3 + 4i
z(1) = rect(2, pi / 2)
redim preserve z(2)
z(2) = z(0) + z(1)

dim q() = {1/3r, 1/6r}
push q(), 1/2r
for frac in q()
    print frac; " ";
next
```

### Operaciones de Cola FIFO y Conjuntos (`unshift`, `shift`, `unique`, `count`)
Amplía las listas dinámicas 1D con inserción y extracción por el inicio, filtrado de duplicados conservando el orden y conteo de apariciones:
* `unshift lista, valor`: Inserta `valor` al principio de una lista 1D.
* `shift lista [, variable]`: Extrae el primer elemento de una lista 1D.
* `unique origen(), destino()`: Copia en `destino()` los elementos únicos de `origen()`.
* `count(array, valor)`: Devuelve el número de veces que aparece `valor` en `array` (1D o 2D).

```basic
dim cola$() = {"B", "C"}
unshift cola$(), "A"
push cola$(), "D"
shift cola$(), primero$     ' primero$ = "A", cola$ = {"B", "C", "D"}

dim datos() = {10, 20, 10, 30, 10}
unique datos(), unicos()    ' {10, 20, 30}
print "Apariciones de 10: "; count(datos(), 10)
```

### Operadores y Funciones a Nivel de Bits (`shl`, `shr`, `band`, `bor`, `bxor`, `bnot`)
Permite manipular enteros de 64 bits (`LongInt`) a nivel de bit mediante operadores infijos/unarios y funciones de inspección individual (base `0..63`):
* `shl` (`<<`) y `shr` (`>>`): Desplazamiento de bits a izquierda y derecha.
* `band`, `bor`, `bxor` y `bnot`: Operaciones lógicas bit a bit AND, OR, XOR y complemento a uno.
* `bitget(n, pos)`, `bitset(n, pos)`, `bitclear(n, pos)`, `bittoggle(n, pos)` y `popcount(n)`.

```basic
flags = 0
flags = bitset(flags, 0)
flags = bitset(flags, 3)
print "Bits activos: "; popcount(flags); " | Binario: "; bin$(flags, 8)
print "Desplazado (1 << 4): "; (1 << 4)
```

### Programación Funcional y Funciones de Primera Clase (`@func`, `lambda`, `callfunc`, `map`, `filter`, `reduce`)
Permite tratar funciones como valores almacenables en variables o pasables como argumentos, crear funciones anónimas en línea y transformar colecciones 1D:
* `@nombre`: Obtiene una referencia funcional a cualquier `FUNCTION` definida por el usuario o función integrada (`@sin`, `@sqr`, `@cabs`, etc.).
* `lambda(p1, p2, ...) -> expr`: Define una función anónima en línea.
* `callfunc(fn, arg1, arg2, ...)`: Invoca dinámicamente una referencia funcional o `LAMBDA`.
* `map origen(), fn, destino()`: Aplica `fn` a cada elemento de `origen()` y guarda el resultado en `destino()`.
* `filter origen(), pred_fn, destino()`: Conserva en `destino()` los elementos donde `pred_fn(x)` es verdadero.
* `reduce(origen(), fn [, inicial])`: Reduce `origen()` a un único valor acumulado aplicando `fn(acum, elem)`.

```basic
function doble(x)
    return x * 2
end function

f = @doble
print callfunc(f, 21)       ' -> 42

dim nums() = {1, 2, 3, 4, 5, 6}
map nums(), lambda(x) -> x * x, cuadrados()
filter cuadrados(), lambda(v) -> v > 10, mayores()
suma = reduce(mayores(), lambda(acc, v) -> acc + v, 0)
print "Suma > 10: "; suma   ' -> 77
```

### Comandos del sistema y variables de entorno (`SHELL`, `EXEC$`, `ENVIRON`)
* `shell comando$`: Ejecuta un comando del sistema operativo (también utilizable como función `codigo = shell(cmd$)`).
* `exec$(comando$)`: Ejecuta un comando del sistema y devuelve su salida estándar (`stdout`) como cadena (vía tuberías en sistemas modernos y redirección temporal en MS-DOS, AmigaOS, MorphOS y RISC OS).
* `environ "CLAVE=VALOR"` / `environ$(clave$)`: Define o consulta variables de entorno del proceso actual.

---

## Operadores y Precedencia

De mayor a menor prioridad de evaluación:

| Nivel | Operadores | Descripción |
| :--- | :---        | :--- |
|   1  | `()`        | Paréntesis |
|   2  | `-` `bnot`  | Negación aritmética unaria y complemento a uno |
|   3  | `^` `**`    | Potencia (asociativa por la derecha: `2 ^ 3 ^ 2` = `512`) |
|   4  | `*` `/`     | Multiplicación y división en coma flotante |
|   5  | `\` `div` `mod` `%` | División entera y resto (módulo) entero |
|   6  | `+` `-` `shl` `shr` `&` | Suma, resta, desplazamientos de bits y concatenación de cadenas |
|   7  | `=` `<` `>` `<=` `>=` `<>` | Comparación relacional (`1` = verdadero, `0` = falso) |
|   8  | `band`      | AND bit a bit |
|   9  | `bxor`      | XOR bit a bit |
|  10  | `bor`       | OR bit a bit |
|  11  | `not`       | Negación lógica |
|  12  | `and`       | Conjunción lógica |
|  13  | `xor`       | Disyunción exclusiva lógica |
|  14  | `or`        | Disyunción inclusiva lógica |

---

## Funciones integradas

### Cadenas, búsqueda y conversión
* `len(s$)`: Longitud (número de caracteres) de `s$`.
* `empty(x)`: Devuelve `true` si la cadena es `""`, el número es `0` o el array está vacío.
* `left$(s$, n)`: Primeros `n` caracteres de `s$`.
* `right$(s$, n)`: Últimos `n` caracteres de `s$`.
* `mid$(s$, inicio [, longitud])`: Subcadena desde `inicio` (base 1).
* `instr([inicio,] s$, sub$)`: Posición (base 1) de la primera aparición de `sub$` dentro de `s$` (o `0` si no existe).
* `rinstr(s$, sub$ [, inicio])` / `instrrev(...)`: Posición (base 1) de la última aparición de `sub$` buscando desde la derecha.
* `ucase$(s$)`, `lcase$(s$)`: Convierte `s$` a mayúsculas o minúsculas.
* `trim$(s$)`, `ltrim$(s$)`, `rtrim$(s$)`: Elimina espacios en blanco a ambos lados, a la izquierda o a la derecha.
* `chr$(codigo)`: Carácter correspondiente al código ASCII (`0`..`255`).
* `asc(s$)`: Código ASCII del primer carácter de `s$`.
* `val(s$)` / `cnum(s$)`: Convierte una cadena de texto a número.
* `str$(n)`: Convierte un número a cadena de texto.
* `word$(s$, n [, sep$])` / `token$(s$, n [, sep$])`: Extrae la `n`-ésima palabra o fragmento (base 1) separado por `sep$` (`" "` por defecto).
* `replace$(s$, buscar$, nuevo$)`: Sustituye todas las apariciones de `buscar$` dentro de `s$` por `nuevo$`.
* `slice$(s$, inicio [, fin])`: Extrae la subcadena desde `inicio` hasta `fin` (base 1; `fin` inclusivo y admite índices negativos desde el final). `slice$("es>BASIC", 4, -1)` devuelve `"BASIC"`.
* `join$(array [, sep$])`: Une todos los elementos de un array 1D en una única cadena separados por `sep$` (inverso de `split`).
* `format$(valor, plantilla$)`: Formatea un número según `plantilla$` con los marcadores `#` (dígito opcional), `0` (dígito obligatorio), `.` (decimal), `,` (miles) y `^^^^` (notación científica).
* `string$(n, s$ | ascii)`: Repite el patrón completo `s$` (o el carácter del código `ascii`) `n` veces. `string$(4, "ab")` devuelve `"abababab"`.
* `space$(n)` / `spc$(n)`: Devuelve una cadena formada por `n` espacios en blanco.

### Fecha y hora
* `date$` / `date$()`: Devuelve la fecha actual del sistema (`MM-DD-YYYY`).
* `time$` / `time$()`: Devuelve la hora actual del sistema (`HH:MM:SS`).
* `timer` / `timer()`: Devuelve los segundos transcurridos desde medianoche con precisión de milisegundos.

### Conversión de bases numéricas
* `bin$(n [, digitos])` / `bin(...)`: Devuelve la representación binaria de `n` como cadena.
* `hex$(n [, digitos])` / `hex(...)`: Devuelve la representación hexadecimal de `n` como cadena.
* `oct$(n [, digitos])` / `oct(...)`: Devuelve la representación octal de `n` como cadena.
* `base$(n, base [, min_digitos])`: Convierte `n` a cualquier base numérica entre `2` y `36` como cadena.

### Matemáticas, redondeo y trigonometría
* `sqr(x)` / `sqrt(x)`: Raíz cuadrada de `x` (`x >= 0`).
* `abs(x)`: Valor absoluto de `x`.
* `sgn(x)`: Signo de `x` (`-1`, `0` o `1`).
* `int(x)` / `floor(x)`: Redondeo hacia abajo al entero inferior o igual a `x`.
* `ceil(x)`: Redondeo hacia arriba al entero superior o igual a `x`.
* `fix(x)`: Trunca la parte decimal hacia cero (`fix(-3.9)` = `-3`).
* `frac(x)`: Parte fraccionaria de `x` con su signo (`frac(-3.75)` = `-0.75`).
* `round(x [, decimales])`: Redondea `x` al entero más cercano o a `decimales` cifras.
* `remainder(a, b)`: Resto en coma flotante de dividir `a` entre `b`.
* `min(a, b [, ...])`, `max(a, b [, ...])`: Mínimo o máximo de los valores indicados (o de un array numérico).
* `rnd` / `rnd([n])`: Número aleatorio decimal en el intervalo `[0, 1)`.
* `isnan(x)`, `isinf(x)`: Devuelve `true` si `x` es `NaN` o infinito (`±inf`), o `false` en caso contrario.
* `sin(x)`, `cos(x)`, `tan(x)`: Seno, coseno y tangente (`x` en radianes).
* `asin(x)`, `acos(x)`, `atn(x)` / `atan(x)`: Arcoseno, arcocoseno y arcotangente.
* `atan2(y, x)`: Arcotangente de `y / x` teniendo en cuenta el cuadrante.
* `sinh(x)`, `cosh(x)`, `tanh(x)`: Seno, coseno y tangente hiperbólicos.
* `log(x [, base])` / `ln(x [, base])`: Logaritmo natural (base e) si se omite `base`, o logaritmo en base `base` (`x > 0`).
* `log10(x)`: Logaritmo decimal (base 10) para `x > 0`.
* `exp(x)`: Función exponencial e^x.

### Operaciones a nivel de bits (Bitwise 64-bit)
* `bitget(n, pos)`: Devuelve `1` si el bit `pos` (`0..63`) está activo en `n`, o `0` en caso contrario.
* `bitset(n, pos)`: Devuelve `n` con el bit `pos` activado a `1`.
* `bitclear(n, pos)`: Devuelve `n` con el bit `pos` puesto a `0`.
* `bittoggle(n, pos)`: Devuelve `n` con el bit `pos` invertido.
* `popcount(n)`: Devuelve el número total de bits a `1` (peso de Hamming) en `n`.

### Arrays, listas y diccionarios
* `ubound(array [, dim])`: Límite superior del array (`-1` si la lista está vacía).
* `lbound(array [, dim])`: Límite inferior del array (`0` por defecto).
* `find(array, valor)`: Índice de la primera aparición de `valor` en `array` (o `-1` si no está).
* `count(array, valor)`: Número de apariciones de `valor` dentro de `array` (1D o 2D).
* `sum(array)` / `sum(v1, v2, ...)`: Suma de todos los elementos de un array numérico o de los argumentos indicados.
* `avg(array)` / `avg(v1, v2, ...)`: Media aritmética de todos los elementos de un array numérico o de los argumentos indicados.
* `dget$(d, clave$ [, def$])` / `dget(d, clave$ [, def])`: Recupera el valor asociado a `clave$` en el diccionario `d`.
* `keyexists(d, clave$)` / `dhas(d, clave$)`: Comprueba si `clave$` existe en `d`.
* `dlen(d)`: Número de pares clave-valor almacenados en `d`.
* `dvals d, arr()` / `dvals$ d, arr$()`: Extrae todos los valores del diccionario `d` en un array 1D numérico o de cadenas.
* `dmerge dst, src`: Fusiona todas las entradas del diccionario `src` dentro de `dst`.

### Programación funcional y operador ternario
* `@func`: Devuelve una referencia funcional a una `FUNCTION` de usuario o función integrada.
* `lambda(p1, p2, ...) -> expr`: Crea una función anónima en línea.
* `callfunc(fn, arg1, arg2, ...)`: Invoca dinámicamente una referencia funcional o `LAMBDA`.
* `reduce(array, fn [, inicial])`: Reduce un array 1D a un único valor acumulado aplicando `fn(acum, elem)`.
* `iif(condicion, valor_verdadero, valor_falso)`: Evalúa `condicion` y devuelve únicamente la rama elegida.

### Cálculo matricial
Todas las funciones matriciales operan sobre arrays numéricos 2D (y vectores 1D donde aplica), creándolos o redimensionándolos automáticamente cuando actúan como destino:
* **Creación, forma e inicialización:** `mxdim`, `mxzeros`, `mxones`, `mxid`, `mxrnd`, `mxlinspace`, `mxvander`, `mxcopy`, `mxreshape`, `mxequal`, `mxsym`.
* **Aritmética, vectores y álgebra lineal:** `mxadd`, `mxsub`, `mxscale`, `mxprod`, `mxpow`, `mxouter`, `mxhadamard`, `mxdivel`, `mxpowel`, `mxdot`, `mxcross`, `mxtrans`, `mxinv`, `mxsolve`, `mxdiag`, `mxrow`, `mxcol`, `mxprint` / `mat print`.
* **Descomposiciones y análisis espectral:** `mxlu`, `mxqr`, `mxcholesky`, `mxjacobi`.
* **Propiedades, rango y estadística matricial:** `mxrows`, `mxcols` (`mxcolumns`), `mxorder`, `mxrank`, `mxtrace`, `mxdet`, `mxnorm`, `mxisum`, `mxiprod`, `mxmin`, `mxmax`, `mxmean`.

`mxinv` y `mxsolve` devuelven `0` si la matriz es singular o el sistema es inconsistente, sin abortar el programa.

### Números racionales exactos
* `rat(p, q)` / `rat(x [, tol])`: Crea una fracción exacta p/q simplificada, o aproxima `x` mediante fracciones continuas dentro de la tolerancia `tol` (`1e-12` por defecto).
* `rmod(a, b)`: Calcula el módulo racional exacto (a mod b) mediante aritmética entera pura.
* `num(q)`, `den(q)`: Extraen el numerador y el denominador (siempre positivo) de la fracción `q`.
* `rinv(q)`: Devuelve el inverso multiplicativo (q/p).
* `rabs(q)`: Devuelve el valor absoluto racional (|p/q|).
* `real(q)`: Convierte la fracción exacta a su valor decimal en coma flotante (`Double`).

### Números complejos
* `complex(re, im)`: Crea un número complejo a partir de su parte real e imaginaria.
* `rect(r, phi)`: Crea un número complejo a partir de su módulo `r` y fase `phi` en radianes.
* `real(z)`, `imag(z)`: Extraen la parte real y la parte imaginaria de `z`.
* `cabs(z)`: Módulo o valor absoluto (|z|).
* `carg(z)`: Argumento o ángulo de fase en radianes.
* `conj(z)`: Complejo conjugado (a - bi).
* `cexp(z)`, `clog(z)`, `clog10(z)`: Exponencial compleja, logaritmo natural principal y logaritmo decimal.
* `csqrt(z)`: Raíz cuadrada compleja principal.
* `csin(z)`, `ccos(z)`, `ctan(z)`: Seno, coseno y tangente complejos.
* `csinh(z)`, `ccosh(z)`, `ctanh(z)`: Seno, coseno y tangente hiperbólicos complejos.
* `casin(z)`, `cacos(z)`, `catan(z)`: Arcoseno, arcocoseno y arcotangente complejos.

### Teclado e interacción en consola
* `inkey$` / `inkey$()` / `inkey$(segundos)`: Lee una tecla del búfer sin bloquear la ejecución (o espera hasta `segundos` si se indica tiempo), normalizando teclas especiales (`"up"`, `"down"`, `"left"`, `"right"`, `"enter"`, `"esc"`, `"backspace"`, `"tab"`, `"home"`, `"end"`, `"pgup"`, `"pgdn"`, `"del"`, `"ins"`).

### Línea de comandos y argumentos del sistema
* `argc` / `argc()`: Devuelve el número de argumentos pasados al programa desde la línea de comandos (`0` si no se pasaron argumentos).
* `argv$(n)` / `command$(n)`: Devuelve el argumento en la posición `n` (base `1`, siendo `1` el primer argumento del usuario). Si `n = 0` o se invoca `command$` sin argumentos, devuelve todos los argumentos concatenados por espacios.

```basic
print "Argumentos recibidos: "; argc
if argc >= 1 then
    print "Primer argumento: "; argv$(1)
    print "Linea completa: "; command$
end if
```

---

## Gramática (EBNF)

```ebnf
digit       ::= "0" | "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9"
letter      ::= "a".."z" | "A".."Z"

number      ::= digit {digit} ["." digit {digit}] [("e" | "E") ["+" | "-"] digit {digit}]
complex     ::= number ("i" | "j")
rational    ::= number "r"
string      ::= '"' { any-character-except-quote | '""' | "\" escape } '"'
boolean     ::= "true" | "false"
constant    ::= "pi" | "tau" | "euler" | "epsilon" | "null" | "inf" | "nan"
              | "phi" | "sqrt2" | "ln2" | "ln10" | "c_light" | "g_earth"
identifier  ::= letter { letter | digit | "_" } ["$"]
label       ::= ( letter { letter | digit | "_" } ":" ) | number

factor      ::= number
              | complex
              | rational
              | string
              | boolean
              | constant
              | "@" identifier
              | "lambda" "(" [ identifier { "," identifier } ] ")" "->" expression
              | identifier [ "(" [ expression { "," expression } ] ")" ] [ "." identifier ]
              | ("-" | "+" | "bnot") factor
              | "(" expression ")"

power       ::= factor [ ("^" | "**") power ]
term        ::= power { ("*" | "/") power }
divmodexpr  ::= term { ("\" | "div" | "mod" | "%") term }
sumexpr     ::= divmodexpr { ("+" | "-" | "shl" | "shr" | "&") divmodexpr }
compexpr    ::= sumexpr { ("=" | "<" | ">" | "<=" | ">=" | "<>") sumexpr }
notexpr     ::= "not" notexpr | compexpr
bitandexpr  ::= notexpr { "band" notexpr }
bitxorexpr  ::= bitandexpr { "bxor" bitandexpr }
bitorexpr   ::= bitxorexpr { "bor" bitxorexpr }
andexpr     ::= bitorexpr { "and" bitorexpr }
xorexpr     ::= andexpr { "xor" andexpr }
expression  ::= xorexpr { "or" xorexpr }

print_item  ::= expression | "tab" "(" expression ")" | ("spc" | "space") "(" expression ")" | "color" "(" expression ["," expression] ")"
print_list  ::= print_item { (";" | ",") [print_item] }

init_list   ::= "{" [ expression { "," expression } ] "}"
dim_range   ::= [ expression "to" ] expression
dim_decl    ::= identifier "(" [ dim_range [ "," dim_range ] ] ")" [ "=" init_list ] [ "as" type_name ]
type_name   ::= "integer" | "double" | "single" | "string" | "boolean" | "rational" | "complex" | identifier
lvalue      ::= identifier [ "(" expression [ "," expression ] ")" ] [ "." identifier ]
comp_op     ::= "+=" | "-=" | "*=" | "/=" | "\=" | "^=" | "&="

inline_seq  ::= statement { ":" statement }

case_item   ::= "is" ("=" | "<" | ">" | "<=" | ">=" | "<>") expression
              | expression "to" expression
              | expression

param_decl  ::= [ "byval" | "byref" ] identifier [ "(" ")" ] [ "as" type_name ]
param_list  ::= param_decl { "," param_decl }

statement   ::= "import" string

              | "type" identifier
              | "end" "type"
              | "sub" identifier [ "(" [ param_list ] ")" ]
              | "end" "sub"
              | "function" identifier [ "(" [ param_list ] ")" ] [ "as" type_name ]
              | "end" "function"
              | "local" identifier { "," identifier }
              | "exit" ( "for" | "while" | "do" | "sub" | "function" )

              | "print" [ "#" expression "," ] [ "using" expression (";" | ",") ] [ print_list ]
              | "mat" "print" identifier [ "(" ")" ] [ ("," | ";") expression ]
              | "input" [ "#" expression "," ] [ expression (";" | ",") ] lvalue { "," lvalue }
              | "line" "input" [ "#" expression "," ] [ expression ";" ] identifier
              | ["let"] lvalue "=" expression
              | lvalue comp_op expression

              | lvalue ( "++" | "--" )
              | ( "inc" | "dec" ) lvalue [ "," expression ]

              | "dim" dim_decl { "," dim_decl }
              | "redim" [ "preserve" ] identifier "(" expression [ "," expression ] ")"
              | "erase" identifier { "," identifier }
              | "swap" lvalue "," lvalue
              | "split" identifier [ "(" ")" ] "," expression "," expression

              | ("push" | "append" | "unshift") identifier [ "(" ")" ] "," expression
              | ("pop" | "shift") identifier [ "(" ")" ] [ "," lvalue ]
              | "insert" identifier [ "(" ")" ] "," expression "," expression
              | "delete" identifier [ "(" ")" ] "," expression
              | "sort" identifier [ "(" ")" ] [ "," expression [ "," expression [ "," expression ] ] ]
              | "reverse" identifier [ "(" ")" ]
              | "unique" identifier [ "(" ")" ] "," identifier [ "(" ")" ]

              | "map" identifier [ "(" ")" ] "," expression "," identifier [ "(" ")" ]
              | "filter" identifier [ "(" ")" ] "," expression "," identifier [ "(" ")" ]
              | "reduce" identifier [ "(" ")" ] "," expression "," expression "," lvalue

              | "dict" identifier
              | "dset" identifier "," expression "," expression
              | ("ddel" | "keyremove") identifier "," expression
              | "dclear" identifier
              | ("dkeys" | "dvals" | "dvals$") identifier "," identifier [ "(" ")" ]
              | "dmerge" identifier "," identifier

              | "goto" ( identifier | number )
              | "gosub" ( identifier | number )
              | "return" [ expression ]

              | "if" expression "then" ( identifier | number | inline_seq ) [ "else" inline_seq ]
              | "if" expression "then"
              | "elseif" expression "then"
              | "else"
              | ("end" "if" | "endif")

              | "for" identifier "=" expression "to" expression [ "step" expression ]
              | "for" identifier "in" identifier [ "(" ")" ]
              | "next" [ identifier ]

              | "while" expression
              | "wend"

              | "do" [ ("while" | "until") expression ]
              | "loop" [ ("while" | "until") expression ]

              | "select" [ "case" ] expression
              | "case" ( "else" | case_item { "," case_item } )
              | ( "end" "select" | "endselect" | "endsel" )
              | "color" expression [ "," expression ]

              | "break" [ expression ]
              | ("continue" | "cycle") [ expression ]

              | "data" expression { "," expression }
              | "read" lvalue { "," lvalue }
              | "restore" [ identifier | number ]

              | ("left$" | "right$") "(" identifier "," expression ")" "=" expression
              | "mid$" "(" identifier "," expression [ "," expression ] ")" "=" expression

              | "cls" | "clear" | "inverse" | "normal" | "nop"
              | "alert" [ expression ]
              | ( "locate" | "at" ) ( expression "," expression | "(" expression "," expression ")" )
              | ( "beep" | "bell" )
              | "sound" expression "," expression
              | "play" expression [ "," expression ]
              | "playsound" expression [ "," expression ]

              | "open" expression "for" ("input" | "output" | "append" | "binary") "as" ["#"] expression
              | "close" [ ["#"] expression { "," ["#"] expression } ]
              | "put" ["#"] expression "," [ expression ] "," ( expression | identifier "(" ")" )
              | "get" ["#"] expression "," [ expression ] "," ( lvalue | identifier "(" ")" )
              | "seek" ["#"] expression "," expression
              | "kill" expression
              | "name" expression "as" expression

              | "shell" expression
              | "exec" expression
              | "environ" expression
              | ("sleep" | "wait" | "pause") [ expression ]
              | "stop"
              | "system" [ expression ]
              | "end"

line        ::= [label] [ statement { ":" statement } ]
```

---

## Programa de ejemplo completo

```basic
cls
inverse
print "=== ANALIZADOR Y RANKING ES>BASIC ==="
normal
print "Fecha: "; date$; " | Hora: "; time$
inicio = timer
print
dim tabla$(3, 2)
tabla$(1, 1) = "Carlos" : tabla$(1, 2) = "0085"
tabla$(2, 1) = "Ana"    : tabla$(2, 2) = "0120"
tabla$(3, 1) = "Luis"   : tabla$(3, 2) = "0095"
' Ordenar por puntuación descendente (columna 2, filas 3 a 1)
sort tabla$(), 3, 1, 2
print "RANKING DE PUNTUACION:"
for r = 1 to 3
print r & ". " & tabla$(r, 1), val(tabla$(r, 2)) & " pts"
next
print
transcurrido = round(timer - inicio, 4)
print "Tiempo de ejecucion: " & transcurrido & " s"
alert "Proceso completado"
end
```

---

## Compilación y Arquitectura (FreeBASIC / FreeBASIC-NG)

El código fuente de **es>BASIC** está escrito en dialecto FreeBASIC puro sin dependencias de bibliotecas gráficas propietarias. Se compila con **FreeBASIC (`fbc`)** en las plataformas principales y con **FreeBASIC-NG (`fbc-ng`)** para arquitecturas retro y emergentes (AmigaOS 3.x, MorphOS, RISC OS, RISC-V 64 y Windows ARM64):

### Plataformas soportadas

| Plataforma | Arquitectura | Compilador | Notas |
| :--- | :--- | :--- | :--- |
| **Windows** | `x86_64` / `x86` | FreeBASIC | Ejecutable nativo de consola |
| **Windows ARM64** | `aarch64` | FreeBASIC-NG | Compilación cruzada vía `llvm-mingw` |
| **macOS** | Universal (`x86_64` + `arm64`) | FreeBASIC | Binario Universal2 (Intel y Apple Silicon) |
| **Linux** | `x86_64` | FreeBASIC | Incluye script `install.sh` |
| **Linux RISC-V** | `riscv64` | FreeBASIC-NG | Backend C (`-gen gcc`), modo ANSI puro |
| **FreeBSD** | `x86_64` | FreeBASIC | Incluye script `install.sh` |
| **Haiku OS** | `x86_64` | FreeBASIC | Paquete nativo instalable con `pkgman` |
| **Raspberry Pi OS** | `ARMv6+` / `AArch64` | FreeBASIC | Compatible desde Pi Zero hasta Pi 5 (`install.sh`) |
| **MS-DOS / FreeDOS** | `x86` (32-bit protegido) | FreeBASIC | Incluye extensor `CWSDPMI.EXE` |
| **AmigaOS 3.x** | Motorola m68k (`68020+`) | FreeBASIC-NG | Ejecutable nativo CLI/Shell (`-noixemul`) |
| **MorphOS** | PowerPC (`PPC`) | FreeBASIC-NG | Ejecutable nativo (`-noixemul` / `libnix`) |
| **RISC OS** | ARM (`arm-unknown-riscos`) | FreeBASIC-NG | Carpeta `!esBASIC` (`esBASIC,ff8` + `!Run,feb`) |
| **Web / Navegador** | WebAssembly (`wasm32`) | FreeBASIC + Emscripten | Ejecución directa sin instalación |

### Windows (32 bits, 64 bits y ARM64)
```bash
# 32 bits (FreeBASIC)
fbc -O 2 src/esbasic.bas -x esBASIC.exe

# 64 bits (FreeBASIC, recomendado para matrices y diccionarios grandes)
fbc -O 2 -arch x86_64 src/esbasic.bas -x esBASIC64.exe

# Windows ARM64 (FreeBASIC-NG + llvm-mingw)
fbc-ng -gen gcc -r -target win32 -arch aarch64 src/esbasic.bas
aarch64-w64-mingw32-gcc -O2 src/esbasic.c -L/opt/fbc-ng/lib/freebasic/win32-aarch64 -lfb -lkernel32 -luser32 -lwinmm -o esBASIC_arm64.exe
```

### Linux (x86 / x86_64 y Raspberry Pi ARM)
```bash
# PC Linux (x86_64)
fbc -O 2 src/esbasic.bas -x esbasic

# Raspberry Pi / ARM (requiere backend C de FreeBASIC)
fbc -O 2 -gen gcc src/esbasic.bas -x esbasic
```

### FreeBSD / OpenBSD / NetBSD
```bash
fbc -O 2 -gen gcc src/esbasic.bas -x esbasic
```

### Haiku OS
```bash
fbc -O 2 src/esbasic.bas -x esbasic
```

### macOS (Intel y Apple Silicon M1/M2/M3/M4)
FreeBASIC compila en macOS utilizando el backend C (`-gen gcc`) enlazado con Clang/Xcode Command Line Tools:
```bash
fbc -O 2 -gen gcc src/esbasic.bas -x esbasic
```

### MS-DOS / FreeDOS / DOSBox (32 bits protegido con CWSDPMI)
Compilable de forma cruzada desde Windows/Linux o de forma nativa en DOS con `fbc` para DJGPP:
```bash
fbc -O 2 -target dos src/esbasic.bas -x esbasic.exe
```
> **Notas para DOS / DOSBox:**
> * Requiere el extensor DPMI **`CWSDPMI.EXE`** en el mismo directorio o en el `PATH` si se ejecuta en MS-DOS/FreeDOS puro.
> * En **DOSBox**, se recomienda configurar **`memsize=64`** en `dosbox.conf` y ampliar la pila de DJGPP (`_stklen = 4 * 1024 * 1024` bajo `#Ifdef __FB_DOS__`) para evitar desbordamientos en expresiones profundamente anidadas.
> * Los nombres de archivos cargados o abiertos mediante `OPEN` deben respetar el formato corto **8.3** (salvo que se cargue un controlador LFN como `DOSLFN`).

### Linux RISC-V 64-bit (`riscv64` con FreeBASIC-NG)
Compilable de forma nativa en placas `riscv64` (VisionFive, Milk-V) o mediante compilación cruzada desde Linux/WSL usando **FreeBASIC-NG (`fbc-ng`)**, `gcc-riscv64-linux-gnu` y la librería `libfb.a` compilada con `-DDISABLE_NCURSES` (modo ANSI puro):
```bash
# 1. Transpilar a C desde FreeBASIC-NG
fbc-ng -gen gcc -r -target linux -arch 64 src/esbasic.bas

# 2. Compilar y enlazar con el toolchain cruzado RISC-V
riscv64-linux-gnu-gcc -O2 src/esbasic.c riscv64/main_rv64.c -L/opt/fbc-ng/lib/freebasic/linux-riscv64 -lfb -lm -lpthread -ldl -o esBASIC_riscv64
```

### AmigaOS 3.x (Motorola m68k) y MorphOS (PowerPC) con FreeBASIC-NG
Se compilan de forma cruzada mediante **FreeBASIC-NG (`fbc-ng`)** usando el backend en C (`-r`) y GCC cruzado sin dependencias POSIX (`-noixemul`):
```bash
# AmigaOS 3.x (68020+, soft-float)
fbc-ng -target m68k-amigaos -O 2 -s console -r src/esbasic.bas
m68k-amigaos-gcc -m68020 -msoft-float -noixemul -O2 m64k_ppc/main_amiga.c src/esbasic.c -L/opt/fbc-ng/lib/freebasic/amiga-m68k -lfb -lm -o esBASIC_amiga68k

# MorphOS (PowerPC)
fbc-ng -target ppc-morphos -O 2 -s console -r src/esbasic.bas
ppc-morphos-gcc -noixemul -O2 m64k_ppc/main_mos.c src/esbasic.c -L/opt/fbc-ng/lib/freebasic/morphos-powerpc -lfb -lm -o esBASIC_morphos
```

### Web / Navegador (WebAssembly vía Emscripten)
**es>BASIC** puede compilarse a WebAssembly mediante el backend C de FreeBASIC (`-gen gcc`) y **Emscripten (`emcc`)**:
1. Genera el código C intermedio para arquitectura de 32 bits estilo POSIX con `-d WASM_WEB`.
2. Adapta las alineaciones de estructuras y enlaza contra el runtime portátil (`libfb_wasm.a`) y `wasm_entry.c`.
3. Produce los archivos autónomos `esbasic.js` y `esbasic.wasm`, listos para desplegar junto a `index.html` en cualquier servidor web (se recomienda declarar el tipo MIME `AddType application/wasm .wasm`).

#### Limitaciones y particularidades en entorno Web (WASM)
* **Sistema de archivos virtual (`MEMFS`):** Los comandos `OPEN`, `PRINT #`, `INPUT #`, `LINE INPUT #`, `SEEK`, `NAME` y `KILL` funcionan en la memoria RAM de la pestaña del navegador y se reinician al recargar la página.
* **Entrada interactiva (`INPUT`):** Debido al modelo de ejecución de un solo hilo en el navegador, las sentencias `INPUT` se resuelven mediante cuadros de diálogo `prompt()` antes de iniciar el ciclo de ejecución del script.
* **Colores y consola:** La salida estándar se renderiza línea a línea; cuando se cambian varios colores en una misma línea con `PRINT COLOR(...) ;`, prevalece el último color activo antes del salto de línea.
* **Audio (`BEEP` / `SOUND` / `PLAY`):** Los tonos y melodías MML se sintetizan mediante la **Web Audio API** del navegador con onda cuadrada en cola secuencial. `PLAYSOUND` (archivos `.wav`/`.mp3` del sistema operativo) no está disponible en WASM.
* **Comandos de sistema:** `IMPORT` solo puede cargar librerías previamente escritas en el sistema de archivos virtual `MEMFS`.

---

### Paradigmas de programación soportados en es>BASIC v0.9.4
* **Clásico / Imperativo lineal:** Números de línea, etiquetas y saltos `GOTO` / `GOSUB`.
* **Estructurado:** Bloques `IF/ELSEIF/ELSE/END IF`, `SELECT CASE`, `FOR/NEXT`, `FOR...IN`, `WHILE/WEND`, `DO/LOOP` y `BREAK/CONTINUE` multinivel.
* **Procedimental:** Subrutinas (`SUB`) y funciones (`FUNCTION`) con variables aisladas (`LOCAL`) y parámetros por valor/referencia.
* **Basado en Registros (POO ligera):** Estructuras personalizadas (`TYPE ... END TYPE`) con instanciación escalar, arrays de estructuras y copia completa.
* **Funcional y de Primera Clase:** Referencias a funciones (`@func`), expresiones anónimas en línea (`LAMBDA(x) -> expr`), aplicación dinámica (`CALLFUNC`) y operaciones de orden superior (`MAP`, `FILTER`, `REDUCE`), además de recursividad simple, ramificada y mutua.
* (Hoja de ruta v0.10+: gráficos de tortuga, consultas SQLite, comunicaciones de red, ...)

---

### Estructura modular
* `src/`: Núcleo del lenguaje en FreeBASIC (`esbasic.bas`, analizadores léxico y sintáctico, evaluador y módulos de tipos, arrays, cadenas, matemáticas, diccionarios, complejos, matrices, racionales y ficheros).
* `docs/`: Manual de referencia en texto plano (`BASIC_MANUAL.TXT`) y documentación completa (`MANUAL_COMPLETO.md`).
* `test/`: Batería automatizada de pruebas de regresión (`super_test_matrix.ebs`, `super_test_files.ebs`, etc.).
* `win/`: Recurso de icono nativo para Windows (`icon.ico`, `icon.rc`).
* `dos/`: Guía rápida de uso y configuración DPMI para MS-DOS / FreeDOS (`LEEME.TXT`).
* `linux/`: Integración de escritorio XDG, asociación MIME `.ebs` e instaladores (`install.sh`, `uninstall.sh`, `esbasic.desktop`, `esbasic-ebs.xml`, `esbasic.png`).
* `macos/`: Instalador y notas de ejecución para macOS (`install_macos.sh`, `LEEME_MACOS.txt`).
* `haiku/`: Receta de empaquetado `.hpkg`, recursos e icono vectorial HVIF para Haiku OS (`esbasic-0.9.4.recipe`, `esbasic.rdef`, `esbasic.hvif`, `favicon.svg`).
* `m64k_ppc/`: Documentación AmigaGuide, iconos `.info` e instaladores para AmigaOS 3.x y MorphOS (`esBASIC.guide`, `Install_MorphOS`, `Uninstall_MorphOS`, `favicon.png`).
* `riscos/` y `riscv64/`: Scripts de construcción cruzada e instalación para RISC OS y Linux RISC-V 64-bit (`install_riscos.sh`, `install_riscv64.sh`).
* `web/`: Puente de entrada C estándar (`wasm_entry.c`) para la compilación hacia WebAssembly (`esbasic.js` + `esbasic.wasm`).
* `chrome/`: Manifiesto de Aplicación Web Progresiva (`manifest.json`), iconos adaptativos y capturas para instalación como app nativa / PWA en ChromeOS, escritorio y móvil (junto con el Service Worker `sw.js` en la raíz web).

---

## Descarga e Instalación rápida (Releases v0.9.4)

* **Windows (x64 / x86 / ARM64):** Descomprime `esBASIC_v0.9.4_Win64.zip` (`Win32.zip` o `WinARM64.zip`) y ejecuta `esBASIC64.exe programa.ebs`. Soporta `--batch`.
* **macOS (Intel y Apple Silicon):** Descomprime `esBASIC_v0.9.4_macOS_Universal.tar.gz` y ejecuta `./esBASIC programa.ebs` (si Gatekeeper lo bloquea, ejecuta `xattr -d com.apple.quarantine esBASIC`).
* **Linux (64-bit):** Descomprime `esBASIC_v0.9.4_linux64.tar.gz` y ejecuta `./install.sh` (o `./esBASIC_linux64 programa.ebs`).
* **Linux RISC-V (64-bit):** Descomprime `esBASIC_v0.9.4_riscv64.tar.gz` en sistemas `riscv64` y ejecuta `./install.sh`.
* **FreeBSD (64-bit):** Descomprime `esBASIC_v0.9.4_freebsd64.tar.gz` y ejecuta `./install.sh` para instalarlo globalmente.
* **Haiku OS (64-bit):** Haz doble clic sobre `esBASIC_v0.9.4_haiku64.hpkg` (o ejecuta `pkgman install esBASIC_v0.9.4_haiku64.hpkg`) y lanza `esBASIC` en Terminal.
* **Raspberry Pi OS (32-bit / 64-bit):** Descomprime `esBASIC_v0.9.4_rpi32.tar.gz` (o `rpi64.tar.gz`) y ejecuta el instalador incluido (`./uninstall.sh` para desinstalar):
  ```bash
  tar -xzf esBASIC_v0.9.4_rpi32.tar.gz
  cd esBASIC_v0.9.4_rpi32
  chmod +x install.sh && ./install.sh
  ```
* **MS-DOS / FreeDOS:** Descomprime `esBASIC_v0.9.4_DOS.zip` y ejecuta `ESBASIC.EXE programa.ebs` (requiere `CWSDPMI.EXE`).
* **AmigaOS 3.x / MorphOS:** Extrae `esBASIC_v0.9.4_amiga68k.lha` (o `morphos.lha`) con `lha x` y ejecuta `esBASIC` desde Shell/CLI (en MorphOS puedes usar `Install_MorphOS`).
* **RISC OS (ARM):** Descomprime `esBASIC_v0.9.4_riscos.zip` y ejecuta `!esBASIC` (`esBASIC,ff8`).
* **Navegador Web y App PWA (ChromeOS, Escritorio y Móvil):** Ejecuta el IDE WebAssembly directamente en [aquiesta.org/esbasic](https://aquiesta.org/esbasic) sin instalar nada, o instálalo como aplicación independiente (*Instalar aplicación* en Chrome/Edge o *Añadir a pantalla de inicio* en móvil) para usarlo **100 % sin conexión (*offline*)** y abrir ficheros `.ebs` / `.bas` locales.

### Aplicación Web Progresiva (PWA) — ChromeOS, Escritorio y Móvil

El entorno WebAssembly de **es>BASIC** está configurado como una **Progressive Web App (PWA)** con soporte completo sin conexión (*offline*) y asociación de archivos `.ebs` y `.bas`.

* **ChromeOS, Windows, macOS y Linux (Chrome / Edge):** Entra en [aquiesta.org/esbasic](https://aquiesta.org/esbasic) y haz clic en el icono **Instalar aplicación** en la barra de direcciones (o en el menú del navegador → *Guardar y compartir* → *Instalar página como aplicación*).
* **Android (Chrome):** Abre la web y selecciona **Instalar aplicación** o **Añadir a pantalla de inicio** en el menú `⋮`.
* **iPhone y iPad (Safari):** Abre la web, pulsa **Compartir** y selecciona **Añadir a pantalla de inicio**.

**Ventajas de la versión PWA instalada:**
* Ejecución 100 % local en el navegador sin necesidad de conexión a internet tras la primera carga.
* Ventana independiente sin barras de navegación, integrada en el lanzador de aplicaciones del sistema.
* Apertura directa de scripts locales `.ebs` y `.bas` desde el explorador de archivos (en sistemas compatibles con *File Handling*).

### Uso desde línea de comandos y ejecutables autónomos (`--bind`)

* **Ejecución estándar:** `esBASIC programa.ebs [arg1 arg2 ...]`
* **Modo silencioso (sin banner):** `esBASIC --batch programa.ebs` (o `-b`)
* **Generar ejecutable independiente (*Standalone*):**
  ```bash
  esBASIC --bind programa.ebs [ejecutable_salida]
  ```

---

## Contribuir

Las contribuciones son bienvenidas, especialmente en forma de pruebas de regresión y portabilidad.

1. Haz un fork del repositorio.
2. Crea una rama descriptiva: `git checkout -b fix/mxinv-singular`.
3. Añade o actualiza un test en `test/` que reproduzca el problema.
4. Ejecuta la batería completa antes de enviar el cambio.
5. Abre un pull request explicando qué corrige y en qué plataformas lo probaste.

Para reportar un error, incluye el script `.ebs` mínimo que lo reproduce, la versión de es>BASIC, el sistema operativo y la salida exacta del intérprete.

---

## Agradecimientos

- A la comunidad de **FreeBASIC** y **FreeBASIC-NG** por el compilador y su documentación.
- Al proyecto **Emscripten** por hacer posible la versión WebAssembly.
- A los probadores que reportan fallos en las plataformas menos habituales: MS-DOS, AmigaOS, MorphOS, RISC OS y Haiku.
- A todos los que han contribuido con tests, ejemplos y correcciones al manual.

---

## Citación

Si usas es>BASIC en un trabajo académico o docente, puedes citarlo así:

```bibtex
@software{esbasic2026,
  title  = {es>BASIC: Educative \& Scientific BASIC},
  author = {The es>BASIC Development Team},
  year   = {2026},
  version = {0.9.4},
  url    = {https://www.aquiesta.org/esbasic}
}
```

---

## Aviso

es>BASIC se distribuye sin garantías, bajo los términos de la Licencia MIT. Los nombres de plataformas y sistemas operativos mencionados pertenecen a sus respectivos propietarios y se usan únicamente con fines descriptivos.

Si encuentras una discrepancia entre este README y el comportamiento real del intérprete, prevalece el código y los tests de `test/`.

---

## Licencia

Distribuido bajo la **Licencia MIT**. Consulta el archivo `LICENSE` incluido en la distribución.
