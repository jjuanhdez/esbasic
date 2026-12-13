' e_math.bi - Biblioteca Matemática, Científica, Estadística y Probabilística

/'
Módulo de funciones matemáticas escalares para es>BASIC v0.9.3:
- Aritmética, redondeo e interpolación: Abs, Sgn, Sqr/SQRT, Int/FLOOR, CEIL,
Fix, Frac, REMAINDER, ROUND, MIN, MAX, LERP y CLAMP.
- Trigonometría directa e inversa: Sin, Cos, Tan, Asin, Acos, Atn/ATAN, ATAN2.
- Exponenciales, logaritmos e hiperbólicas: Exp, Log/LN (Base e o arbitraria),
LOG10 y TANH.
- Inspección IEEE 754 portable: ISNAN e ISINF (máscara de bits de 64 bits).
- Estadística descriptiva, cuantiles y regresión: MEAN, MEDIAN, STDEV, Var,
MODE, PERCENTILE, QUARTILE, IQR, LINREG_M, LINREG_B, LINREG_R y LINREG_Y.
- Combinatoria y polinomios: FACT, PERM, COMB y POLYVAL (Horner).
- Teoría de números (64-Bit): GCD, LCM, ISPRIME, NEXTPRIME, MODPOW, TOTIENT,
MODINV, FIB y PRIMEFACTORS.
- Cálculo numérico, especiales y probabilidad: TRAPZ, GAMMA, LGAMMA, BETA,
LBETA, ERF, ERFC, NORMPDF, NORMCDF, NORMINV, BINOMPDF, BINOMCDF, POISSPDF
y POISSCDF.
'/

'#include once "e_types.bi"

' --- DECLARACIONES ANTICIPADAS OBLIGATORIAS ---
Declare Function mathInf_() As Double
Declare Function mathNan_() As Double
'Declare Function mathAbs_(x As Double) As Double
'Declare Function mathSgn_(x As Double) As Double
'Declare Function mathSqrt_(x As Double) As Double
'Declare Function mathMin_(vals() As Double, cnt As Integer) As Double
'Declare Function mathMax_(vals() As Double, cnt As Integer) As Double

'Declare Function mathFloor_(x As Double) As Double
'Declare Function mathCeil_(x As Double) As Double
'Declare Function mathFix_(x As Double) As Double
'Declare Function mathFrac_(x As Double) As Double
'Declare Function mathRound_(x As Double, decPlaces As Integer = 0) As Double
'Declare Function mathRemainder_(a As Double, b As Double) As Double

'Declare Function mathSin_(x As Double) As Double
'Declare Function mathCos_(x As Double) As Double
'Declare Function mathTan_(x As Double) As Double
'Declare Function mathAsin_(x As Double) As Double
'Declare Function mathAcos_(x As Double) As Double
'Declare Function mathAtan_(x As Double) As Double
'Declare Function mathAtan2_(y As Double, x As Double) As Double

'Declare Function mathLog_(x As Double, baseVal As Double = 0, hasBase As Boolean = False) As Double
'Declare Function mathLog10_(x As Double) As Double
'Declare Function mathSinh_(x As Double) As Double
'Declare Function mathCosh_(x As Double) As Double
'Declare Function mathTanh_(x As Double) As Double
Declare Function mathIsNan_(x As Double) As Boolean 
Declare Function mathIsInf_(x As Double) As Boolean
Declare Function mathIsFinite_(x As Double) As Boolean

'Declare Private Sub mathSortPtr_(arr As Double Ptr, cnt As Integer)
'Declare Function mathMean_(vals As Double Ptr, cnt As Integer) As Double
'Declare Function mathMedian_(vals As Double Ptr, cnt As Integer) As Double
'Declare Function mathStdev_(vals As Double Ptr, cnt As Integer) As Double
'Declare Function mathFact_(nVal As Double) As Double
'Declare Function mathPerm_(nVal As Double, rVal As Double) As Double
'Declare Function mathComb_(nVal As Double, rVal As Double) As Double
'Declare Function mathPolyval_(x As Double, coefs As Double Ptr, cnt As Integer) As Double
'Declare Function mathVar_(vals As Double Ptr, cnt As Integer) As Double
'Declare Function mathMode_(vals As Double Ptr, cnt As Integer) As Double

'Declare Function mathPercentile_(p As Double, vals As Double Ptr, cnt As Integer) As Double
'Declare Function mathQuartile_(qVal As Double, vals As Double Ptr, cnt As Integer) As Double
'Declare Function mathIqr_(vals As Double Ptr, cnt As Integer) As Double
'Declare Sub mathLinRegCore_(xs As Double Ptr, ys As Double Ptr, cnt As Integer, _
'Declare Function mathLinRegM_(xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double
'Declare Function mathLinRegB_(xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double
'Declare Function mathLinRegR_(xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double
'Declare Function mathLinRegY_(xPred As Double, xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double

'Declare Function mathGcd2_(valA As Longint, valB As Longint) As Longint
'Declare Function mathLcm2_(valA As Longint, valB As Longint) As Longint
'Declare Function mathGcd_(vals As Double Ptr, cnt As Integer) As Double
'Declare Function mathLcm_(vals As Double Ptr, cnt As Integer) As Double
'Declare Function mathIsPrime_(nVal As Double) As Boolean
'Declare Function mathNextPrime_(nVal As Double) As Double
'Declare Function mathModPow_(baseVal As Double, expVal As Double, modVal As Double) As Double
'Declare Function mathTotient_(nVal As Double) As Double

'Declare Function mathTrapzUniform_(ys As Double Ptr, cnt As Integer, dx As Double) As Double
'Declare Function mathTrapzXY_(xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double


' 1. FUNCIONES ARITMÉTICAS, REDONDEO Y EXTREMOS (MIN / MAX)

Function mathAbs_(x As Double) As Double
    Return Abs(x)
End Function

Function mathSgn_(x As Double) As Double
    Return Sgn(x)
End Function

Function mathSqrt_(x As Double) As Double
    If Not mathIsFinite_(x) Then
        If mathIsInf_(x) Andalso x > 0.0 Then Return x
        Return mathNan_()
    End If
    
    If x < 0 Then
        'Print "Domain error in SQR/SQRT (negative argument)"
        Return mathNan_()  '0.0
    End If
    Return Sqr(x)
End Function

' Mayor entero <= x (piso matemático)
Function mathFloor_(x As Double) As Double
    If mathIsNan_(x) Orelse mathIsInf_(x) Then Return x
    Return Int(x)
End Function

' Menor entero >= x (techo matemático)
Function mathCeil_(x As Double) As Double
    If mathIsNan_(x) Orelse mathIsInf_(x) Then Return x
    Dim f As Double = Int(x)
    Return Iif(f < x, f + 1.0, f)
End Function

' Truncamiento hacia cero (parte entera)
Function mathFix_(x As Double) As Double
    If mathIsNan_(x) Orelse mathIsInf_(x) Then Return x
    Return Fix(x)
End Function

