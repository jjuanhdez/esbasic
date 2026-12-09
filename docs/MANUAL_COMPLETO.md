# Manual y Referencia Completa de es>BASIC v0.9.4
**Educative & Scientific BASIC**

---

## Bloque 1: Racionales y Complejos

### 1.1 Racionales Exactos (`1/3r`, `rat`)

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `p/qr` o `rat(p, q)` | Crea una fracción irreducible exacta con enteros de 64 bits (`LongInt`). | `print 1/3r + 1/6r` &rarr; `1/2` |
| `rat(x)` | Aproxima un número decimal o irracional mediante fracciones continuas. | `print rat(pi)` &rarr; `817696623/260280919` |
| `num(q)` | Devuelve el numerador del racional `q` (con signo). | `print num(-3/4r)` &rarr; `-3` |
| `den(q)` | Devuelve el denominador positivo del racional `q`. | `print den(-3/4r)` &rarr; `4` |
| `rinv(q)` | Devuelve el inverso multiplicativo exacto (`q/p`). | `print rinv(2/5r)` &rarr; `5/2` |
| `rabs(q)` | Devuelve el valor absoluto exacto (`|p|/q`). | `print rabs(-7/3r)` &rarr; `7/3` |
| `real(q)` | Convierte el racional exacto a coma flotante (`Double`). | `print real(1/4r)` &rarr; `0.25` |

### 1.2 Números Complejos (`a + bi`, `complex`)

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `a + bi` / `complex(re, im)` | Crea un número complejo en doble precisión (`i` o `j`). | `z = complex(3, 4)` &rarr; `3 + 4i` |
| `rect(r, phi)` | Construye un complejo a partir de su módulo `r` y argumento `phi` (radianes). | `print rect(1, pi)` &rarr; `-1` |
| `real(z)` / `imag(z)` | Extraen la parte real y la parte imaginaria de `z`. | `print imag(3 + 4i)` &rarr; `4` |
| `cabs(z)` | Calcula el módulo `|z| = sqrt(a^2 + b^2)` sin desbordamiento. | `print cabs(3 + 4i)` &rarr; `5` |
| `carg(z)` | Devuelve el ángulo o argumento principal en radianes (`[-pi, pi]`). | `print carg(0 + 1i)` &rarr; `1.570796326794897` |
| `conj(z)` | Devuelve el complejo conjugado (`a - bi`). | `print conj(3 + 4i)` &rarr; `3 - 4i` |
| `cexp(z)`, `clog(z)`, `clog10(z)` | Exponencial compleja (`e^z`), logaritmo natural y en base 10. | `print cexp(1i * pi) + 1` &rarr; `0` |
| `csqrt(z)` | Raíz cuadrada principal compleja. | `print csqrt(-9)` &rarr; `3i` |
| `csin(z)`, `ccos(z)`, `ctan(z)` | Funciones trigonométricas en el plano complejo. | `print csin(1i)` &rarr; `1.175201193643801i` |
| `csinh(z)`, `ccosh(z)`, `ctanh(z)` | Funciones hiperbólicas en el plano complejo. | `print ccosh(1i * pi)` &rarr; `-1` |
| `casin(z)`, `cacos(z)`, `catan(z)` | Funciones trigonométricas inversas complejas. | `print casin(2)` &rarr; `1.570796... - 1.316957...i` |

---

## Bloque 2: Álgebra Lineal y Matrices (`MX*`, `MAT PRINT` y `MXPRINT`)

Todas las funciones matriciales aceptan tanto el identificador directo (`A()`) como el nombre entre comillas (`"A"`), creando o redimensionando automáticamente el array destino.

### 2.1 Creación, forma e inicialización

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `mxdim(M, filas, cols)` | Crea o redimensiona `M` como matriz 2D inicializada a ceros. | `ok = mxdim(A(), 2, 3)` &rarr; `1` (matriz `2 x 3`) |
| `mxzeros(M, filas, cols)` | Crea o rellena la matriz `M` con ceros (`0`). | `ok = mxzeros(Z(), 3, 3)` &rarr; matriz nula `3 x 3` |
| `mxones(M [, filas, cols])` | Rellena `M` con `1` (conserva dimensiones si se omiten). | `ok = mxones(U(), 2, 2)` &rarr; `[[1, 1], [1, 1]]` |
| `mxid(M [, n])` | Crea o rellena `M` como matriz identidad `n x n`. | `ok = mxid(I(), 3)` &rarr; diagonal de `1`s |
| `mxrnd(M [, filas, cols])` | Rellena `M` con números aleatorios uniformes en `[0, 1)`. | `ok = mxrnd(R(), 2, 4)` &rarr; matriz aleatoria |
| `mxlinspace(v, ini, fin, n)` | Genera un vector 1D `v` con `n` puntos equiespaciados entre `ini` y `fin`. | `ok = mxlinspace(x(), 0, 10, 5)` &rarr; `{0, 2.5, 5, 7.5, 10}` |
| `mxvander(x, grado, V)` | Genera la matriz de Vandermonde `V(i, j) = x(i)^j` (`j = 0..grado`). | `ok = mxvander(x(), 2, V())` &rarr; columnas `1, x, x^2` |
| `mxcopy(A, B)` | Clona exactamente los datos y dimensiones de `A` en `B`. | `ok = mxcopy(A(), B())` &rarr; `B` idéntica a `A` |
| `mxreshape(A, filas, cols, B)` | Reorganiza `A` en `filas x cols` por filas (soporta *in-place*). | `ok = mxreshape(M(), 3, 2, R())` &rarr; cambia `2x3` &rarr; `3x2` |
| `mxequal(A, B [, tol])` | Comprueba si `A` y `B` coinciden dentro de `tol` (`1e-9` por defecto). | `print mxequal(A(), B())` &rarr; `true` |

