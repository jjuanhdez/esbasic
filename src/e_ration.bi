' e_ration.bi - Aritmética de Números Racionales Exactos de 64 bits

/'
Módulo de cálculo exacto sobre fracciones p/q (RatT) Sin pérdida de precisión:
- Construcción y simplificación automática por MCD (rat, num, den).
- Operaciones aritméticas exactas (+, -, *, /, ^) y comparaciones Sin Error
de redondeo en punto flotante.
- Conversión bidireccional entre racionales, decimales Double y cadenas.
'/

'' Los lenguajes más influyentes en cálculo racional son Julia, Ruby, Raku, Haskell,
'' Lisp (Common Lisp, Scheme, Racket, Clojure) y Smalltalk (Pharo / Squeak).

#include once "e_types.bi"

' --- DECLARACIONES ANTICIPADAS OBLIGATORIAS ---
'Declare Function rGcd_(a As Longint, b As Longint) As Longint
'Declare Sub rNormalize_(Byref p As Longint, Byref q As Longint)
'Declare Function rFormat_(p As Longint, q As Longint) As String
'Declare Function rEncode_(p As Longint, q As Longint) As String
'Declare Function rDecode_(raw As String, Byref p As Longint, Byref q As Longint) As Boolean
'Declare Sub rFromDouble_(x As Double, Byref outP As Longint, Byref outQ As Longint)
'Declare Sub rAdd_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outP As Longint, Byref outQ As Longint)
'Declare Sub rSub_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outP As Longint, Byref outQ As Longint)
'Declare Sub rMul_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outP As Longint, Byref outQ As Longint)
'Declare Sub rDiv_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outP As Longint, Byref outQ As Longint)
'Declare Sub rPow_(p1 As Longint, q1 As Longint, expVal As Longint, Byref outP As Longint, Byref outQ As Longint)


' 1. MÁXIMO COMÚN DIVISOR Y NORMALIZACIÓN CANÓNICA

' Algoritmo de Euclides iterativo sobre enteros de 64 bits no negativos
Function rGcd_(a As Longint, b As Longint) As Longint
    Dim x As Longint = Abs(a)
    Dim y As Longint = Abs(b)
    
    While y <> 0
        Dim r As Longint = x Mod y
        x = y
        y = r
    Wend
    
    Return Iif(x = 0, 1, x)
End Function

' Reduce p/q a su forma irreducible con denominador estrictamente positivo
Sub rNormalize_(Byref num As Longint, Byref den As Longint)
    If den = 0 Then
        evalError_("Division by zero in rational number (denominator = 0)")
        num = 0 : den = 1
        Exit Sub
    End If
    
    If num = 0 Then den = 1 : Exit Sub
    
    If den < 0 Then
        If num = -9223372036854775807LL - 1 Then
            ' No se puede negar el mínimo de Longint
            num = 9223372036854775807LL
            den = 1
            Exit Sub
        End If
        num = -num
        den = -den
    End If
    
    Dim g As Longint = rGcd_(Abs(num), den)
    If g > 1 Then num \= g : den \= g
End Sub
/' PAra cuando esté TRY/CATCH
Function rNormalize_(Byref num As Longint, Byref den As Longint) As Boolean
    If den = 0 Then num = 0 : den = 1 : Return False
    If num = 0 Then den = 1 : Return True
    If den < 0 Then num = -num : den = -den
    
    Dim g As Longint = rGcd_(num, den)
    If g > 1 Then num \= g : den \= g
    
    Return True
End Function
'/

' 2. SERIALIZACIÓN, DECODIFICACIÓN Y FORMATEO

' Serializa p/q al formato interno de almacenamiento en g_vars ("RAT:num/den")
Function rEncode_(num As Longint, den As Longint) As String
    If den = 0 Then
        evalError_("Cannot encode rational with zero denominator")
        Return ""
    End If
    
    Dim n As Longint = num, d As Longint = den
    rNormalize_(n, d)
    
    Return "RAT:" & Trim(Str(n)) & "/" & Trim(Str(d))
End Function

Function rIsInteger_(s As String) As Boolean
    Dim t As String = Trim(s)
    If Len(t) = 0 Then Return False
    
    If Left(t, 1) = "-" Or Left(t, 1) = "+" Then t = Mid(t, 2)
    If Len(t) = 0 Then Return False
    
    For k As Integer = 1 To Len(t)
        Dim c As String = Mid(t, k, 1)
        If c < "0" Or c > "9" Then Return False
    Next
    
    Return True
End Function

