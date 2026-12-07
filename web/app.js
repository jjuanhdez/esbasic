const EXAMPLES = {
  math: `' Demo 1: Racionales exactos y Complejos en es>BASIC v0.8.3
print "=== es>BASIC v0.8.3 EN WEBASSEMBLY ==="
print "1. Racionales exactos: 1/3r + 1/6r = "; (1/3r + 1/6r)
print "2. Complejos: (3 + 4i) * (1 - 2i) = "; ((3 + 4i) * (1 - 2i))
print "3. Aproximacion de PI: "; rat(pi)
print
print "Serie armonica H(10):"
h = 0r
for n = 1 to 10
    h += rat(1, n)
next
print "H(10) = "; h; " (decimal: "; round(real(h), 6); ")"
end`,

  procs: `' Demo 2: Subrutinas, Funciones, LOCAL y Recursividad
sub mostrarTabla(base, limite)
    local i, res
    for i = 1 to limite
        res = base * i
        print base; " x "; i; " = "; res
    next
end sub

function factorial(n)
    local ant
    if n <= 1 then return 1
    ant = factorial(n - 1)
    return n * ant
end function

i = 999
mostrarTabla 7, 5
print "Variable global i intacta: "; i
print "Factorial de 10 = "; factorial(10)
end`,

  types: `' Demo 3: Estructuras TYPE y bloques DATA / READ / RESTORE
type Ciudad
    nombre$
    poblacion
end type

dim c(2) as Ciudad
for idx = 0 to 2
    read nom$, pob
    c(idx).nombre$ = nom$
    c(idx).poblacion = pob
next

for idx = 0 to 2
    print c(idx).nombre$; " -> "; c(idx).poblacion; " hab."
next
end

data "Madrid", 3332000, "Barcelona", 1660000, "Salamanca", 144000`,

  matrix: `' Demo 4: Algebra Lineal y resolucion de sistemas Ax = b
dim A(1, 1)
A(0, 0) = 3 : A(0, 1) = 2
A(1, 0) = 1 : A(1, 1) = 2

dim b(1) = { 16, 10 }
dim x(1)

ok = mxsolve(A(), b(), x())
print "Solucion del sistema 3x + 2y = 16, x + 2y = 10:"
print "x = "; x(0); ", y = "; x(1)
print "Determinante det(A) = "; mxdet(A())
end`,

  fourier: `' Demo 5: Circuito RLC y Fasores con Numeros Complejos
print "=== ANALISIS DE CIRCUITO RLC (FASORES) ==="
f = 50                    ' Frecuencia: 50 Hz
w = tau * f               ' Frecuencia angular (2 * pi * f)
R = 100                   ' Resistencia: 100 Ohmios
L = 0.5                   ' Inductancia: 0.5 H
C = 0.000022              ' Capacitancia: 22 uF

' Impedancias complejas Z = R + j(XL - Xc)
Zr = complex(R, 0)
Zl = complex(0, w * L)
Zc = complex(0, -1 / (w * C))
Ztotal = Zr + Zl + Zc

V = 230 + 0i              ' Tension eficaz: 230 V
I = V / Ztotal            ' Corriente fasorial

print "Impedancia total Z = "; Ztotal; " Ohm"
print "Modulo |Z| = "; round(cabs(Ztotal), 3); " Ohm"
print "Desfase phi = "; round(carg(Ztotal) * 180 / pi, 2); " grados"
print "Corriente I = "; round(cabs(I), 4); " A"
print
print "Comprobacion Identidad de Euler: e^(i*pi) + 1 = "; cexp(1i * pi) + 1
end`,

  regression: `' Demo 6: Regresion Lineal por Minimos Cuadrados (Ecuaciones Normales)
print "=== AJUSTE LINEAL POR MINIMOS CUADRADOS ==="
' Datos experimentales (Tiempo s vs Velocidad m/s)
dim A(4, 1) : dim y(4, 0)
A(0, 0) = 1 : A(0, 1) = 1 : y(0, 0) = 2.1
A(1, 0) = 1 : A(1, 1) = 2 : y(1, 0) = 3.9
A(2, 0) = 1 : A(2, 1) = 3 : y(2, 0) = 6.2
A(3, 0) = 1 : A(3, 1) = 4 : y(3, 0) = 8.1
A(4, 0) = 1 : A(4, 1) = 5 : y(4, 0) = 9.8

' Sistema normal: (A^T * A) * theta = A^T * y
dim AT(1, 4) : dim ATA(1, 1) : dim ATy(1, 0) : dim b(1) : dim theta(1)
ok = mxtrans(A(), AT())
ok = mxprod(AT(), A(), ATA())
ok = mxprod(AT(), y(), ATy())
b(0) = ATy(0, 0) : b(1) = ATy(1, 0)
ok = mxsolve(ATA(), b(), theta())

print "Modelo ajustado: v(t) = "; round(theta(0), 4); " + "; round(theta(1), 4); " * t"
print "Aceleracion estimada (pendiente): "; round(theta(1), 4); " m/s^2"
print "Velocidad predicha en t = 10s: "; round(theta(0) + theta(1) * 10, 2); " m/s"
end`,

  newton: `' Demo 7: Convergencia de Newton-Raphson y Racionales Exactos
print "=== METODO DE NEWTON-RAPHSON PARA RAIZ(2) ==="
x = 1.5
for paso = 1 to 6
    fx = x ^ 2 - 2
    dfx = 2 * x
    x = x - fx / dfx
    err_abs = abs(x - sqr(2))
    print "Iter "; paso; ": x = "; x; " | Error = "; err_abs
next

print
q = rat(sqr(2))
print "Aproximacion racional exacta: "; q
print "Numerador = "; num(q); " | Denominador = "; den(q)
print "Comprobacion (p/q)^2 = "; (q * q)
end`,

  mandelbrot: `' Demo 8: Conjunto de Mandelbrot con Numeros Complejos y Color ANSI
print "=== FRACTAL DE MANDELBROT (ARITMETICA COMPLEJA) ==="
paleta$ = " .:-=+*#%@"

for py = -11 to 11
    ci = py * 0.105
    linea$ = ""
    for px = -38 to 18
        cr = px * 0.045
        c = complex(cr, ci)
        z = 0 + 0i
        iter = 0
        while cabs(z) <= 2 and iter < 24
            z = z * z + c
            iter++
        wend
        if iter = 24 then
            linea$ &= " "
        else
            idx = (iter mod 9) + 1
            linea$ &= mid$(paleta$, idx, 1)
        end if
    next
    col = (abs(py) mod 6) + 9
    color col
    print linea$
next
color 7
end`,

  linspace_sym: `' Demo 9: Mallas Equiespaciadas (MXLINSPACE) y Simetria (MXSYM)
print "=== INTEGRACION NUMERICA Y SIMETRIA MATRICIAL (v0.8.4) ==="

' 1. Malla equiespaciada con MXLINSPACE: integral de f(x) = 4 / (1 + x^2) en [0, 1]
n = 101
ok = mxlinspace(x(), 0, 1, n)
h = x(1) - x(0)

area = 0
for i = 0 to n - 1
    fx = 4 / (1 + x(i) ^ 2)
    peso = iif(i = 0 or i = n - 1, 0.5, 1)
    area += peso * fx
next
pi_est = area * h

print "1. Aproximacion de PI con MXLINSPACE (n="; n; " puntos):"
print "   PI estimado = "; round(pi_est, 8); " | Error = "; abs(pi_est - pi)
print

' 2. Construccion de matriz simetrica S = B^T * B y potencia matricial MXPOW
ok = mxdim(B(), 2, 2)
B(0, 0) = 2 : B(0, 1) = 1
B(1, 0) = 1 : B(1, 1) = 3

ok = mxtrans(B(), BT())
ok = mxprod(BT(), B(), S())
ok = mxpow(S(), 2, S2())

print "2. Matriz S = B^T * B (Simetrica = "; mxsym(S()); "):"
mxprint S, "0.00"
print "   Potencia S^2 con MXPOW (Simetrica = "; mxsym(S2()); "):"
mxprint S2, "0.00"
end`,

  eigen_vander: `' Demo 10: Vandermonde, Cholesky y Autovalores (MXJACOBI) v0.8.4
print "=== ALGEBRA LINEAL AVANZADA EN es>BASIC (v0.8.4) ==="

' 1. Interpolacion polinomica exacta mediante Matriz de Vandermonde
' Puntos: (1, 6), (2, 11), (3, 18) -> Polinomio esperado: P(x) = 3 + 2x + x^2
dim px() = {1, 2, 3}
dim py() = {6, 11, 18}
ok = mxvander(px(), 2, V())
ok = mxsolve(V(), py(), coefs())
print "1. Polinomio interpolador P(x) = c0 + c1*x + c2*x^2:"
print "   Coeficientes: c0 = "; round(coefs(0), 4); ", c1 = "; round(coefs(1), 4); ", c2 = "; round(coefs(2), 4)
print

' 2. Autovalores y Autovectores (MXJACOBI) + Factorizacion de Cholesky
ok = mxdim(S(), 3, 3)
S(0,0)=2 : S(0,1)=-1 : S(0,2)=0
S(1,0)=-1: S(1,1)=2  : S(1,2)=-1
S(2,0)=0 : S(2,1)=-1 : S(2,2)=2

ok = mxjacobi(S(), vals(), vecs())
print "2. Autovalores de matriz tridiagonal (MXJACOBI):"
print "   lambda1 = "; round(vals(0), 6); " | lambda2 = "; round(vals(1), 6); " | lambda3 = "; round(vals(2), 6)

ok = mxcholesky(S(), L())
print "3. Factor triangular inferior de Cholesky (MXCHOLESKY):"
mxprint L, "0.0000"
end`,

  functional_bitwise: `' Demo 11: Programacion Funcional, Arrays Complejos y Bitwise (v0.9.0)
print "=== NOVEDADES DE es>BASIC v0.9.0 ==="

' 1. Programacion Funcional: @func, LAMBDA, CALLFUNC, MAP, FILTER y REDUCE
function esPrimo(n)
    local k
    if n < 2 then return 0
    for k = 2 to int(sqr(n))
        if n mod k = 0 then return 0
    next
    return 1
end function

dim nums() = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12}
filter nums(), @esPrimo, primos()
map primos(), lambda(p) -> p * p, primos_cuad()
suma_cuad = reduce(primos_cuad(), lambda(acc, v) -> acc + v, 0)

print "1. Primos (FILTER @esPrimo) : "; join$(primos(), ", ")
print "   Cuadrados (MAP LAMBDA)   : "; join$(primos_cuad(), ", ")
print "   Suma total (REDUCE)      : "; suma_cuad
print

' 2. Arrays de Complejos y Racionales Exactos
dim fasores(1) as complex
fasores(0) = rect(10, 0)
fasores(1) = rect(10, pi / 3)
print "2. Suma fasorial en array COMPLEX: "; (fasores(0) + fasores(1))
print "   Aproximacion PI (tol 0.01)    : "; rat(pi, 0.01); " | mod exacto: "; rmod(5/2r, 1r)
print

' 3. Operaciones a nivel de bits (64-bit Bitwise)
mascara = 0
mascara = bitset(mascara, 1)
mascara = bitset(mascara, 4)
mascara = bitset(mascara, 7)
print "3. Mascara binaria : "; bin$(mascara, 8); " (decimal: "; mascara; ", bits activos: "; popcount(mascara); ")"
print "   Desplazamientos : 1 << 5 = "; (1 << 5); " | 128 >> 3 = "; (128 >> 3)
end`,

  cientifica: `' Demo 12: Estadistica, Regresion, Calculo y Probabilidad (v0.9.1)
print "=== NOVEDADES DE es>BASIC v0.9.1 ==="

dim xs(4) = {1, 2, 3, 4, 5}
dim ys(4) = {5.1, 6.9, 9.2, 10.8, 13.1}
print "Media Y: "; mean(ys()); " | Mediana: "; median(ys()); " | Desv.Std: "; stdev(ys())
print "Recta regresion: y = "; round(linreg_m(xs(), ys()), 3); "x + "; round(linreg_b(xs(), ys()), 3)
print "Correlacion r: "; round(linreg_r(xs(), ys()), 5)
print "Integral sin(x) [0..pi]: "; trapz(@sin, 0, pi)
print "Raiz cos(x) [1..2]: "; root(@cos, 1, 2)
print "P(Z <= 1.96): "; normcdf(1.96); " | Gamma(0.5): "; gamma(0.5)
end`,

  music: `' Demo 13: Sintetizador Music Macro Language (PLAY) v0.9.2
print "=== SINTETIZADOR MML (PLAY) EN es>BASIC ==="
print "Reproduciendo melodia clasica (Frere Jacques)..."
play "T140 O4 L8 C D E C C D E C E F G4 E F G4"
play "G16 A16 G16 F16 E8 C8 G16 A16 G16 F16 E8 C8"
play "C8 <G8> C4 C8 <G8> C4"
print "Melodia enviada al sintetizador!"
end`,
};