' Parte fraccionaria con el signo de x: frac(x) = x - fix(x)
Function mathFrac_(x As Double) As Double
    If mathIsNan_(x) Orelse mathIsInf_(x) Then Return x
    Return x - Fix(x)
End Function

' Resto en punto flotante: x - y * fix(x / y)
Function mathRemainder_(x As Double, y As Double) As Double
    If y = 0.0 Then Return mathNan_()
    Return x - y * Fix(x / y)
End Function

' Redondeo simétrico a decPlaces decimales (por defecto 0)
'' Redondeo simétrico alejando de cero en .5 (estilo BASIC estándar)
Function mathRound_(x As Double, decPlaces As Integer = 0) As Double
    If Not mathIsFinite_(x) Then
        If mathIsInf_(x) Then Return x
        Return mathNan_()
    End If
    
    If decPlaces < 0 Then Return mathNan_()
    If decPlaces > 15 Then Return x  ' En Double no hay precisión real más allá de 15-17 dígitos decimales.
    If decPlaces = 0 Then Return Fix(x + Sgn(x) * 0.5)
    
    Dim scalePow As Double = 10.0 ^ decPlaces
    Dim scaled As Double = x * scalePow
    If Not mathIsFinite_(scaled) Then Return x
    
    Dim eps As Double = Abs(scaled) * 2.220446049250313e-16
    Dim rounded As Double = Fix(scaled)
    
    If Abs(scaled - rounded) >= 0.5 - eps Then rounded += Sgn(scaled)
    Return rounded / scalePow
End Function

Function mathMin_(vals() As Double, cnt As Integer) As Double
    If cnt <= 0 Then Return 0.0
    
    Dim best As Double = vals(0)
    For i As Integer = 1 To cnt - 1
        If vals(i) < best Then best = vals(i)
    Next
    
    Return best
End Function

Function mathMax_(vals() As Double, cnt As Integer) As Double
    If cnt <= 0 Then Return 0.0
    
    Dim best As Double = vals(0)
    For i As Integer = 1 To cnt - 1
        If vals(i) > best Then best = vals(i)
    Next
    
    Return best
End Function


' 2. TRIGONOMETRÍA DIRECTA E INVERSA (RADIANES)

Function mathSin_(x As Double) As Double
    Return Sin(x)
End Function

Function mathCos_(x As Double) As Double
    Return Cos(x)
End Function

Function mathTan_(x As Double) As Double
    Return Tan(x)
End Function

Function mathAsin_(x As Double) As Double
    If x < -1.0 Or x > 1.0 Then Return mathNan_()
    Return Asin(x)
End Function

Function mathAcos_(x As Double) As Double
    If x < -1.0 Or x > 1.0 Then Return mathNan_()
    Return Acos(x)
End Function

Function mathAtan_(x As Double) As Double
    Return Atn(x)
End Function

Function mathAtan2_(y As Double, x As Double) As Double
    Return Atan2(y, x)
End Function


' 3. EXPONENCIALES, LOGARITMOS E HIPERBÓLICAS

Function mathExp_(x As Double) As Double
    Return Exp(x)
End Function

' Logaritmo natural ln(x) o en base arbitraria log_b(x) = ln(x) / ln(b)
Function mathLog_(x As Double, baseVal As Double = 0.0, hasBase As Boolean = False) As Double
    If x <= 0.0 Then Return mathNan_()
    If Not hasBase Then Return Log(x)
    If baseVal <= 0.0 Or baseVal = 1.0 Then Return mathNan_()
    Return Log(x) / Log(baseVal)
End Function

Function mathLog10_(x As Double) As Double
    Const INV_LN10 As Double = 0.43429448190325182765
    If x <= 0.0 Then Return mathNan_()
    Return Log(x) * INV_LN10
End Function

' Tangente hiperbólica estable sin overflow para |x| > 20
Function mathTanh_(x As Double) As Double
    If x > 20.0 Then Return 1.0
    If x < -20.0 Then Return -1.0
    Dim e2x As Double = Exp(2.0 * x)
    Return (e2x - 1.0) / (e2x + 1.0)
End Function


' 4. Comprobación de valores especiales IEEE 754 (NaN / Inf) (ISNAN / ISINF)
' En IEEE 754 (Double de 64 bits), un valor es NaN cuando los 11 bits de exponente están a 
' 1 (&H7FF0000000000000ULL) y la mantisa de 52 bits es distinta de 0 (&H000FFFFFFFFFFFFFULL)
' Union IEEE 754 de 64 bits (portable entre Little-Endian y Big-Endian)
Private Union IeeeDouble64
d As Double
u As Ulongint
End Union

Function mathInf_() As Double
    Dim conv As IeeeDouble64
    conv.u = &H7FF0000000000000ULL
    Return conv.d
End Function

' Genera un Quiet NaN estándar IEEE 754 sin provocar división por cero
Function mathNan_() As Double
    Dim conv As IeeeDouble64
    conv.u = &H7FF8000000000000ULL
    Return conv.d
End Function

'' Comprueba si un Double es NaN inspeccionando sus bits (inmune a optimizaciones)
Function mathIsNan_(x As Double) As Boolean
    Dim conv As IeeeDouble64
    conv.d = x
    Dim expBits As Ulongint = conv.u And &H7FF0000000000000ULL
    Dim mantBits As Ulongint = conv.u And &H000FFFFFFFFFFFFFULL
    If expBits = &H7FF0000000000000ULL Andalso mantBits <> 0ULL Then
        Return True ' -1 True en BASIC
    End If
    Return False ' 0 False en BASIC
End Function

Function mathIsInf_(x As Double) As Boolean
    Dim conv As IeeeDouble64
    conv.d = x
    
    Dim expBits As Ulongint = conv.u And &H7FF0000000000000ULL
    Dim mantBits As Ulongint = conv.u And &H000FFFFFFFFFFFFFULL
    
    Return (expBits = &H7FF0000000000000ULL) Andalso (mantBits = 0ULL)
End Function

Function mathIsFinite_(x As Double) As Boolean
    Return (Not mathIsNan_(x)) Andalso (Not mathIsInf_(x))
End Function

' 5. ESTADÍSTICA, COMBINATORIA y POLINOMIOS
' Ordenación iterativa ligera (Shell Sort) sobre puntero para evitar recursión y copias extra
Private Sub mathSortPtr_(arr As Double Ptr, cnt As Integer)
    Dim As Integer gap = cnt \ 2, i, j
    Dim As Double temp
    
    While gap > 0
        For i = gap To cnt - 1
            temp = arr[i]
            j = i
            While j >= gap Andalso arr[j - gap] > temp
                arr[j] = arr[j - gap]
                j -= gap
            Wend
            arr[j] = temp
        Next i
        gap \= 2
    Wend
End Sub