### 2.2 Aritmética, vectores, sistemas y salida

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `mxadd(A, B, C)` / `mxsub(A, B, C)` | Suma (`C = A + B`) y resta matricial (`C = A - B`). | `ok = mxadd(A(), B(), C())` &rarr; suma elemento a elemento |
| `mxscale(A, k, B)` | Multiplica la matriz o vector `A` por el escalar `k` (`B = k * A`). | `ok = mxscale(A(), 2.5, B())` &rarr; escala por `2.5` |
| `mxprod(A, B, C)` | Producto matricial estándar (`C = A * B`). | `ok = mxprod(A(), B(), C())` &rarr; `filas(A) x cols(B)` |
| `mxpow(A, p, B)` | Potencia matricial entera (`B = A^p`, con `p >= 0`) en matrices cuadradas. | `ok = mxpow(A(), 3, A3())` &rarr; `A * A * A` |
| `mxouter(u, v, M)` | Producto exterior de dos vectores 1D (`M(i, j) = u(i) * v(j)`). | `ok = mxouter(u(), v(), M())` &rarr; matriz `m x n` |
| `mxhadamard(A, B, C)` | Producto elemento a elemento (`C(i, j) = A(i, j) * B(i, j)`). | `ok = mxhadamard(A(), B(), C())` &rarr; equivalente a `A .* B` |
| `mxdivel(A, B, C)` | División elemento a elemento (`C(i, j) = A(i, j) / B(i, j)`). | `ok = mxdivel(A(), B(), C())` &rarr; equivalente a `A ./ B` |
| `mxpowel(A, p, B)` | Potencia elemento a elemento (`B(i, j) = A(i, j)^p`). | `ok = mxpowel(A(), 2, B())` &rarr; eleva cada celda al cuadrado |
| `mxdot(u, v)` | Producto escalar (*dot product*) de dos vectores 1D. | `print mxdot(u(), v())` &rarr; suma de `u(i) * v(i)` |
| `mxcross(u, v, w)` | Producto vectorial en `R^3` (`w = u x v`). | `ok = mxcross(i(), j(), k())` &rarr; `{0, 0, 1}` |
| `mxtrans(A, B)` | Calcula la transpuesta (`B = A^T`; soporta *in-place*). | `ok = mxtrans(A(), AT())` &rarr; intercambia filas y columnas |
| `mxinv(A, B)` | Calcula la inversa (`B = A^-1`) por Gauss-Jordan. Devuelve `0` si la matriz es singular, sin abortar el programa. | `ok = mxinv(A(), Ainv())` &rarr; `1` si es invertible, `0` si es singular |
| `mxsolve(A, b, x)` | Resuelve el sistema lineal `A * x = b` con pivoteo parcial. Devuelve `0` si el sistema es singular o inconsistente, sin abortar. | `ok = mxsolve(A(), b(), x())` &rarr; vector solución `x()` o `0` si no hay solución única |
| `mxdiag(src, dst)` | Extrae diagonal de matriz 2D a vector 1D, o crea matriz diagonal desde 1D. | `ok = mxdiag(A(), d())` &rarr; diagonal principal |
| `mxrow(M, r, dst)` / `mxcol(M, c, dst)` | Extrae la fila `r` o la columna `c` de `M` en el vector `dst`. | `ok = mxrow(A(), 0, f0())` &rarr; primera fila en `f0()` |
| `mat print M [, fmt$]` / `mxprint M [, fmt$]` | Imprime la matriz o vector formateado en cuadrícula tabular. | `mxprint A, "#0.00"` &rarr; tabla alineada a 2 decimales |

**Comportamiento ante errores.** `mxinv` y `mxsolve` devuelven `0` cuando la matriz es singular o el sistema es inconsistente, de modo que el programa puede comprobar `mxdet`/`mxrank` o tomar una ruta alternativa. Las validaciones de forma o tipo (matriz no cuadrada, dimensiones incompatibles, datos no numéricos) sí detienen la ejecución con un mensaje de error.