const MANUAL_HTML = `
  <div class="search-bar" style="position:sticky; top:-18px; background:#161b22; padding:10px 0; z-index:10; border-bottom:1px solid #30363d;">
    <input type="text" id="manualSearch" placeholder="Filtrar comandos o temas del manual (ej. mxinv, rat, split)..." oninput="filterManualModal()">
    <button type="button" id="clearManualBtn" class="btn-clear" onclick="clearManualSearch()" style="display:none;">?</button>
  </div>
  <div id="manualSections">
    <div class="manual-block">
      <h3>1. Variables y Tipos de Datos</h3>
      <p>Los n&uacute;meros son <code>Double</code> (64-bit) por defecto. Las cadenas usan sufijo <code>$</code> o declaraci&oacute;n expl&iacute;cita <code>DIM t AS STRING</code>.</p>
      <pre>x = 42 : pi_aprox = 355/113r : z = 3 + 4i : activo = true
nombre$ = "es&gt;BASIC"
dim saludo as string : saludo = "Hola WebAssembly"</pre>
    </div>

    <div class="manual-block">
      <h3>2. Control de Flujo Estructurado y Cl&aacute;sico</h3>
      <pre>if x &gt; 10 then ... elseif x = 10 then ... else ... end if
for i = 1 to 10 step 2 ... next
for item in lista() ... next
while cond ... wend  |  do ... loop until cond
select case nota : case 90 to 100 : ... : case else : ... : end select</pre>
    </div>

    <div class="manual-block">
      <h3>3. Subrutinas, Funciones y &Aacute;mbito LOCAL</h3>
      <p>Soporta recursividad simple, ramificada y mutua con aislamiento de variables <code>LOCAL</code> y retorno mediante <code>RETURN expr</code> o asignaci&oacute;n al nombre de la funci&oacute;n.</p>
      <pre>sub saludar(persona$, veces)
    local i
    for i = 1 to veces : print i; ": Hola, "; persona$ : next
end sub

function factorial(n)
    local ant
    if n &lt;= 1 then return 1
    ant = factorial(n - 1)
    return n * ant
end function</pre>
    </div>

    <div class="manual-block">
      <h3>4. Estructuras (TYPE) y Datos Est&aacute;ticos (DATA / READ / RESTORE)</h3>
      <pre>type Punto : nombre$ : x : y : end type
dim p as Punto : p.nombre$ = "Origen" : p.x = 10 : p.y = 20

restore inicio_datos
read a, b, etiqueta$
inicio_datos:
data 100, 200, "Listo"</pre>
    </div>

    <div class="manual-block">
      <h3>5. Referencia R&aacute;pida de Funciones Integradas</h3>
      <ul>
        <li><b>Racionales y Complejos:</b> <code>1/3r</code>, <code>rat(a,b)</code>, <code>num()</code>, <code>den()</code>, <code>3+4i</code>, <code>cabs()</code>, <code>carg()</code>, <code>cexp()</code>, <code>csin()</code>, <code>csqrt()</code>.</li>
        <li><b>Matrices (MX*):</b> <code>mxdim()</code>, <code>mxzeros()</code>, <code>mxid()</code>, <code>mxones()</code>, <code>mxlinspace()</code>, <code>mxvander()</code>, <code>mxreshape()</code>, <code>mxsym()</code>, <code>mxprod()</code>, <code>mxpow()</code>, <code>mxouter()</code>, <code>mxinv()</code>, <code>mxdet()</code>, <code>mxsolve()</code>, <code>mxlu()</code>, <code>mxqr()</code>, <code>mxcholesky()</code>, <code>mxjacobi()</code>, <code>mxprint()</code>, <code>mat print</code>.</li>
        <li><b>Cadenas:</b> <code>left$()</code>, <code>right$()</code>, <code>mid$()</code> (lectura y mutaci&oacute;n directa), <code>instr()</code>, <code>rinstr()</code>, <code>split</code>, <code>join$()</code>, <code>replace$()</code>, <code>format$()</code>.</li>
        <li><b>Colecciones:</b> Arrays 1D/2D (<code>dim</code>, <code>redim preserve</code>, <code>push</code>, <code>pop</code>, <code>sort</code>) y Diccionarios (<code>dict</code>, <code>dset</code>, <code>dget$</code>, <code>keyexists</code>).</li>
      </ul>
    </div>
	
	<div class="manual-block">
      <h3>5. Referencia R&aacute;pida de Funciones Integradas</h3>
      <ul>
        <li><b>Racionales y Complejos:</b> <code>1/3r</code>, <code>rat(a,b)</code>, <code>rat(x, tol)</code>, <code>rmod()</code>, <code>num()</code>, <code>den()</code>, <code>3+4i</code>, <code>cabs()</code>, <code>carg()</code>, <code>cexp()</code>, <code>csin()</code>, <code>csqrt()</code>, <code>as complex</code>, <code>as rational</code>.</li>
        <li><b>Matrices (MX*):</b> <code>mxdim()</code>, <code>mxzeros()</code>, <code>mxid()</code>, <code>mxones()</code>, <code>mxlinspace()</code>, <code>mxvander()</code>, <code>mxreshape()</code>, <code>mxsym()</code>, <code>mxprod()</code>, <code>mxpow()</code>, <code>mxouter()</code>, <code>mxinv()</code>, <code>mxdet()</code>, <code>mxsolve()</code>, <code>mxlu()</code>, <code>mxqr()</code>, <code>mxcholesky()</code>, <code>mxjacobi()</code>, <code>mxprint()</code>, <code>mat print</code>.</li>
        <li><b>Cadenas:</b> <code>left$()</code>, <code>right$()</code>, <code>mid$()</code> (lectura y mutaci&oacute;n directa), <code>instr()</code>, <code>rinstr()</code>, <code>split</code>, <code>join$()</code>, <code>replace$()</code>, <code>format$()</code>.</li>
        <li><b>Colecciones y Dict:</b> Arrays 1D/2D (<code>dim</code>, <code>redim preserve</code>, <code>push</code>, <code>pop</code>, <code>unshift</code>, <code>shift</code>, <code>sort</code>, <code>unique</code>, <code>count()</code>) y Diccionarios (<code>dict</code>, <code>dset</code>, <code>dget$</code>, <code>dvals</code>, <code>dmerge</code>, <code>keyexists</code>).</li>
        <li><b>Funcional y Bits:</b> <code>@func</code>, <code>lambda(x) -&gt; expr</code>, <code>callfunc()</code>, <code>map</code>, <code>filter</code>, <code>reduce()</code>, <code>shl/&lt;&lt;</code>, <code>shr/&gt;&gt;</code>, <code>band</code>, <code>bor</code>, <code>bxor</code>, <code>bnot</code>, <code>bitget()</code>, <code>bitset()</code>, <code>bitclear()</code>, <code>bittoggle()</code>, <code>popcount()</code>.</li>
      </ul>
    </div>

  </div>
`;