' --- Media aritmética: MEAN(x1, x2, ...) o sobre array ---
Function mathMean_(vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Orelse cnt <= 0 Then Return mathNan_()
    If cnt <= 0 Then Return mathNan_()
    
    Dim suma As Double = 0.0
    For i As Integer = 0 To cnt - 1
        suma += vals[i]
    Next
    
    Return suma / Cdbl(cnt)
End Function

' --- Mediana: median(x1, x2, ...) o median(array) (trabaja sobre copia temporal) ---
Function mathMedian_(vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Or cnt <= 0 Then Return mathNan_()
    If cnt = 1 Then Return vals[0]
    
    Dim copia As Double Ptr = Callocate(cnt * Sizeof(Double))
    If copia = 0 Then Return mathNan_()
    
    For i As Integer = 0 To cnt - 1
        copia[i] = vals[i]
    Next
    
    mathSortPtr_(copia, cnt)
    
    Dim mitad As Integer = cnt \ 2
    Dim res As Double
    If (cnt And 1) = 1 Then
        res = copia[mitad]
    Else
        res = (copia[mitad - 1] + copia[mitad]) * 0.5
    End If
    
    Deallocate(copia)
    Return res
End Function

' --- Desviación estándar muestral (n - 1): STDEV(x1, x2, ...) ---
Function mathStdev_(vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Orelse cnt <= 1 Then Return mathNan_()
    If cnt <= 1 Then Return mathNan_()
    
    Dim media As Double = mathMean_(vals, cnt)
    Dim sumaCuad As Double = 0.0
    Dim diff As Double
    For i As Integer = 0 To cnt - 1
        diff = vals[i] - media
        sumaCuad += diff * diff
    Next
    
    Return Sqr(sumaCuad / Cdbl(cnt - 1))
End Function

' --- Factorial iterativo: FACT(n) ---
' Soporta hasta n = 170 sin overflow IEEE 754.
' Para n > 170 devuelve +Infinito.
Function mathFact_(nVal As Double) As Double
    If mathIsNan_(nVal) Orelse mathIsInf_(nVal) Then Return mathNan_()
    If nVal < 0.0 Orelse nVal <> Int(nVal) Then Return mathNan_()
    If nVal > 170.0 Then Return mathInf_()  '1.0 / 0.0 ' +Inf IEEE 754
    
    Dim n As Integer = Int(nVal)
    If n <= 1 Then Return 1.0
    
    Dim res As Double = 1.0
    For i As Integer = 2 To n
        res *= Cdbl(i)
    Next
    Return res
End Function

' --- Permutaciones nPr: PERM(n, r) ---
Function mathPerm_(nVal As Double, rVal As Double) As Double
    If mathIsNan_(nVal) Orelse mathIsInf_(nVal) Then Return mathNan_()
    If mathIsNan_(rVal) Orelse mathIsInf_(rVal) Then Return mathNan_()
    
    If nVal < 0.0 Orelse rVal < 0.0 Orelse rVal > nVal Then Return mathNan_()
    If nVal <> Int(nVal) Orelse rVal <> Int(rVal) Then Return mathNan_()
    
    If rVal = 0.0 Then Return 1.0
    If rVal > 170.0 Then Return mathInf_()
    
    Dim r As Integer = Int(rVal)
    Dim res As Double = 1.0
    For i As Integer = 0 To r - 1
        res *= (nVal - Cdbl(i))
        If mathIsInf_(res) Then Return res
    Next
    Return res
End Function

' --- Combinaciones nCr: COMB(n, r) (algoritmo multiplicativo sin desbordamiento intermedio) ---
Function mathComb_(nVal As Double, rVal As Double) As Double
    If mathIsNan_(nVal) Orelse mathIsInf_(nVal) Then Return mathNan_()
    If mathIsNan_(rVal) Orelse mathIsInf_(rVal) Then Return mathNan_()
    
    If nVal < 0.0 Orelse rVal < 0.0 Orelse rVal > nVal Then Return mathNan_()
    If nVal <> Int(nVal) Orelse rVal <> Int(rVal) Then Return mathNan_()
    
    If rVal = 0.0 Orelse rVal = nVal Then Return 1.0
    
    ' C(n, r) = C(n, n - r)
    If rVal > nVal / 2.0 Then rVal = nVal - rVal
    If rVal > 514.0 Then Return mathInf_()
    
    Dim r As Integer = Int(rVal)
    Dim res As Double = 1.0
    
    For i As Integer = 1 To r
        res = res * (nVal - Cdbl(i) + 1.0) / Cdbl(i)
        If mathIsInf_(res) Then Return res
    Next
    Return res
End Function

' --- Evaluación de polinomio por Método de Horner: POLYVAL(x, c0, c1, ..., cn) ---
' c(0) es el coeficiente de mayor grado: c0*x^n + c1*x^(n-1) + ... + cn
Function mathPolyval_(x As Double, coefs As Double Ptr, cnt As Integer) As Double
    If coefs = 0 Orelse cnt <= 0 Then Return mathNan_()
    If cnt <= 0 Then Return 0.0
    
    Dim res As Double = coefs[0]
    For i As Integer = 1 To cnt - 1
        res = res * x + coefs[i]
    Next
    
    Return res
End Function

' --- Varianza muestral (n - 1): var(x1, x2, ...) o var(array) ---
Function mathVar_(vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Or cnt <= 1 Then Return mathNan_()
    
    Dim media As Double = mathMean_(vals, cnt)
    Dim sumaCuad As Double = 0.0
    Dim diff As Double
    
    For i As Integer = 0 To cnt - 1
        diff = vals[i] - media
        sumaCuad += diff * diff
    Next
    
    Return sumaCuad / Cdbl(cnt - 1)
End Function

' --- Moda estadística: mode(x1, x2, ...) o mode(array) ---
' Ordena una copia temporal en O(n log n) para contar frecuencias sin usar memoria extra
Function mathMode_(vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Or cnt <= 0 Then Return mathNan_()
    If cnt = 1 Then Return vals[0]
    
    Dim copia As Double Ptr = Callocate(cnt * Sizeof(Double))
    If copia = 0 Then Return mathNan_()
    For i As Integer = 0 To cnt - 1
        copia[i] = vals[i]
    Next
    
    mathSortPtr_(copia, cnt)
    
    Dim modaVal As Double = copia[0]
    Dim maxFreq As Integer = 1
    Dim currFreq As Integer = 1
    
    For i As Integer = 1 To cnt - 1
        If Abs(copia[i] - copia[i - 1]) <= 1e-12 Then
            currFreq += 1
        Else
            If currFreq > maxFreq Then
                maxFreq = currFreq
                modaVal = copia[i - 1]
            End If
            currFreq = 1
        End If
    Next
    
    If currFreq > maxFreq Then
        maxFreq = currFreq
        modaVal = copia[cnt - 1]
    End If
    
    Deallocate(copia)
    Return modaVal
End Function


' 6. PERCENTILES, CUARTILES Y REGRESIÓN LINEAL

' --- Percentil p (0 <= p <= 100) mediante interpolación lineal estándar (R-7 / NumPy) ---
Function mathPercentile_(p As Double, vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Orelse cnt <= 0 Then Return mathNan_()
    If mathIsNan_(p) Orelse mathIsInf_(p) Then Return mathNan_()
    If p < 0.0 Or p > 100.0 Then Return mathNan_()
    If cnt = 1 Then Return vals[0]
    
    Dim copia As Double Ptr = Callocate(cnt * Sizeof(Double))
    If copia = 0 Then Return mathNan_()
    For i As Integer = 0 To cnt - 1
        copia[i] = vals[i]
    Next
    
    mathSortPtr_(copia, cnt)
    
    Dim posIdx As Double = (p / 100.0) * Cdbl(cnt - 1)
    Dim lo As Integer = Int(posIdx)
    Dim hi As Integer = lo + 1
    Dim fracci As Double = posIdx - Cdbl(lo)
    
    Dim res As Double
    If hi >= cnt Then
        res = copia[cnt - 1]
    Else
        res = copia[lo] + fracci * (copia[hi] - copia[lo])
    End If
    
    Deallocate(copia)
    Return res
End Function

' --- Cuartil q (0 = Min, 1 = Q1, 2 = Mediana, 3 = Q3, 4 = Max) ---
Function mathQuartile_(qVal As Double, vals As Double Ptr, cnt As Integer) As Double
    If mathIsNan_(qVal) Orelse mathIsInf_(qVal) Then Return mathNan_()
    If qVal < 0.0 Orelse qVal > 4.0 Orelse qVal <> Int(qVal) Then Return mathNan_()
    
    Dim q As Integer = Int(qVal)
    Return mathPercentile_(Cdbl(q) * 25.0, vals, cnt)
End Function

' --- Rango Intercuartílico: IQR = Q3 - Q1 ---
Function mathIqr_(vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Or cnt <= 0 Then Return mathNan_()
    Dim q1 As Double = mathPercentile_(25.0, vals, cnt)
    Dim q3 As Double = mathPercentile_(75.0, vals, cnt)
    If mathIsInf_(q1) <> 0 Or mathIsInf_(q3) <> 0 Then Return mathNan_()
    Return q3 - q1
End Function

' --- Núcleo de Regresión Lineal Simple (una sola pasada estable para m, b y r) ---
Private Sub mathLinRegCore_(xs As Double Ptr, ys As Double Ptr, cnt As Integer, _
    Byref mOut As Double, Byref bOut As Double, Byref rOut As Double)
    mOut = mathNan_()
    bOut = mathNan_()
    rOut = mathNan_()
    
    If xs = 0 Or ys = 0 Or cnt < 2 Then Exit Sub
    
    Dim As Double sumX = 0.0, sumY = 0.0
    For i As Integer = 0 To cnt - 1
        sumX += xs[i]
        sumY += ys[i]
    Next
    Dim As Double meanX = sumX / Cdbl(cnt)
    Dim As Double meanY = sumY / Cdbl(cnt)
    
    Dim As Double sxx = 0.0, syy = 0.0, sxy = 0.0
    Dim As Double dx, dy
    For i As Integer = 0 To cnt - 1
        dx = xs[i] - meanX
        dy = ys[i] - meanY
        sxx += dx * dx
        syy += dy * dy
        sxy += dx * dy
    Next
    
    If sxx = 0.0 Then Exit Sub
    
    mOut = sxy / sxx
    bOut = meanY - mOut * meanX
    
    If syy = 0.0 Then
        rOut = mathNan_()   ' correlación indefinida por varianza nula en Y
    Else
        rOut = sxy / Sqr(sxx * syy)
        ' Acotar errores de redondeo flotante dentro de [-1, 1]
        If rOut > 1.0  Then rOut = 1.0
        If rOut < -1.0 Then rOut = -1.0
    End If
End Sub

Function mathLinRegM_(xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double
    Dim As Double m, b, r
    mathLinRegCore_(xs, ys, cnt, m, b, r)
    Return m
End Function

Function mathLinRegB_(xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double
    Dim As Double m, b, r
    mathLinRegCore_(xs, ys, cnt, m, b, r)
    Return b
End Function

Function mathLinRegR_(xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double
    Dim As Double m, b, r
    mathLinRegCore_(xs, ys, cnt, m, b, r)
    Return r
End Function

Function mathLinRegY_(xPred As Double, xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double
    Dim As Double m, b, r
    mathLinRegCore_(xs, ys, cnt, m, b, r)
    If Not mathIsFinite_(m) Then Return mathNan_()
    Return m * xPred + b
End Function


' 7. TEORÍA DE NÚMEROS

' --- Máximo Común Divisor de dos enteros (Algoritmo de Euclides iterativo) ---
Private Function mathGcd2_(valA As Longint, valB As Longint) As Longint
    Dim a As Longint = Abs(valA)
    Dim b As Longint = Abs(valB)
    Dim tmp As Longint
    While b <> 0
        tmp = a Mod b
        a = b
        b = tmp
    Wend
    Return a
End Function

' --- Mínimo Común Múltiplo de dos enteros (divide antes de multiplicar para evitar overflow) ---
Private Function mathLcm2_(valA As Longint, valB As Longint) As Longint
    Dim a As Longint = Abs(valA)
    Dim b As Longint = Abs(valB)
    If a = 0 Or b = 0 Then Return 0
    Return (a \ mathGcd2_(a, b)) * b
End Function

' --- GCD sobre lista o array: gcd(a, b, ...) o gcd(arr()) ---
Function mathGcd_(vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Orelse cnt < 2 Then Return mathNan_()
    
    For i As Integer = 0 To cnt - 1
        If mathIsNan_(vals[i]) Orelse mathIsInf_(vals[i]) Then Return mathNan_()
        If vals[i] <> Int(vals[i]) Then Return mathNan_()
        If Abs(vals[i]) > 9.2e18 Then Return mathNan_()
    Next
    
    Dim acc As Longint = Abs(Clngint(vals[0]))
    
    For i As Integer = 1 To cnt - 1
        acc = mathGcd2_(acc, Clngint(vals[i]))
        If acc = 1 Then Exit For
    Next
    
    Return Cdbl(acc)
End Function

' --- LCM sobre lista o array: lcm(a, b, ...) o lcm(arr()) ---
Function mathLcm_(vals As Double Ptr, cnt As Integer) As Double
    If vals = 0 Orelse cnt < 2 Then Return mathNan_()
    
    For i As Integer = 0 To cnt - 1
        If mathIsNan_(vals[i]) Orelse mathIsInf_(vals[i]) Then Return mathNan_()
        If vals[i] <> Int(vals[i]) Then Return mathNan_()
        If Abs(vals[i]) > 9.2e18 Then Return mathNan_()
    Next
    
    Dim acc As Longint = Abs(Clngint(vals[0]))
    
    For i As Integer = 1 To cnt - 1
        Dim b As Longint = Abs(Clngint(vals[i]))
        If acc = 0 Orelse b = 0 Then Return 0.0
        
        Dim g As Longint = mathGcd2_(acc, b)
        Dim factor As Longint = b \ g
        
        If acc > 9223372036854775807LL \ factor Then Return mathNan_()
        acc *= factor
    Next
    
    Return Cdbl(acc)
End Function

' --- Test de primalidad determinista mediante rueda 6k +/- 1 ---
Function mathIsPrime_(nVal As Double) As Boolean
    If mathIsNan_(nVal) Orelse mathIsInf_(nVal) Then Return False
    If nVal <> Int(nVal) Then Return False
    If nVal < 2.0 Orelse nVal > 9.2e18 Then Return False
    
    Dim n As Longint = Clngint(nVal)
    
    If n = 2 Orelse n = 3 Then Return True
    If (n Mod 2) = 0 Orelse (n Mod 3) = 0 Then Return False
    
    Dim i As Longint = 5
    While i <= n \ i
        If (n Mod i) = 0 Then Return False
        If (n Mod (i + 2)) = 0 Then Return False
        i += 6
    Wend
    
    Return True
End Function

' --- Siguiente primo mayor que n: nextprime(n) ---
Function mathNextPrime_(nVal As Double) As Double
    If mathIsNan_(nVal) Orelse mathIsInf_(nVal) Then Return mathNan_()
    If nVal <> Int(nVal) Then Return mathNan_()
    If nVal > 9.2e18 Then Return mathNan_()
    If nVal < 2.0 Then Return 2.0
    
    Dim cand As Longint = Clngint(nVal) + 1
    If (cand And 1) = 0 Then cand += 1
    
    While Not mathIsPrime_(Cdbl(cand))
        If cand > 9200000000000000000LL Then Return mathNan_()
        cand += 2
    Wend
    
    Return Cdbl(cand)
End Function

' --- Exponenciación modular rápida: (base ^ exp) mod m ---
Function mathModPow_(baseVal As Double, expVal As Double, modVal As Double) As Double
    If mathIsNan_(baseVal) Orelse mathIsInf_(baseVal) Then Return mathNan_()
    If mathIsNan_(expVal) Orelse mathIsInf_(expVal) Then Return mathNan_()
    If mathIsNan_(modVal) Orelse mathIsInf_(modVal) Then Return mathNan_()
    
    If baseVal <> Int(baseVal) Then Return mathNan_()
    If expVal <> Int(expVal) Then Return mathNan_()
    If modVal <> Int(modVal) Then Return mathNan_()
    
    If Abs(baseVal) > 9.2e18 Then Return mathNan_()
    If expVal > 9.2e18 Orelse expVal < 0.0 Then Return mathNan_()
    If modVal > 9.2e18 Orelse modVal <= 0.0 Then Return mathNan_()
    
    Dim m As Longint = Clngint(modVal)
    Dim e As Longint = Clngint(expVal)
    
    ' Protección frente a desbordamiento en (res * b) Mod m
    If m > 3037000499LL Then Return mathNan_()
    If m = 1 Then Return 0.0
    
    Dim b As Longint = Clngint(baseVal) Mod m
    If b < 0 Then b += m
    
    Dim res As Longint = 1
    While e > 0
        If (e And 1) = 1 Then res = (res * b) Mod m
        e Shr= 1
        b = (b * b) Mod m
    Wend
    
    Return Cdbl(res)
End Function

' --- Función Totiente de Euler phi(n): cantidad de coprimos con n en [1, n] ---
Function mathTotient_(nVal As Double) As Double
    If mathIsNan_(nVal) Orelse mathIsInf_(nVal) Then Return mathNan_()
    If nVal <> Int(nVal) Then Return mathNan_()
    If nVal < 1.0 Orelse nVal > 9.2e18 Then Return mathNan_()
    
    Dim n As Longint = Clngint(nVal)
    If n = 1 Then Return 1.0
    
    Dim res As Longint = n
    Dim temp As Longint = n
    Dim p As Longint = 2
    
    While p <= temp \ p
        If (temp Mod p) = 0 Then
            While (temp Mod p) = 0
                temp \= p
            Wend
            res -= res \ p
        End If
        p += Iif(p = 2, 1, 2)
    Wend
    
    If temp > 1 Then res -= res \ temp
    Return Cdbl(res)
End Function

' --- Inverso modular: a^(-1) mod m (Algoritmo Extendido de Euclides) ---
Function mathModInv_(aDbl As Double, mDbl As Double) As Double
    If mathIsNan_(aDbl) Orelse mathIsInf_(aDbl) Then Return mathNan_()
    If mathIsNan_(mDbl) Orelse mathIsInf_(mDbl) Then Return mathNan_()
    
    If aDbl <> Int(aDbl) Orelse mDbl <> Int(mDbl) Then Return mathNan_()
    If Abs(aDbl) > 9.2e18 Orelse Abs(mDbl) > 9.2e18 Then Return mathNan_()
    
    Dim m As Longint = Clngint(mDbl)
    If m <= 1 Then Return mathNan_()
    
    Dim a As Longint = Clngint(aDbl) Mod m
    If a < 0 Then a += m
    If a = 0 Then Return mathNan_()
    
    Dim As Longint t = 0, newT = 1
    Dim As Longint r = m, newR = a
    
    While newR <> 0
        Dim q As Longint = r \ newR
        
        Dim tmpT As Longint = t - q * newT
        t = newT
        newT = tmpT
        
        Dim tmpR As Longint = r - q * newR
        r = newR
        newR = tmpR
    Wend
    
    If r > 1 Then Return mathNan_() ' No son coprimos (no existe inverso)
    
    t = t Mod m
    If t < 0 Then t += m
    Return Cdbl(t)
End Function

' --- Enésimo número de Fibonacci iterativo: fib(n) ---
Function mathFib_(nDbl As Double) As Double
    If mathIsNan_(nDbl) Orelse mathIsInf_(nDbl) Then Return mathNan_()
    If nDbl < 0.0 Orelse nDbl > 1476.0 Orelse nDbl <> Int(nDbl) Then Return mathNan_()
    
    Dim n As Longint = Clngint(nDbl)
    If n = 0 Then Return 0.0
    If n = 1 Then Return 1.0
    
    ' Exacto en LongInt de 64 bits hasta n = 92
    If n <= 92 Then
        Dim As Longint a = 0, b = 1, c
        For i As Integer = 2 To Cint(n)
            c = a + b
            a = b
            b = c
        Next
        Return Cdbl(b)
    End If
    
    Dim As Double da = 0.0, db = 1.0, dc
    For i As Integer = 2 To Cint(n)
        dc = da + db
        da = db
        db = dc
    Next
    Return db
End Function

' --- Descomposición en factores primos: devuelve cantidad de factores y los guarda en outFactors() ---
Function mathPrimeFactorsRaw_(nDbl As Double, outFactors() As Double) As Integer
    If mathIsNan_(nDbl) Orelse mathIsInf_(nDbl) Then Return -1
    If nDbl <> Int(nDbl) Then Return -1
    If nDbl < 2.0 Orelse nDbl > 9.2e18 Then Return -1
    
    Dim n As Longint = Clngint(nDbl)
    Dim cnt As Integer = 0
    
    While (n And 1) = 0
        Redim Preserve outFactors(0 To cnt)
        outFactors(cnt) = 2.0
        cnt += 1
        n \= 2
    Wend
    
    Dim d As Longint = 3
    While d <= n \ d
        While (n Mod d) = 0
            Redim Preserve outFactors(0 To cnt)
            outFactors(cnt) = Cdbl(d)
            cnt += 1
            n \= d
        Wend
        d += 2
    Wend
    
    If n > 1 Then
        Redim Preserve outFactors(0 To cnt)
        outFactors(cnt) = Cdbl(n)
        cnt += 1
    End If
    
    Return cnt
End Function


' 8. CÁLCULO NUMÉRICO (INTEGRACIÓN DISCRETA)

' Regla del trapecio con paso uniforme dx: trapz(ys(), dx)
Function mathTrapzUniform_(ys As Double Ptr, cnt As Integer, dx As Double) As Double
    If ys = 0 Orelse cnt < 2 Then Return mathNan_()
    If mathIsNan_(dx) Orelse mathIsInf_(dx) Then Return mathNan_()
    
    Dim suma As Double = 0.5 * (ys[0] + ys[cnt - 1])
    For i As Integer = 1 To cnt - 2
        suma += ys[i]
    Next
    
    Return suma * dx
End Function

' Regla del trapecio con nodos no uniformes xs(): trapz(xs(), ys())
Function mathTrapzXY_(xs As Double Ptr, ys As Double Ptr, cnt As Integer) As Double
    If xs = 0 Or ys = 0 Or cnt < 2 Then Return mathNan_()
    Dim suma As Double = 0.0
    For i As Integer = 0 To cnt - 2
        suma += 0.5 * (ys[i] + ys[i + 1]) * (xs[i + 1] - xs[i])
    Next
    Return suma
End Function


' 9. FUNCIONES ESPECIALES (GAMMA Y LGAMMA - APROXIMACIÓN DE LANCZOS)

' Logaritmo natural de |Gamma(x)|: lgamma(x)
Function mathLGamma_(x As Double) As Double
    If mathIsNan_(x) Then Return mathNan_()
    
    If mathIsInf_(x) Then
        If x > 0.0 Then Return mathInf_()
        Return mathNan_()
    End If
    
    If x <= 0.0 Andalso x = Int(x) Then Return mathNan_()
    
    Const PI_LANCZOS As Double = 3.14159265358979323846
    Const LOG_SQRT_2PI As Double = 0.91893853320467274178
    
    ' Coeficientes de Lanczos (g = 7, n = 9) para precisión completa IEEE 754 Double
    Static c(0 To 8) As Double = { _
    0.99999999999980993, 676.5203681218851, -1259.1392167224028, _
    771.32342877765313, -176.61502916214059, 12.507343278686905, _
    -0.13857109526572012, 9.9843695780195716e-6, 1.5056327351493116e-7 }
    
    ' Fórmula de reflexión de Euler para x < 0.5
    If x < 0.5 Then
        Dim sinPiX As Double = Abs(Sin(PI_LANCZOS * x))
        If sinPiX <= 1e-16 Then Return mathNan_()
        Return Log(PI_LANCZOS / sinPiX) - mathLGamma_(1.0 - x)
    End If
    
    Dim z As Double = x - 1.0
    Dim acc As Double = c(0)
    For i As Integer = 1 To 8
        acc += c(i) / (z + Cdbl(i))
    Next
    
    Dim t As Double = z + 7.5
    Return LOG_SQRT_2PI + (z + 0.5) * Log(t) - t + Log(acc)
End Function

' Función Gamma de Euler: gamma(x)
Function mathGamma_(x As Double) As Double
    If mathIsNan_(x) Then Return mathNan_()
    
    If mathIsInf_(x) Then
        If x > 0.0 Then Return mathInf_()
        Return mathNan_()
    End If
    
    If x <= 0.0 Andalso x = Int(x) Then Return mathNan_()
    If x > 171.624 Then Return mathInf_()  '1.0 / 0.0 ' +Inf IEEE 754
    
    ' Valores exactos rápidos para enteros positivos pequeños (1..20)
    If x = Int(x) Andalso x >= 1.0 Andalso x <= 21.0 Then
        Return mathFact_(x - 1.0)
    End If
    
    Dim lg As Double = mathLGamma_(x)
    If mathIsInf_(lg) Then Return mathNan_()
    
    Dim res As Double = Exp(lg)
    ' Determinar signo para x < 0 (negativo cuando Int(x) es impar, ej. -0.5, -2.5)
    If x < 0.0 Then
        Dim k As Longint = Clngint(Int(x))
        If (Abs(k) And 1) = 1 Then res = -res
    End If
    
    Return res
End Function


' 10. FUNCIÓN ERROR Y DISTRIBUCIÓN NORMAL (ERF, ERFC, NORMPDF, NORMCDF, NORMINV)

' Función error de Gauss: erf(x) (Abramowitz & Stegun 7.1.26, error < 1.5e-7, refinable)
Function mathErf_(x As Double) As Double
    If mathIsNan_(x) Then Return mathNan_()
    
    If mathIsInf_(x) Then Return Iif(x > 0.0, 1.0, -1.0)
    If x = 0.0 Then Return 0.0
    
    Dim sgnX As Double = Iif(x < 0.0, -1.0, 1.0)
    Dim ax As Double = Abs(x)
    If ax > 6.0 Then Return sgnX ' erf(6) = 1.0 dentro de precisión Double
    
    ' Coeficientes de aproximación racional de alta precisión
    Const P_ERF As Double = 0.3275911
    Const A1 As Double =  0.254829592
    Const A2 As Double = -0.284496736
    Const A3 As Double =  1.421413741
    Const A4 As Double = -1.453152027
    Const A5 As Double =  1.061405429
    
    Dim t As Double = 1.0 / (1.0 + P_ERF * ax)
    Dim poly As Double = (((((A5 * t + A4) * t + A3) * t + A2) * t + A1) * t)
    Dim y As Double = 1.0 - poly * Exp(-ax * ax)
    Return sgnX * y
End Function

' Función error complementaria: erfc(x) = 1 - erf(x)
Function mathErfc_(x As Double) As Double
    If mathIsNan_(x) Then Return mathNan_()
    
    If mathIsInf_(x) Then
        If x > 0.0 Then Return 0.0
        Return 2.0
    End If
    
    If x < 0.0 Then Return 2.0 - mathErfc_(-x)
    
    Const P_ERF As Double = 0.3275911
    Const A1 As Double =  0.254829592
    Const A2 As Double = -0.284496736
    Const A3 As Double =  1.421413741
    Const A4 As Double = -1.453152027
    Const A5 As Double =  1.061405429
    
    Dim t As Double = 1.0 / (1.0 + P_ERF * x)
    Dim poly As Double = (((((A5 * t + A4) * t + A3) * t + A2) * t + A1) * t)
    Return poly * Exp(-x * x)
End Function

' Densidad de probabilidad normal: normpdf(x, [mu=0], [sigma=1])
Function mathNormPdf_(x As Double, mu As Double = 0.0, sigma As Double = 1.0) As Double
    If mathIsInf_(x) Or mathIsInf_(mu) Or mathIsInf_(sigma) Then Return mathNan_()
    If sigma <= 0.0 Then Return mathNan_()
    
    Const INV_SQRT_2PI As Double = 0.39894228040143267794
    Dim z As Double = (x - mu) / sigma
    Return (INV_SQRT_2PI / sigma) * Exp(-0.5 * z * z)
End Function

' Distribución normal acumulada: normcdf(x, [mu=0], [sigma=1])
Function mathNormCdf_(x As Double, mu As Double = 0.0, sigma As Double = 1.0) As Double
    If mathIsNan_(x) Orelse mathIsNan_(mu) Orelse mathIsNan_(sigma) Then Return mathNan_()
    If mathIsInf_(x) Orelse mathIsInf_(mu) Orelse mathIsInf_(sigma) Then Return mathNan_()
    If sigma <= 0.0 Then Return mathNan_()
    
    Const INV_SQRT_2 As Double = 0.70710678118654752440
    Dim z As Double = (x - mu) / sigma
    Return 0.5 * mathErfc_(-z * INV_SQRT_2)
End Function

' Inversa de la normal acumulada (Algoritmo racional de Peter Acklam, precisión ~1e-9)
Function mathNormInv_(p As Double, mu As Double = 0.0, sigma As Double = 1.0) As Double
    If mathIsNan_(p) Orelse mathIsNan_(mu) Orelse mathIsNan_(sigma) Then Return mathNan_()
    If mathIsInf_(p) Orelse mathIsInf_(mu) Orelse mathIsInf_(sigma) Then Return mathNan_()
    If sigma <= 0.0 Orelse p <= 0.0 Orelse p >= 1.0 Then Return mathNan_()
    
    Const A1 As Double = -3.969683028665376e+01
    Const A2 As Double =  2.209460984245205e+02
    Const A3 As Double = -2.759285104469687e+02
    Const A4 As Double =  1.383577518672690e+02
    Const A5 As Double = -3.066479806614716e+01
    Const A6 As Double =  2.506628277459239e+00
    
    Const B1 As Double = -5.447609879822406e+01
    Const B2 As Double =  1.615858368580409e+02
    Const B3 As Double = -1.556989798598866e+02
    Const B4 As Double =  6.680131188771972e+01
    Const B5 As Double = -1.328068155288572e+01
    
    Const C1 As Double = -7.784894002430293e-03
    Const C2 As Double = -3.223964580411365e-01
    Const C3 As Double = -2.400758277161838e+00
    Const C4 As Double = -2.549732539343734e+00
    Const C5 As Double =  4.374664141464968e+00
    Const C6 As Double =  2.938163982698783e+00
    
    Const D1 As Double =  7.784695709041462e-03
    Const D2 As Double =  3.224671290700398e-01
    Const D3 As Double =  2.445134137142996e+00
    Const D4 As Double =  3.754408661907416e+00
    
    Const P_LOW  As Double = 0.02425
    Const P_HIGH As Double = 1.0 - P_LOW
    
    Dim As Double q, r, z
    
    If p < P_LOW Then
        q = Sqr(-2.0 * Log(p))
        z = (((((C1 * q + C2) * q + C3) * q + C4) * q + C5) * q + C6) / _
        ((((D1 * q + D2) * q + D3) * q + D4) * q + 1.0)
    Elseif p <= P_HIGH Then
        q = p - 0.5
        r = q * q
        z = (((((A1 * r + A2) * r + A3) * r + A4) * r + A5) * r + A6) * q / _
        (((((B1 * r + B2) * r + B3) * r + B4) * r + B5) * r + 1.0)
    Else
        q = Sqr(-2.0 * Log(1.0 - p))
        z = -(((((C1 * q + C2) * q + C3) * q + C4) * q + C5) * q + C6) / _
        ((((D1 * q + D2) * q + D3) * q + D4) * q + 1.0)
    End If
    
    Return mu + sigma * z
End Function

' --- Probabilidad Discreta y Función Beta ---
' --- Función Log-Beta y Beta de Euler: lbeta(x, y), beta(x, y) ---
Function mathLBeta_(x As Double, y As Double) As Double
    If mathIsNan_(x) Orelse mathIsNan_(y) Then Return mathNan_()
    If mathIsInf_(x) Orelse mathIsInf_(y) Then Return mathNan_()
    If x <= 0.0 Orelse y <= 0.0 Then Return mathNan_()
    
    Return mathLGamma_(x) + mathLGamma_(y) - mathLGamma_(x + y)
End Function

Function mathBeta_(x As Double, y As Double) As Double
    Dim lb As Double = mathLBeta_(x, y)
    Return Exp(lb)
End Function

' --- Distribución Binomial: binompdf(k, n, p), binomcdf(k, n, p) ---
Function mathBinomPdf_(kDbl As Double, nDbl As Double, p As Double) As Double
    If mathIsNan_(kDbl) Orelse mathIsInf_(kDbl) Then Return mathNan_()
    If mathIsNan_(nDbl) Orelse mathIsInf_(nDbl) Then Return mathNan_()
    If mathIsNan_(p) Orelse mathIsInf_(p) Then Return mathNan_()
    
    If kDbl <> Int(kDbl) Orelse nDbl <> Int(nDbl) Then Return mathNan_()
    If kDbl < 0.0 Orelse nDbl < 0.0 Orelse kDbl > nDbl Then Return mathNan_()
    If nDbl > 9.2e18 Then Return mathNan_()
    If p < 0.0 Orelse p > 1.0 Then Return mathNan_()
    
    Dim n As Longint = Clngint(nDbl)
    Dim k As Longint = Clngint(kDbl)
    
    If p = 0.0 Then Return Iif(k = 0, 1.0, 0.0)
    If p = 1.0 Then Return Iif(k = n, 1.0, 0.0)
    If k = 0 Then Return (1.0 - p) ^ Cdbl(n)
    If k = n Then Return p ^ Cdbl(n)
    
    ' Cálculo en escala logarítmica mediante lgamma para evitar overflow en n grandes
    Dim logComb As Double = mathLGamma_(Cdbl(n + 1)) - mathLGamma_(Cdbl(k + 1)) - mathLGamma_(Cdbl(n - k + 1))
    Dim logProb As Double = logComb + Cdbl(k) * Log(p) + Cdbl(n - k) * Log(1.0 - p)
    Return Exp(logProb)
End Function

Function mathBinomCdf_(kDbl As Double, nDbl As Double, p As Double) As Double
    If mathIsNan_(kDbl) Orelse mathIsInf_(kDbl) Then Return mathNan_()
    If mathIsNan_(nDbl) Orelse mathIsInf_(nDbl) Then Return mathNan_()
    If mathIsNan_(p) Orelse mathIsInf_(p) Then Return mathNan_()
    
    If kDbl <> Int(kDbl) Orelse nDbl <> Int(nDbl) Then Return mathNan_()
    If nDbl < 0.0 Orelse nDbl > 9.2e18 Then Return mathNan_()
    If p < 0.0 Orelse p > 1.0 Then Return mathNan_()
    
    Dim n As Longint = Clngint(nDbl)
    Dim k As Longint = Clngint(kDbl)
    
    If k < 0 Then Return 0.0
    If k >= n Then Return 1.0
    
    Dim acc As Double = 0.0
    For i As Longint = 0 To k
        acc += mathBinomPdf_(Cdbl(i), Cdbl(n), p)
    Next
    If acc > 1.0 Then acc = 1.0
    Return acc
End Function

' --- Distribución de Poisson: poisspdf(k, lambda), poisscdf(k, lambda) ---
Function mathPoissPdf_(kDbl As Double, lam As Double) As Double
    If mathIsNan_(kDbl) Orelse mathIsInf_(kDbl) Then Return mathNan_()
    If mathIsNan_(lam) Orelse mathIsInf_(lam) Then Return mathNan_()
    
    If kDbl <> Int(kDbl) Then Return mathNan_()
    If kDbl < 0.0 Orelse kDbl > 9.2e18 Then Return mathNan_()
    If lam < 0.0 Then Return mathNan_()
    
    Dim k As Longint = Clngint(kDbl)
    
    If lam = 0.0 Then Return Iif(k = 0, 1.0, 0.0)
    If k = 0 Then Return Exp(-lam)
    
    ' P(X = k) = exp(k * ln(lambda) - lambda - lgamma(k + 1))
    Dim logProb As Double = Cdbl(k) * Log(lam) - lam - mathLGamma_(Cdbl(k + 1))
    Return Exp(logProb)
End Function

Function mathPoissCdf_(kDbl As Double, lam As Double) As Double
    If mathIsNan_(kDbl) Orelse mathIsInf_(kDbl) Then Return mathNan_()
    If mathIsNan_(lam) Orelse mathIsInf_(lam) Then Return mathNan_()
    
    If kDbl <> Int(kDbl) Then Return mathNan_()
    If kDbl < 0.0 Orelse kDbl > 9.2e18 Then Return mathNan_()
    If lam < 0.0 Then Return mathNan_()
    
    Dim k As Longint = Clngint(kDbl)
    Dim acc As Double = 0.0
    
    For i As Longint = 0 To k
        acc += mathPoissPdf_(Cdbl(i), lam)
    Next
    If acc > 1.0 Then acc = 1.0
    Return acc
End Function

' --- Álgebra Vectorial y Proyecciones ---
' --- Interpolación lineal: lerp(a, b, t) ---
Function mathLerp_(a As Double, b As Double, t As Double) As Double
    If mathIsNan_(a) Orelse mathIsNan_(b) Orelse mathIsNan_(t) Then Return mathNan_()
    If mathIsInf_(a) Orelse mathIsInf_(b) Orelse mathIsInf_(t) Then Return mathNan_()
    
    Return a + t * (b - a)
End Function

' --- Acotación de rango: clamp(x, minVal, maxVal) ---
Function mathClamp_(x As Double, minVal As Double, maxVal As Double) As Double
    If mathIsNan_(x) Orelse mathIsNan_(minVal) Orelse mathIsNan_(maxVal) Then Return mathNan_()
    If mathIsInf_(x) Orelse mathIsInf_(minVal) Orelse mathIsInf_(maxVal) Then Return mathNan_()
    If minVal > maxVal Then Return mathNan_()
    
    If x < minVal Then Return minVal
    If x > maxVal Then Return maxVal
    Return x
End Function

/'
2. Combinatoria, Polinomios y Teoría de Números
• polyroots2(a, b, c, res()): Raíces reales de ecuaciones cuadráticas (o generalización con el método de Durand-Kerner para polinomios de grado \(N\)).
• lucas(n): Enésimo número de Lucas (iterativos en 64 bits hasta \(n = 92\), muy usado en docencia y combinatoria).
'''• primefactors(n, res()): Descomposición en factores primos devolviendo los factores en un array res().
''''• modinv(a, m): Inverso modular \(a^{-1} \bmod m\) mediante el algoritmo extendido de Euclides (el compañero natural de modpow para aritmética modular y RSA educativo).
• catalan(n): Números de Catalán \(C_n = \Frac{1}{n+1}\binom{2n}{n}\), fundamentales en combinatoria discreta.

3. Estadística, Correlación y Regresión
• cov(xs(), ys()) y corr(xs(), ys()): Covarianza muestral y correlación de Pearson directas (complemento natural a Var y linreg_r).
• skew(arr()) y kurt(arr()): Asimetría (skewness) y curtosis (kurtosis) de una muestra para analizar la forma de distribuciones.
• zscore(x, mu, sigma) y zscores(arr(), res()): Tipificación estadística \(z = \Frac{x - \mu}{\sigma}\) sobre un valor o sobre todo un vector de datos.
• polyreg(deg, xs(), ys(), coefs()): Regresión polinómica de grado \(d\) (ajustando un polinomio mediante mínimos cuadrados usando tu propio solver matricial mxsolve de e_matrix.bi).

4. Cálculo Numérico y Funciones Especiales / Probabilidad
'''• simpson(@f, a, b [, n]): Integración numérica por regla de Simpson compuesta (error \(O(h^4)\) frente a \(O(h^2)\) de trapz, dando 10 veces más precisión con menos evaluaciones en equipos lentos como Amiga o DOS).
• grad(@f, pt(), res() [, h]): Gradiente numérico \(\nabla f(\mathbf{x})\) de una función multivariable sobre un vector de coordenadas.
'''• beta(x, y) y lbeta(x, y): Función Beta de Euler \(B(x, y) = \frac{\Gamma(x)\Gamma(y)}{\Gamma(x+y)}\) (se implementa en 3 líneas reutilizando tu lgamma).
• besselj0(x) y besselj1(x): Funciones de Bessel de primera especie de orden 0 y 1 (mediante aproximaciones polinómicas puras de Abramowitz & Stegun, esenciales en física de ondas y difracción).

5. Álgebra Vectorial y Proyecciones
'''• lerp(a, b, t) y clamp(x, minVal, maxVal): Interpolación lineal escalar y acotación de rango (imprescindibles en simulación física, gráficos y control numérico).
• vlerp(u(), v(), t, res()): Interpolación lineal entre dos vectores \(N\)-dimensionales.
• proj(u(), v(), res()): Proyección ortogonal del vector \(u\) sobre el vector \(v\): \(\text{proj}_v(u) = \Frac{u \cdot v}{v \cdot v} v\).
• reflect(u(), n(), res()): Vector reflejado respecto a una normal unitaria \(\^{n}\): \(r = u - 2(u \cdot \hat{n})\hat{n}\) (muy útil en óptica geométrica y simulaciones 2D/3D).
'/