### 2.3 Descomposiciones, espectro y estadística matricial

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `mxlu(A, L, U)` | Factorización LU de Doolittle (`A = L * U`, diagonal unitaria en `L`). | `ok = mxlu(A(), L(), U())` &rarr; triangular inf. y sup. |
| `mxqr(A, Q, R)` | Factorización QR por Gram-Schmidt modificado (`A = Q * R`). | `ok = mxqr(A(), Q(), R())` &rarr; `Q` ortogonal, `R` sup. |
| `mxcholesky(A, L)` | Factorización de Cholesky (`A = L * L^T`) en simétricas definidas positivas. | `ok = mxcholesky(S(), L())` &rarr; factor triangular `L` |
| `mxjacobi(A, vals, vecs)` | Autovalores (`vals`, mayor a menor) y autovectores (`vecs`) de simétrica real. | `ok = mxjacobi(S(), l(), V())` &rarr; `A * V = V * diag(l)` |
| `mxrows(M)` / `mxcols(M)` | Devuelve el número de filas y columnas (`mxcolumns` es alias). | `print mxrows(A()), mxcols(A())` &rarr; filas y columnas |
| `mxorder(M)` | Devuelve `n` si `M` es cuadrada (`n x n`), o `0` si es rectangular. | `print mxorder(I3())` &rarr; `3` |
| `mxsym(M [, tol])` | Devuelve `true` si `M` es cuadrada y simétrica (`M = M^T`). | `print mxsym(S())` &rarr; `true` |
| `mxrank(M)` | Calcula el rango matricial mediante reducción escalonada con pivoteo. | `print mxrank(A())` &rarr; número de filas independientes |
| `mxtrace(M)` | Calcula la traza de `M` (suma de su diagonal principal). | `print mxtrace(A())` &rarr; suma de `A(i, i)` |
| `mxdet(M)` | Calcula el determinante de una matriz cuadrada `M`. | `print mxdet(A())` &rarr; `det(A)` |
| `mxnorm(M)` | Norma de Frobenius (`sqrt(sum M(i,j)^2)`) o norma euclídea `L2` en vectores. | `print mxnorm(v())` &rarr; longitud euclídea |
| `mxisum(M)` / `mxiprod(M)` | Suma y producto de todos los elementos de `M`. | `print mxisum(A())` &rarr; suma total de celdas |
| `mxmin(M)` / `mxmax(M)` / `mxmean(M)` | Mínimo, máximo y media aritmética de todos los elementos de `M`. | `print mxmean(A())` &rarr; promedio de elementos |

---

## Bloque 3: Matemáticas, Trigonometría, Hiperbólicas e IEEE 754

### 3.1 Aritmética, redondeo y comprobaciones IEEE 754

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `abs(x)` | Valor absoluto de `x`. | `print abs(-12.5)` &rarr; `12.5` |
| `sgn(x)` | Signo de `x`: `-1` si `x < 0`, `0` si `x = 0`, `1` si `x > 0`. | `print sgn(-8)` &rarr; `-1` |
| `sqr(x)` / `sqrt(x)` | Raíz cuadrada de `x` (`x >= 0`). | `print sqr(144)` &rarr; `12` |
| `int(x)` / `floor(x)` | Mayor entero menor o igual que `x`. | `print floor(-3.2)` &rarr; `-4` |
| `ceil(x)` | Menor entero mayor o igual que `x`. | `print ceil(3.2)` &rarr; `4` |
| `fix(x)` | Trunca la parte decimal hacia cero. | `print fix(-3.9)` &rarr; `-3` |
| `frac(x)` | Parte fraccionaria con signo (`x - fix(x)`). | `print frac(-3.75)` &rarr; `-0.75` |
| `round(x [, decs])` | Redondea `x` al entero más cercano o a `decs` decimales. | `print round(pi, 4)` &rarr; `3.1416` |
| `remainder(a, b)` | Resto de división en coma flotante (`a - b * int(a / b)`). | `print remainder(7.5, 2)` &rarr; `1.5` |
| `min(a, b, ...)` / `max(a, b, ...)` | Mínimo o máximo de una lista de argumentos o de un array numérico. | `print max(4, 19, -2)` &rarr; `19` |
| `rnd` / `rnd(x)` | Número pseudoaleatorio en `[0, 1)` (`x < 0` reinicia la semilla). | `print int(rnd * 6) + 1` &rarr; dado `1..6` |
| `isnan(x)` / `isinf(x)` | Comprueban si `x` es `nan` (Not-a-Number) o infinito (`inf` / `-inf`). | `print isnan(nan)` &rarr; `true` · `print isinf(inf)` &rarr; `true` |

### 3.2 Trigonometría, logaritmos e hiperbólicas (radianes)

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `sin(x)`, `cos(x)`, `tan(x)` | Seno, coseno y tangente de `x` (en radianes). | `print sin(pi / 2)` &rarr; `1` |
| `asin(x)`, `acos(x)`, `atan(x)` | Arcoseno, arcocoseno y arcotangente (`atn` es alias de `atan`). | `print acos(-1)` &rarr; `3.141592653589793` |
| `atan2(y, x)` | Arcotangente de `y / x` en los 4 cuadrantes (`[-pi, pi]`). | `print atan2(1, -1)` &rarr; `2.356194490192345` |
| `sinh(x)`, `cosh(x)`, `tanh(x)` | Seno, coseno y tangente hiperbólicos. | `print cosh(0)` &rarr; `1` |
| `exp(x)` | Exponencial natural `e^x`. | `print exp(1)` &rarr; `2.718281828459045` |
| `log(x [, base])` | Logaritmo natural `ln(x)` (alias `ln`), o en base arbitraria `base`. | `print log(8, 2)` &rarr; `3` |
| `log10(x)` | Logaritmo decimal `log10(x)`. | `print log10(1000)` &rarr; `3` |