' Intenta decodificar una cadena "RAT:num/den"; devuelve True si es racional
Function rDecode_(rawVal As String, Byref outNum As Longint, Byref outDen As Longint) As Boolean
    If Left(rawVal, 4) <> "RAT:" Then Return False
    
    Dim body As String = Mid(rawVal, 5)
    Dim slashPos As Integer = Instr(body, "/")
    
    'If slashPos <= 0 Then Return False
    If slashPos <= 1 Or slashPos = Len(body) Then Return False
    
    Dim numPart As String = Left(body, slashPos - 1)
    Dim denPart As String = Mid(body, slashPos + 1)
    
    If Not rIsInteger_(numPart) Or Not rIsInteger_(denPart) Then Return False
    
    'outNum = Clngint(Val(Left(body, slashPos - 1)))
    'outDen = Clngint(Val(Mid(body, slashPos + 1)))
    outNum = Clngint(numPart)
    outDen = Clngint(denPart)
    If outDen = 0 Then Return False
    
    rNormalize_(outNum, outDen)
    Return True
End Function

' Formatea un racional en notación legible ("p/q", o "p" si q = 1)
Function rFormat_(num As Longint, den As Longint) As String
    Dim n As Longint = num, d As Longint = den
    
    ' Evitar división por cero o normalización inválida
    If d = 0 Then
        If n = 0 Then Return "0"
        Return Iif(n > 0, "inf", "-inf")
    End If
    
    rNormalize_(n, d)
    If d = 1 Then Return Trim(Str(n))
    
    Return Trim(Str(n)) & "/" & Trim(Str(d))
End Function


' 3. CONVERSIÓN DOUBLE -> RACIONAL (FRACCIONES CONTINUAS)

' Convierte un Double a una fracción p/q aproximada mediante fracciones continuas.
' tol es la tolerancia relativa para valores >= 1 y absoluta para valores < 1.
Sub rFromDouble_(x As Double, Byref outNum As Longint, Byref outDen As Longint, tol As Double = 1e-12)
    outNum = 0: outDen = 1
    
    If mathIsNan_(x) Orelse mathIsInf_(x) Then Exit Sub
    If x = 0.0 Then Exit Sub
    
    Dim neg As Boolean = (x < 0.0)
    Dim v As Double = Abs(x)
    
    Const MAX_DEN As Longint = 1000000000LL
    Const MAX_ABS As Longint = 9223372036854775807LL
    
    ' Entero exacto: evita que valores como 1234567 terminen en 0/1
    If v = Fix(v) Then
        If v > 9.2e18 Then Exit Sub
        outNum = Iif(neg, -Clngint(v), Clngint(v))
        outDen = 1
        rNormalize_(outNum, outDen)
        Exit Sub
    End If
    
    Dim epsVal As Double = Iif(tol > 0.0, tol, 1e-12)
    
    Dim h1 As Longint = 1, h2 As Longint = 0
    Dim k1 As Longint = 0, k2 As Longint = 1
    Dim b As Double = v
    
    For iter As Integer = 1 To 64
        ' Evita desbordamiento si b es demasiado grande
        If b > 9.0e18 Then Exit For
        
        Dim a As Longint = Clngint(Fix(b))
        
        ' Comprobación previa: a * h1 + h2 no debe desbordar
        If h1 <> 0 Then
            If Abs(a) > (MAX_ABS - Abs(h2)) \ Abs(h1) Then Exit For
        End If
        
        ' Comprobación previa: a * k1 + k2 no debe desbordar
        If k1 <> 0 Then
            If Abs(a) > (MAX_ABS - Abs(k2)) \ Abs(k1) Then Exit For
        End If
        
        Dim nextH As Longint = a * h1 + h2
        Dim nextK As Longint = a * k1 + k2
        
        If nextK <= 0 Then Exit For
        If nextK > MAX_DEN Then Exit For
        
        h2 = h1 : h1 = nextH
        k2 = k1 : k1 = nextK
        
        Dim approx As Double = Cdbl(h1) / Cdbl(k1)
        If Abs(v - approx) <= epsVal * Iif(v > 1.0, v, 1.0) Then Exit For
        
        Dim remPart As Double = b - Cdbl(a)
        If remPart <= 1e-15 Then Exit For
        b = 1.0 / remPart
    Next
    
    ' Si no se obtuvo una fracción válida, devolver 0/1
    ' (Decisión de seguridad: 1e30 no cabe como numerador en Longint => devolver 0/1 antes que un resultado corrupto)
    If k1 = 0 Then outNum = 0 : outDen = 1 : Exit Sub
    
    outNum = Iif(neg, -h1, h1)
    outDen = k1
    
    rNormalize_(outNum, outDen)
End Sub


' 4. ARITMÉTICA RACIONAL EXACTA (+, -, *, /, ^)

Function rValid_(num As Longint, den As Longint) As Boolean
    Return den <> 0
End Function

' Suma exacta: p1/q1 + p2/q2 utilizando mcd(q1, q2) para minimizar magnitud intermedia
Sub rAdd_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outNum As Longint, Byref outDen As Longint)
    If q1 = 0 Or q2 = 0 Then
        evalError_("Division by zero in rational addition")
        outNum = 0: outDen = 1
        Exit Sub
    End If
    
    Dim g As Longint = rGcd_(q1, q2)
    Dim q1Red As Longint = q1 \ g
    Dim q2Red As Longint = q2 \ g
    outNum = p1 * q2Red + p2 * q1Red
    outDen = q1Red * q2
    rNormalize_(outNum, outDen)