const QB_COLORS = [
  "#000000",
  "#0000AA",
  "#00AA00",
  "#00AAAA",
  "#AA0000",
  "#AA00AA",
  "#AA5500",
  "#CCCCCC",
  "#555555",
  "#5555FF",
  "#55FF55",
  "#55FFFF",
  "#FF5555",
  "#FF55FF",
  "#FFFF55",
  "#FFFFFF",
];

window.ebsCurrentColor = 7;
window.ebsPendingKey = "";

window.ebsAudioCtx = null;
window.ebsAudioNextTime = 0;
window.ebsActiveOscs = [];

window.ebsStopAudio = function () {
  window.ebsAudioNextTime = 0;
  window.ebsActiveOscs.forEach((osc) => {
    try {
      osc.stop();
      osc.disconnect();
    } catch (e) {}
  });
  window.ebsActiveOscs = [];
};

window.ebsPlayTone = function (freq, durationMs, delayOnly) {
  try {
    if (!window.ebsAudioCtx) {
      window.ebsAudioCtx = new (window.AudioContext || window.webkitAudioContext)();
    }
    const ctx = window.ebsAudioCtx;
    if (ctx.state === "suspended") ctx.resume();

    const now = ctx.currentTime;
    if (window.ebsAudioNextTime < now) {
      window.ebsAudioNextTime = now;
    }

    const durSec = Math.max(0.001, durationMs / 1000.0);
    const startTime = window.ebsAudioNextTime;
    window.ebsAudioNextTime += durSec;

    if (delayOnly || freq < 20) return;

    const osc = ctx.createOscillator();
    const gain = ctx.createGain();
    osc.type = "square";
    osc.frequency.setValueAtTime(freq, startTime);

    // Envolvente suave para evitar "clics" entre notas MML
    gain.gain.setValueAtTime(0.001, startTime);
    gain.gain.exponentialRampToValueAtTime(0.08, startTime + 0.008);
    gain.gain.setValueAtTime(0.08, Math.max(startTime + 0.008, startTime + durSec - 0.01));
    gain.gain.exponentialRampToValueAtTime(0.0001, startTime + durSec);

    osc.connect(gain);
    gain.connect(ctx.destination);

    osc.start(startTime);
    osc.stop(startTime + durSec);
    window.ebsActiveOscs.push(osc);
    osc.onended = () => {
      window.ebsActiveOscs = window.ebsActiveOscs.filter((o) => o !== osc);
    };
  } catch (e) {}
};