### Estadística descriptiva, cuantiles y regresión lineal
*(Todas las funciones de estadística univariante aceptan tanto listas de argumentos sin límite de tamaño como arrays numéricos 1D/2D).*

| Función | Sintaxis | Descripción |
| :--- | :--- | :--- |
| **`mean`** | `mean(x1, x2, ...)` / `mean(arr())` | Media aritmética de los valores proporcionados. |
| **`median`** | `median(x1, x2, ...)` / `median(arr())` | Mediana estadística (valor central tras ordenación). |
| **`stdev`** | `stdev(x1, x2, ...)` / `stdev(arr())` | Desviación estándar muestral ($n - 1$). |
| **`var`** | `var(x1, x2, ...)` / `var(arr())` | Varianza muestral ($s^2$). |
| **`mode`** | `mode(x1, x2, ...)` / `mode(arr())` | Moda estadística (valor más frecuente). |
| **`percentile`** | `percentile(p, ...)` | Percentil $p \in [0, 100]$ mediante interpolación lineal (R-7). |
| **`quartile`** | `quartile(q, ...)` | Cuartil $q \in \{0, 1, 2, 3, 4\}$ ($0=\min, 2=\text{mediana}, 4=\max$). |
| **`iqr`** | `iqr(...)` | Rango intercuartílico ($Q_3 - Q_1$). |
| **`linreg_m`** | `linreg_m(xs(), ys())` | Pendiente $m$ de la recta de regresión $y = mx + b$. |
| **`linreg_b`** | `linreg_b(xs(), ys())` | Ordenada en el origen $b$ de la recta de regresión. |
| **`linreg_r`** | `linreg_r(xs(), ys())` | Coeficiente de correlación lineal de Pearson $r \in [-1, 1]$. |
| **`linreg_y`** | `linreg_y(x, xs(), ys())` | Predicción $\hat{y} = mx + b$ evaluada en $x$. |

### Combinatoria, polinomios y teoría de números

| Función | Sintaxis | Descripción |
| :--- | :--- | :--- |
| **`fact`** | `fact(n)` | Factorial iterativo $n!$ (hasta $n = 170$ en precisión `Double`). |
| **`perm`** | `perm(n, r)` | Permutaciones sin repetición $nPr = \frac{n!}{(n-r)!}$. |
| **`comb`** | `comb(n, r)` | Combinaciones $\binom{n}{r}$ calculadas sin desbordamiento intermedio. |
| **`polyval`** | `polyval(x, c0, c1, ...)` / `polyval(x, c())` | Evaluación de polinomios por el método de Horner. |
| **`gcd`** | `gcd(a, b, ...)` / `gcd(arr())` | Máximo Común Divisor (algoritmo de Euclides en 64 bits). |
| **`lcm`** | `lcm(a, b, ...)` / `lcm(arr())` | Mínimo Común Múltiplo en 64 bits. |
| **`isprime`** | `isprime(n)` | Devuelve `true` si $n$ es primo (rueda determinista $6k \pm 1$). |
| **`nextprime`** | `nextprime(n)` | Primer número primo estrictamente mayor que $n$. |
| **`modpow`** | `modpow(base, exp, mod)` | Exponenciación modular rápida $(\text{base}^{\text{exp}}) \bmod \text{mod}$. |
| **`totient`** | `totient(n)` | Función $\varphi(n)$ de Euler (coprimos con $n$ en $[1, n]$). |

### Cálculo numérico y funciones especiales / probabilidad

| Función | Sintaxis | Descripción |
| :--- | :--- | :--- |
| **`deriv`** | `deriv(@f, x [, h])` | Derivada numérica por diferencia central de 4º orden. |
| **`trapz`** | `trapz(@f, a, b [, n])` / `trapz(xs(), ys())` | Integración numérica mediante regla del trapecio compuesta. |
| **`root`** | `root(@f, a, b [, tol])` | Búsqueda garantizada de raíz de $f(x) = 0$ en el intervalo $[a, b]$. |
| **`gamma`** | `gamma(x)` | Función Gamma de Euler $\Gamma(x)$ (aproximación de Lanczos). |
| **`lgamma`** | `lgamma(x)` | Logaritmo natural del valor absoluto de Gamma: $\ln|\Gamma(x)|$. |
| **`erf`** / **`erfc`** | `erf(x)` / `erfc(x)` | Función error de Gauss y función error complementaria ($1 - \text{erf}(x)$). |
| **`normpdf`** | `normpdf(x [, mu, sigma])` | Densidad de probabilidad normal $\mathcal{N}(\mu, \sigma^2)$ (por defecto $\mu=0, \sigma=1$). |
| **`normcdf`** | `normcdf(x [, mu, sigma])` | Probabilidad acumulada normal $P(X \le x)$. |
| **`norminv`** | `norminv(p [, mu, sigma])` | Cuantil / inversa de la distribución normal ($0 < p < 1$). |