End Sub

' Resta exacta: p1/q1 - p2/q2 utilizando mcd(q1, q2)
Sub rSub_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outNum As Longint, Byref outDen As Longint)
    If q1 = 0 Or q2 = 0 Then
        evalError_("Division by zero in rational addition")
        outNum = 0: outDen = 1
        Exit Sub
    End If
    
    Dim g As Longint = rGcd_(q1, q2)
    Dim q1Red As Longint = q1 \ g
    Dim q2Red As Longint = q2 \ g
    outNum = p1 * q2Red - p2 * q1Red
    outDen = q1Red * q2
    rNormalize_(outNum, outDen)
End Sub

' Producto exacto: (p1/q1) * (p2/q2) con simplificación cruzada previa
Sub rMul_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outNum As Longint, Byref outDen As Longint)
    If q1 = 0 Or q2 = 0 Then
        evalError_("Division by zero in rational addition")
        outNum = 0: outDen = 1
        Exit Sub
    End If
    
    Dim g1 As Longint = rGcd_(p1, q2)
    Dim g2 As Longint = rGcd_(p2, q1)
    outNum = (p1 \ g1) * (p2 \ g2)
    outDen = (q1 \ g2) * (q2 \ g1)
    rNormalize_(outNum, outDen)
End Sub

' División exacta: (p1/q1) / (p2/q2) = (p1/q1) * (q2/p2)
Sub rDiv_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outNum As Longint, Byref outDen As Longint)
    If q1 = 0 Or q2 = 0 Then
        evalError_("Division by zero in rational addition")
        outNum = 0: outDen = 1
        Exit Sub
    End If
    
    If p2 = 0 Then
        evalError_("Division by zero in rational arithmetic")
        outNum = 0: outDen = 1
        Exit Sub
    End If
    rMul_(p1, q1, q2, p2, outNum, outDen)
End Sub

Function rMulOverflow_(a As Longint, b As Longint) As Boolean
    If a = 0 Or b = 0 Then Return False
    
    Dim absA As Longint = Abs(a)
    Dim absB As Longint = Abs(b)
    
    If absA > Clngint(9223372036854775807) \ absB Then Return True
    
    Return False
End Function

' Potencia entera exacta: (p/q)^n mediante exponenciación binaria
Sub rPow_(p As Longint, q As Longint, expVal As Longint, Byref outNum As Longint, Byref outDen As Longint)
    If q = 0 Then
        evalError_("Division by zero in rational addition")
        outNum = 0: outDen = 1
        Exit Sub
    End If
    
    If expVal = 0 Then
        outNum = 1: outDen = 1
        Exit Sub
    End If
    
    Dim baseN As Longint = p
    Dim baseD As Longint = q
    Dim e As Longint = expVal
    If e < 0 Then
        If baseN = 0 Then
            evalError_("Division by zero in negative rational power")
            outNum = 0: outDen = 1
            Exit Sub
        End If
        Swap baseN, baseD
        e = -e
    End If
    rNormalize_(baseN, baseD)
    
    Dim resN As Longint = 1
    Dim resD As Longint = 1
    While e > 0
        If (e And 1) <> 0 Then
            If rMulOverflow_(resN, baseN) Or rMulOverflow_(resD, baseD) Then
                evalError_("Rational power overflow")
                outNum = 0: outDen = 1
                Exit Sub
            End If
            
            resN *= baseN
            resD *= baseD
        End If
        
        e Shr= 1
        
        If e > 0 Then
            If rMulOverflow_(baseN, baseN) Or rMulOverflow_(baseD, baseD) Then
                evalError_("Rational power overflow")
                outNum = 0: outDen = 1
                Exit Sub
            End If
            
            baseN *= baseN
            baseD *= baseD
        End If
    Wend
    outNum = resN
    outDen = resD
    rNormalize_(outNum, outDen)
End Sub

' Módulo exacto: (p1/q1) mod (p2/q2) = ((p1*q2) mod (p2*q1)) / (q1*q2)
Sub rMod_(p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint, Byref outNum As Longint, Byref outDen As Longint)
    If q1 = 0 Or q2 = 0 Then
        evalError_("Division by zero in rational addition")
        outNum = 0: outDen = 1
        Exit Sub
    End If
    
    If p2 = 0 Then
        evalError_("Division by zero in rational modulo")
        outNum = 0: outDen = 1
        Exit Sub
    End If
    Dim g As Longint = rGcd_(q1, q2)
    Dim q1Red As Longint = q1 \ g
    Dim q2Red As Longint = q2 \ g
    Dim aScaled As Longint = p1 * q2Red
    Dim bScaled As Longint = p2 * q1Red
    outNum = aScaled Mod bScaled
    outDen = q1Red * q2
    rNormalize_(outNum, outDen)
End Sub