window.ebsCurrentHtmlAudio = null;
window.ebsCurrentHtmlAudioUrl = null;

window.ebsStopHtmlAudio = function () {
  if (window.ebsCurrentHtmlAudio) {
    try {
      window.ebsCurrentHtmlAudio.pause();
      window.ebsCurrentHtmlAudio.currentTime = 0;
    } catch (e) {}
    window.ebsCurrentHtmlAudio = null;
  }
  if (window.ebsCurrentHtmlAudioUrl) {
    try {
      URL.revokeObjectURL(window.ebsCurrentHtmlAudioUrl);
    } catch (e) {}
    window.ebsCurrentHtmlAudioUrl = null;
  }
};

window.ebsPlaySound = function (path, mode) {
  window.ebsStopHtmlAudio();
  if (!path) return;

  try {
    let url = path;
    // Si el archivo existe en el sistema de archivos virtual FS de Emscripten
    if (typeof wasmModule !== "undefined" && wasmModule && wasmModule.FS) {
      try {
        const data = wasmModule.FS.readFile(path);
        const ext = path.toLowerCase().endsWith(".mp3") ? "audio/mpeg" : "audio/wav";
        const blob = new Blob([data], { type: ext });
        url = URL.createObjectURL(blob);
        window.ebsCurrentHtmlAudioUrl = url;
      } catch (fsErr) {
        // Si no está en FS, intenta cargarlo como URL relativa del servidor
      }
    }

    const audio = new Audio(url);
    audio.loop = mode === "loop";
    window.ebsCurrentHtmlAudio = audio;
    audio.onended = () => {
      if (!audio.loop) window.ebsStopHtmlAudio();
    };
    audio.play().catch((e) => console.warn("Audio bloqueado o no encontrado:", e));
  } catch (e) {
    console.warn("Error en ebsPlaySound:", e);
  }
};