### Álgebra vectorial

| Función | Sintaxis | Descripción |
| :--- | :--- | :--- |
| **`dot`** | `dot(u(), v())` | Producto escalar de dos vectores $N$-dimensionales. |
| **`norm`** | `norm(u())` | Norma euclídea $L_2$ de un vector (o norma de Frobenius en matrices). |
| **`dist`** | `dist(u(), v())` | Distancia euclídea $\|u - v\|_2$ entre dos vectores. |
| **`angle`** | `angle(u(), v())` | Ángulo en radianes entre dos vectores $N$-dimensionales. |
| **`cross`** | `cross(u(), v(), res())` | Producto vectorial 3D ($u \times v$), seguro frente a *aliasing*. |
| **`normalize`** | `normalize(u(), res())` | Normaliza el vector $u$ a longitud unidad en `res()`. |

---

## Bloque 4: Cadenas de Texto y Conversión de Bases

### 4.1 Extracción, búsqueda y transformación

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `len(s$)` | Devuelve la longitud en caracteres de `s$`. | `print len("es>BASIC")` &rarr; `8` |
| `left$(s$, n)` / `right$(s$, n)` | Extrae los `n` primeros o `n` últimos caracteres de `s$`. | `print left$("es>BASIC", 2)` &rarr; `"es"` |
| `mid$(s$, pos [, n])` | Extrae `n` caracteres desde `pos` (base 1). Si se omite `n`, hasta el final. | `print mid$("es>BASIC", 4, 5)` &rarr; `"BASIC"` |
| `left$(s$, n) = t$`<br>`mid$(s$, pos [, n]) = t$`<br>`right$(s$, n) = t$` | Mutación directa *in-place* sobre una variable de cadena. | `a$ = "hola" : mid$(a$, 1, 1) = "H"` &rarr; `"Hola"` |
| `slice$(s$, ini [, fin])` | Subcadena estilo Python (base 1; admite índices negativos desde el final, con `fin` incluido). | `print slice$("es>BASIC", 4, -1)` &rarr; `"BASIC"` |
| `instr([ini,] s$, sub$)` | Busca `sub$` dentro de `s$` (desde `ini` opcional) y devuelve posición (base 1) o `0`. | `print instr("es>BASIC", "BASIC")` &rarr; `4` |
| `rinstr(s$, sub$ [, ini])` | Búsqueda inversa desde la derecha (`instrrev` es alias). | `print rinstr("a.b.c", ".")` &rarr; `4` |
| `replace$(s$, viejo$, nuevo$)` | Reemplaza todas las apariciones de `viejo$` por `nuevo$`. | `print replace$("1-2-3", "-", "/")` &rarr; `"1/2/3"` |
| `word$(s$, n [, sep$])` | Extrae la palabra `n`-ésima (base 1) separada por `sep$` (`" "` por defecto; alias `token$`). | `print word$("uno,dos,tres", 2, ",")` &rarr; `"dos"` |
| `split txt$, sep$, arr$()` | Divide `txt$` usando `sep$` y rellena el array dinámico 1D `arr$()`. | `split "a:b:c", ":", p$()` &rarr; `p$(1) = "b"` |
| `join$(arr$() [, sep$])` | Une todos los elementos de `arr$()` en una cadena separados por `sep$`. | `print join$(p$(), "-")` &rarr; `"a-b-c"` |
| `ucase$(s$)` / `lcase$(s$)` | Convierte `s$` a mayúsculas o minúsculas. | `print ucase$("basic")` &rarr; `"BASIC"` |
| `trim$(s$)`, `ltrim$(s$)`, `rtrim$(s$)` | Elimina espacios en blanco a ambos lados, izquierda o derecha. | `print trim$("  hola  ")` &rarr; `"hola"` |
| `string$(n, c$ \| ascii)` | Repite `n` veces el patrón completo `c$` o el carácter del código ASCII indicado. | `print string$(4, "ab")` &rarr; `"abababab"` · `print string$(5, "=")` &rarr; `"====="` |
| `space$(n)` / `spc$(n)` | Genera una cadena de `n` espacios en blanco. | `print "[" + space$(3) + "]"` &rarr; `"[   ]"` |

### 4.2 Conversión de tipos, formateo y bases numéricas

