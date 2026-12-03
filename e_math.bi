' e_math.bi - Biblioteca Matemática, Trigonométrica e IEEE 754

/'
Módulo de funciones matemáticas escalares para es>BASIC:
- Aritmética y redondeo: Abs, Sgn, Sqr/SQRT, Int/FLOOR, CEIL, Fix, Frac,
REMAINDER, ROUND, MIN y MAX.
- Trigonometría directa e inversa: Sin, Cos, Tan, Asin, Acos, Atn/ATAN, ATAN2.
- Exponenciales, logaritmos e hiperbólicas: Exp, Log/LN (Base e o arbitraria),
LOG10 y TANH.
- Inspección de punto flotante IEEE 754: ISNAN e ISINF (portable en C/WASM).
'/

'#include once "e_types.bi"

' --- DECLARACIONES ANTICIPADAS OBLIGATORIAS ---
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
'Declare Function mathIsNan_(x As Double) As Double
'Declare Function mathIsInf_(x As Double) As Double


' 1. FUNCIONES ARITMÉTICAS, REDONDEO Y EXTREMOS (MIN / MAX)
Function mathNan_() As Double
    Dim z As Double = 0.0
    Return 0.0 / z
End Function

Function mathAbs_(x As Double) As Double
    Return Abs(x)
End Function

Function mathSgn_(x As Double) As Double
    Return Sgn(x)
End Function

Function mathSqrt_(x As Double) As Double
    If x < 0 Then
        Print "Domain error in SQR/SQRT (negative argument)"
        Return 0.0
    End If
    Return Sqr(x)
End Function

' Mayor entero <= x (piso matemático)
Function mathFloor_(x As Double) As Double
    Return Int(x)
End Function

' Menor entero >= x (techo matemático)
Function mathCeil_(x As Double) As Double
    Dim f As Double = Int(x)
    Return Iif(f < x, f + 1.0, f)
End Function

' Truncamiento hacia cero (parte entera)
Function mathFix_(x As Double) As Double
    Return Fix(x)
End Function

' Parte fraccionaria con el signo de x: frac(x) = x - fix(x)
Function mathFrac_(x As Double) As Double
    Return x - Fix(x)
End Function

' Resto en punto flotante: x - y * fix(x / y)
Function mathRemainder_(x As Double, y As Double) As Double
    If y = 0.0 Then
        Print "Division by zero in REMAINDER"
        Return mathNan_()
    End If
    Return x - y * Fix(x / y)
End Function

' Redondeo simétrico a decPlaces decimales (por defecto 0)
'' Redondeo simétrico alejando de cero en .5 (estilo BASIC estándar)
Function mathRound_(x As Double, decPlaces As Integer = 0) As Double
    If decPlaces <= 0 Then Return Fix(x + Sgn(x) * 0.5)
    Dim scalePow As Double = 10.0 ^ decPlaces
    Return Fix(x * scalePow + Sgn(x) * 0.5) / scalePow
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
    If x < -1.0 Or x > 1.0 Then
        Print "Domain error in ASIN (must be between -1 and 1)"
        Return mathNan_()
    End If
    Return Asin(x)
End Function

Function mathAcos_(x As Double) As Double
    If x < -1.0 Or x > 1.0 Then
        Print "Domain error in ACOS (must be between -1 and 1)"
        Return mathNan_()
    End If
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
    If x <= 0.0 Then
        Print "Domain error in LOG/LN (argument must be > 0)"
        Return mathNan_()
    End If
    If Not hasBase Then Return Log(x)
    If baseVal <= 0.0 Or baseVal = 1.0 Then
        Print "Domain error in LOG base (must be > 0 and <> 1)"
        Return mathNan_()
    End If
    Return Log(x) / Log(baseVal)
End Function

Function mathLog10_(x As Double) As Double
    Const INV_LN10 As Double = 0.43429448190325182765
    If x <= 0.0 Then
        Print "Domain error in LOG10 (argument must be > 0)"
        Return mathNan_()
    End If
    Return Log(x) * INV_LN10
End Function

' Tangente hiperbólica estable sin overflow para |x| > 20
Function mathTanh_(x As Double) As Double
    If x > 20.0 Then Return 1.0
    If x < -20.0 Then Return -1.0
    Dim e2x As Double = Exp(2.0 * x)
    Return (e2x - 1.0) / (e2x + 1.0)
End Function


' 4. INSPECCIÓN IEEE 754 (ISNAN / ISINF)
'' --- Comprobación de valores especiales IEEE 754 (NaN / Inf) ---
Function mathIsNan_(x As Double) As Double
    ' En IEEE 754, NaN es el único valor distinto de sí mismo (x <> x)
    Return Iif(x <> x, 1.0, 0.0)
End Function

Function mathIsInf_(x As Double) As Double
    Const MAX_FINITE_DBL As Double = 1.7976931348623157e308
    If x <> x Then Return 0.0
	' Si x es infinito, x - x produce NaN (que no es igual a 0)
    Return Iif(Abs(x) > MAX_FINITE_DBL, 1.0, 0.0)
End Function