const consoleEl = document.getElementById("console");
const statusEl = document.getElementById("status");
const btnRun = document.getElementById("btnRun");
const editorEl = document.getElementById("editor");

editorEl.value = EXAMPLES.math;

const urlParams = new URLSearchParams(window.location.search);
if (urlParams.has("code")) {
  editorEl.value = urlParams.get("code");
}

function loadExample(key) {
  if (EXAMPLES[key]) editorEl.value = EXAMPLES[key];
}

function escapeHtml(str) {
  return str.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}

async function openDocModal(type) {
  const modal = document.getElementById("docModal");
  const titleEl = document.getElementById("modalTitle");
  const bodyEl = document.getElementById("modalBody");

  if (type === "manual") {
    titleEl.textContent = "Manual R\u00e1pido de es>BASIC v0.9.2";
    bodyEl.innerHTML = MANUAL_HTML;
    modal.style.display = "flex";
    const searchInput = document.getElementById("manualSearch");
    if (searchInput) searchInput.focus();
    return;
  }

  titleEl.textContent = "Gram\u00e1tica Formal (ebnf.md)";
  bodyEl.innerHTML = "<p>Cargando ebnf.md...</p>";
  modal.style.display = "flex";

  try {
    const resp = await fetch("ebnf.md");
    if (!resp.ok) throw new Error("HTTP " + resp.status);
    const text = await resp.text();
    bodyEl.innerHTML = "<pre>" + escapeHtml(text) + "</pre>";
  } catch (err) {
    bodyEl.innerHTML =
      "<p>No se pudo cargar <code>ebnf.md</code> en modo local (abre la web mediante un servidor HTTP local como <code>python -m http.server</code>).</p>";
  }
}