| Función / Sintaxis | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `asc(s$)` / `chr$(codigo)` | Devuelve el código ASCII (`0..255`) del primer carácter, o el carácter de un código. | `print chr$(65); " = "; asc("A")` &rarr; `"A = 65"` |
| `val(s$)` / `str$(n)` | Convierte texto a número (`cnum` es alias) o número a cadena con signo. | `print val("3.14") * 2` &rarr; `6.28` |
| `format$(valor, fmt$)` | Formatea un número como cadena usando plantillas tipo `PRINT USING`: `#` dígito opcional (relleno con espacio), `0` dígito obligatorio (relleno con cero), `.` decimal, `,` separador de miles, `^^^^` notación científica y `+`/`-` signo explícito. | `format$(3.14159, "0.00")` &rarr; `"3.14"`<br>`format$(7.5, "0.000")` &rarr; `"7.500"`<br>`format$(1250.5, "#,###.00")` &rarr; `"1,250.50"`<br>`format$(0.0000123456, "##.######^^^^")` &rarr; `"1.2e-005"` |
| `bin$(n [, dig])` | Convierte el entero `n` a binario (`bin` es alias). | `print bin$(10, 8)` &rarr; `"00001010"` |
| `hex$(n [, dig])` | Convierte el entero `n` a hexadecimal (`hex` es alias). | `print hex$(255)` &rarr; `"FF"` |
| `oct$(n [, dig])` | Convierte el entero `n` a octal (`oct` es alias). | `print oct$(64)` &rarr; `"100"` |
| `base$(n, b [, dig])` | Convierte `n` a cualquier base entre `2` y `36`. | `print base$(255, 16)` &rarr; `"FF"` |

#### Plantillas de formato numérico (`FORMAT$` y `PRINT USING`)

| Marcador | Significado | Relleno |
| :--- | :--- | :--- |
| `#` | Dígito opcional | Espacio |
| `0` | Dígito obligatorio | Cero |
| `.` | Punto decimal | — |
| `,` | Separador de miles | — |
| `+` / `-` | Signo explícito | — |
| `^^^^` | Notación científica (exponente) | — |

```basic
print format$(3.14159, "0.00")                  ' 3.14
print format$(7.5, "0.000")                     ' 7.500
print format$(-2.6, "0")                        ' -3
print format$(1250.5, "#,###.00")               ' 1,250.50
print format$(0.0000123456, "##.######^^^^")    ' 1.2e-005
```

---

## Bloque 5: Arrays, Listas, Diccionarios y Estructuras (`TYPE`)

### 5.1 Arrays dinámicos y operaciones de lista

| Comando / Función | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `dim a(N)`<br>`dim a(ini to fin)`<br>`dim m(f, c)` | Declara arrays 1D o 2D con índices base 0 o rangos personalizados. Admite `= {v1, v2...}` y listas vacías `dim a()`. | `dim eje(-2 to 2)`<br>`dim v() = {10, 20, 30}` |
| `redim [preserve] a(N)` | Cambia el tamaño del array, conservando los datos previos si se usa `preserve`. | `redim preserve v(5)` |
| `erase a, b$` | Libera la memoria de uno o varios arrays. | `erase v, matriz` |
| `ubound(a [, dim])`<br>`lbound(a [, dim])` | Devuelve el límite superior o inferior de la dimensión `1` o `2`. | `print ubound(v())` &rarr; `2` |
| `empty(x)` | Devuelve `true` si el array está vacío, la cadena es `""` o el número es `0`. | `print empty(lista())` &rarr; `true` |
| `push a, val` / `append` | Añade `val` al final de un array 1D. | `push v(), 40` |
| `pop a [, var]` | Extrae el último elemento de `a` (guardándolo opcionalmente en `var`). | `pop v(), ultimo` |
| `insert a, idx, val` | Inserta `val` en la posición `idx` desplazando el resto a la derecha. | `insert v(), 0, 5` |
| `delete a, idx` | Elimina el elemento en `idx` compactando el array. | `delete v(), 1` |
| `sort a [, ini, fin [, col]]` | Ordena 1D o filas de matriz 2D por `col`. Si `ini > fin`, ordena descendente. | `sort v()` |
| `reverse a` | Invierte el orden posicional actual de un array 1D. | `reverse v()` |
| `find(a, val)` | Devuelve el índice de la primera aparición de `val` en `a`, o `-1` si no existe. | `print find(v(), 20)` &rarr; `1` |
| `unshift a, val` / `shift a [, var]` | Inserta `val` al inicio de la lista 1D o extrae el primer elemento (cola FIFO). | `unshift v(), 1 : shift v(), primero` |
| `unique origen(), destino()` | Copia en `destino()` los elementos únicos de `origen()` conservando el orden. | `unique datos(), sin_duplicados()` |
| `count(a, val)` | Devuelve el número de apariciones de `val` en el array `a` (1D o 2D). | `print count(v(), 20)` &rarr; `1` |
| `sum(a)` / `avg(a)` | Suma o media aritmética de todos los elementos de un array o lista de argumentos. | `print avg(v())` &rarr; `25` |
| `swap a, b` | Intercambia dos variables, elementos de array o arrays completos. | `swap x, y` |

### 5.2 Diccionarios clave-valor (`DICT`) y Registros (`TYPE`)