function closeDocModal() {
  document.getElementById("docModal").style.display = "none";
}

function clearConsole() {
  consoleEl.innerHTML = "";
  window.ebsCurrentColor = 7;
  lineSpans = [];
  curSpanColor = null;
  curSpanText = "";
  curSpanBytes = [];
}

function appendOutput(text, isErr) {
  if (isErr) {
    const span = document.createElement("span");
    span.style.color = "#ff5555";
    span.textContent = text + "\n";
    consoleEl.appendChild(span);
    consoleEl.scrollTop = consoleEl.scrollHeight;
    return;
  }

  const parts = String(text).split(/<<EBS_COL:(\d+)>>/);
  for (let i = 0; i < parts.length; i++) {
    if (i % 2 === 1) {
      window.ebsCurrentColor = parseInt(parts[i], 10) & 15;
    } else if (parts[i].length > 0) {
      const span = document.createElement("span");
      span.style.color = QB_COLORS[window.ebsCurrentColor] || "#cccccc";
      span.textContent = parts[i];
      consoleEl.appendChild(span);
    }
  }
  consoleEl.appendChild(document.createTextNode("\n"));
  consoleEl.scrollTop = consoleEl.scrollHeight;
}

let wasmModule = null;
let lineSpans = [];
let curSpanColor = null;
let curSpanText = "";
const utf8Dec = new TextDecoder("utf-8");
let curSpanBytes = [];

const commitSpan = () => {
  if (curSpanBytes.length > 0) {
    lineSpans.push({
      color: curSpanColor,
      text: utf8Dec.decode(new Uint8Array(curSpanBytes)),
    });
    curSpanBytes = [];
  }
};

const initWasmModule =
  typeof createEsBasicModule === "function"
    ? createEsBasicModule
    : typeof createEdBasicModule === "function"
      ? createEdBasicModule
      : null;

if (!initWasmModule) {
  statusEl.textContent = "Error: JS de WASM no cargado";
  appendOutput(
    "No se encontró el cargador de WebAssembly (revisa que esbasic.js esté incluido antes de app.js).",
    true,
  );
} else {
  initWasmModule({
    locateFile: (path) => (path.endsWith(".wasm") ? "esbasic.wasm?v=0.9.2" : path),
    print: (txt) => appendOutput(txt, false),
    printErr: (txt) => appendOutput(txt, true),
  })
    .then((mod) => {
      wasmModule = mod;
      statusEl.textContent = "WASM Listo";
      statusEl.classList.remove("loading");
      btnRun.disabled = false;
    })
    .catch((err) => {
      statusEl.textContent = "Error cargando WASM";
      appendOutput("No se pudo inicializar WebAssembly: " + err, true);
    });
}