| Comando / Función | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `dict d` | Crea un diccionario asociativo clave-valor vacío. | `dict cfg` |
| `dset d, clave$, valor` | Asigna `valor` (numérico, cadena, booleano, racional o complejo) a `clave$`. | `dset cfg, "pi", 355/113r` |
| `dget$(d, clave$ [, def$])`<br>`dget(d, clave$ [, def])` | Recupera el valor como cadena o número/tipo exacto, o el valor por defecto. | `print dget(cfg, "pi")` &rarr; `355/113` |
| `keyexists(d, clave$)` | Devuelve `true` si `clave$` existe en `d` (`dhas` es alias). | `print keyexists(cfg, "pi")` &rarr; `true` |
| `keyremove d, clave$` | Elimina una clave del diccionario (`ddel` es alias). | `keyremove cfg, "pi"` |
| `dlen(d)` / `dclear d` | Devuelve el número de entradas de `d` o vacía el diccionario. | `print dlen(cfg)` &rarr; `0` |
| `dkeys d, arr$()` | Rellena el array 1D `arr$()` con todas las claves de `d`. | `dkeys cfg, claves$()` |
| `dvals d, arr()` / `dvals$ d, arr$()` | Extrae todos los valores del diccionario `d` en un array 1D numérico o de cadenas. | `dvals$ user, valores$()` |
| `dmerge dst, src` | Fusiona todas las entradas del diccionario `src` dentro de `dst`. | `dmerge config, defaults` |
| `type Nombre ... end type` | Define un registro compuesto con campos numéricos y de cadena. | `type Punto : x : y : end type`<br>`dim p as Punto : p.x = 5` |

---

## Bloque 6: Control de Flujo, Subrutinas, Consola y Ficheros

### 6.1 Control de flujo, subprogramas y datos estáticos

| Estructura / Comando | Uso y descripción | Ejemplo |
| :--- | :--- | :--- |
| `if cond then ... elseif ... else ... end if` | Condicional en una línea o multilínea (`endif` es alias). | `if x > 0 then print "Positivo"` |
| `select case expr ... case ... end select` | Selección múltiple con listas (`1, 2`), rangos (`10 to 20`) y `case is < 0`. | `select case n : case 1 to 5 : print "Bajo" : end select` |
| `for i = a to b [step s] ... next`<br>`for item in arr() ... next` | Bucles determinados con paso o iteración directa sobre arrays 1D. | `for x in lista() : print x : next` |
| `while cond ... wend`<br>`do [while\|until c] ... loop [while\|until c]` | Bucles condicionales con comprobación al inicio o al final. | `do : i++ : loop until i = 10` |
| `break [n]` / `continue [n]` | Sale o salta iteración en `1` o `n` bucles anidados (`cycle` es alias). | `if err then break 2` |
| `sub Nombre(p1, ...)` ... `end sub`<br>`function Nombre(p1, ...)` ... `end function` | Subprogramas modulares y recursivos. Admite `local v1, v2`, `exit sub`, `exit function` y `return expr`. | `function doble(x) : return x * 2 : end function` |
| `goto etiq` / `gosub etiq` / `return` | Saltos y subrutinas clásicas por etiqueta (`inicio:`) o número de línea. | `gosub subrutina` |
| `data v1, v2` / `read v1, v2` / `restore [etiq]` | Datos estáticos embebidos en el programa y lectura secuencial. | `data 10, "OK" : read n, s$` |
| `import "ruta/lib.ebs"` | Incluye y preprocesa otro archivo `.ebs` evitando inclusiones circulares. | `import "math_utils.ebs"` |
| `iif(cond, v_true, v_false)` | Operador ternario con evaluación perezosa de la rama elegida. | `print iif(x >= 0, "Si", "No")` |
| `end` / `stop` / `system [cod]` | Fin limpio (`end`), parada de depuración (`stop`) o salida al SO (`system`). | `system 0` |

### 6.2 Consola, teclado, sonido y sistema

| Comando / Función | Uso y descripción | Ejemplo y salida |
| :--- | :--- | :--- |
| `print [using fmt$;] ...` | Imprime en consola con colores automáticos por tipo. Soporta `;`, `,`, `tab(n)`, `spc(n)` y `color(fg[, bg])`. Con `using` acepta las mismas plantillas que `format$` (`#`, `0`, `.`, `,`, `^^^^`). | `print using "##0.00"; pi` &rarr; `"  3.14"`<br>`print using "#,###.##"; 1250.5` &rarr; `"1,250.50"` |
| `input [;] ["msg";\|,] v1, ...` | Lee valores desde teclado separados por comas (`line input` lee línea completa). | `input "Nombre: "; n$` |
| `cls` / `clear` | Limpia la pantalla (`cls`) o borra todas las variables, arrays y diccionarios (`clear`). | `cls` |
| `color fg [, bg]` | Cambia color de texto/fondo (`0..15` o nombre: `yellow`, `lightcyan`, etc.). | `color yellow, blue` |
| `locate fila, col` / `at(f, c)` | Posiciona el cursor en pantalla (base 1). `inverse` / `normal` invierten vídeo. | `locate 10, 20 : print "*"` |
| `inkey$` / `inkey$(seg)` | Lectura no bloqueante de tecla (`"up"`, `"down"`, `"esc"`, `"enter"`, etc.). | `k$ = inkey$(0.1)` |
| `beep` / `sound hz, ms` | Emite un pitido (`bell` es alias) o un tono de frecuencia `hz` durante `ms` milisegundos. | `sound 440, 250` |
| `playsound f$ [,"async"\|"loop"]` | Reproduce audio `.wav` o `.mp3` en escritorio (no disponible en WASM). | `playsound "alerta.wav", "async"` |
| `alert msg$` / `sleep [ms]` | Muestra aviso destacado con sonido (`alert`) o pausa ejecución (`wait` / `pause`). | `sleep 500` |
| `date$` / `time$` / `timer` | Fecha actual, hora actual y segundos transcurridos con precisión decimal. | `t0 = timer` |
| `shell cmd$` / `exec$(cmd$)` | Ejecuta un comando del sistema operativo o captura su salida estándar en texto. | `out$ = exec$("ver")` |
| `environ "K=V"` / `environ$(k$)` | Define o lee variables de entorno del sistema operativo. | `print environ$("PATH")` |