function filterManualModal() {
  const input = document.getElementById("manualSearch");
  const clearBtn = document.getElementById("clearManualBtn");
  if (!input) return;

  const query = input.value.toLowerCase().trim();
  clearBtn.style.display = query ? "inline-block" : "none";

  document.querySelectorAll("#manualSections .manual-block").forEach((block) => {
    block.querySelectorAll("code").forEach((c) => {
      c.classList.toggle("match", Boolean(query && c.textContent.toLowerCase().includes(query)));
    });
    block.style.display = !query || block.textContent.toLowerCase().includes(query) ? "" : "none";
  });
}

function clearManualSearch() {
  const input = document.getElementById("manualSearch");
  if (!input) return;
  input.value = "";
  filterManualModal();
  input.focus();
}

function runBasic() {
  if (!wasmModule) return;
  if (window.ebsStopAudio) window.ebsStopAudio();
  if (window.ebsStopHtmlAudio) window.ebsStopHtmlAudio();
  clearConsole();
  window.ebsPendingKey = "";
  const code = editorEl.value;
  wasmModule.FS.writeFile("/programa.ebs", code);

  const arg0 = wasmModule.stringToNewUTF8("esbasic");
  const arg1 = wasmModule.stringToNewUTF8("/programa.ebs");
  const argv = wasmModule._malloc(8);
  wasmModule.setValue(argv, arg0, "i32");
  wasmModule.setValue(argv + 4, arg1, "i32");

  try {
    wasmModule._main(2, argv);
  } catch (e) {
    if (e && e.name !== "ExitStatus") {
      appendOutput("Error WASM: " + e, true);
    }
  } finally {
    if (typeof wasmModule._free === "function") {
      wasmModule._free(arg0);
      wasmModule._free(arg1);
      wasmModule._free(argv);
    }
  }
}

window.addEventListener(
  "keydown",
  (e) => {
    if (e.key === "F5" || (e.ctrlKey && e.key === "Enter")) {
      e.preventDefault();
      e.stopPropagation();
      if (!btnRun.disabled) runBasic();
      return;
    }
    if (document.activeElement === btnRun && (e.key === "Enter" || e.key === " ")) {
      e.preventDefault();
      if (!btnRun.disabled) runBasic();
      return;
    }
    if (e.key === "Escape") {
      closeDocModal();
      return;
    }
    if (document.activeElement !== editorEl) {
      if (e.key.length === 1) window.ebsPendingKey = e.key;
      else if (e.key === "Enter") window.ebsPendingKey = "\r";
      else if (e.key === "Escape") window.ebsPendingKey = "\x1b";
    }
  },
  { capture: true },
);

editorEl.addEventListener("keydown", (e) => {
  if (e.key === "Tab") {
    e.preventDefault();
    const start = editorEl.selectionStart;
    const end = editorEl.selectionEnd;
    editorEl.value = editorEl.value.substring(0, start) + "    " + editorEl.value.substring(end);
    editorEl.selectionStart = editorEl.selectionEnd = start + 4;
  }
});