### 6.3 Gestión de ficheros (Canales `#1` a `#32`)

| Comando / Función | Uso y descripción | Ejemplo |
| :--- | :--- | :--- |
| `freefile` | Devuelve el primer número de canal libre (`1..32`). | `ch = freefile` |
| `open f$ for modo as #n` | Abre `f$` en modo `input`, `output`, `append` o `binary` en el canal `#n`. | `open "datos.txt" for output as #1` |
| `print #n, ...` / `input #n, ...` | Escribe o lee datos estructurados en el canal `#n` (`line input #n, l$`). | `print #1, "Total:"; 42` |
| `put #n, [pos], expr` / `get #n, [pos], var` | Lectura y escritura binaria de números (`Double`), cadenas y arrays completos (`arr()`). | `put #1, 1, datos() : get #1, 1, leidos()` |
| `seek #n, pos` / `tell(n)` | Mueve el puntero de lectura/escritura o consulta la posición (`loc` / `seek(n)`). | `pos = tell(1)` |
| `eof(n)` / `lof(n)` | Comprueba fin de archivo (`true`/`false`) o tamaño total en bytes. | `while not eof(1)` |
| `close [#n, ...]` | Cierra los canales indicados (o todos los abiertos si se omiten). | `close #1` |
| `fileexists(f$)` / `name` / `kill` | Comprueba existencia, renombra (`name a$ as b$`) o borra (`kill f$`) un fichero. | `if fileexists("a.txt") then kill "a.txt"` |

---

## Bloque 7: Operadores y Funciones a Nivel de Bits de 64-bit

**es>BASIC** incluye soporte para la manipulación a nivel de bit en enteros de 64 bits (`LongInt`) mediante operadores lógicos, de desplazamiento (`shl`, `shr`, `band`, `bor`, `bxor`, `bnot`) y funciones de inspección y modificación (`bitget`, `bitset`, `bitclear`, `bittoggle` y `popcount`).

---

## Bloque 8: Programación Funcional y Funciones de Primera Clase

Soporta el uso de funciones de primera clase mediante referencias a funciones (`@nombre`), expresiones lambda (`lambda(...) -> expr`), invocación dinámica (`callfunc`) y funciones de orden superior para arreglos unidimensionales (`map`, `filter` y `reduce`).

---

## Bloque 9: Argumentos de línea de comandos y Executables Standalone (`--bind`)

### Lectura de argumentos: `argc`, `argv$()` y `command$`

**es>BASIC** normaliza automáticamente los parámetros recibidos desde la terminal para que el mismo código funcione sin cambios tanto al ejecutarse como script (`.ebs`) como al empaquetarse en un ejecutable autónomo:

| Función | Tipo | Descripción |
| :--- | :--- | :--- |
| `argc` / `argc()` | Numérico | Cantidad total de argumentos proporcionados al script. |
| `argv$(n)` | Cadena | Devuelve el `n`-ésimo argumento (base `1`). Devuelve `""` si `n` está fuera de rango. |
| `command$` / `command$()` | Cadena | Devuelve todos los argumentos unidos por un espacio en blanco. |
| `command$(n)` | Cadena | Equivalente a `argv$(n)` para `n >= 1`, o a `command$` si `n = 0`. |

**Ejemplo de herramienta CLI (`saludo.ebs`):**
```basic
if argc < 2 then
    print "Uso: saludo <nombre> <repeticiones>"
    end
end if

nombre$ = argv$(1)
veces = val(argv$(2))
for i = 1 to veces
    print i; ". Hola, "; nombre$
next
```

### Creación de ejecutables independientes (`--bind`)

La opción `--bind` permite fusionar el binario del intérprete con un script `.ebs` (incluyendo recursivamente cualquier archivo referenciado mediante `IMPORT`) para producir un único ejecutable distribuible:

```bash
# Windows
esBASIC64.exe --bind saludo.ebs saludo.exe

# Linux / macOS / FreeBSD / Haiku
./esbasic --bind saludo.ebs saludo
```

Si se omite el nombre del archivo de salida, **es>BASIC** lo genera automáticamente tomando el nombre base del script (añadiendo `.exe` en Windows y DOS, y otorgando permisos de ejecución `+x` en sistemas Unix/macOS).

