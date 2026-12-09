' e_complx.bi - Aritmética y Funciones Trascendentes Complejas 

/'
Módulo de soporte nativo para números complejos z = a + bi (Double + Double*i):
- Codificación/decodificación interna en g_vars ("CPLX:re,im") y formateo legible.
- Módulo (cAbs_) y división (cDiv_) numéricamente estables (algoritmo de Smith).
- Exponencial, logaritmos naturales y decimales, raíz cuadrada y potencias (z1 ^ z2).
- Funciones trigonométricas e hiperbólicas directas e inversas sobre C.
'/

/' Los lenguajes más influyentes en el manejo de números complejos
'• Fortran (desde FORTRAN IV / 66): Pionero absoluto en incorporar COMPLEX como 
'  tipo de dato nativo del lenguaje, permitiendo operar con ellos usando los 
'  mismos símbolos (+, -, *, /, **) que con los números reales.
'• MATLAB / GNU Octave: Popularizó la unidad imaginaria como sufijo pegado al 
'  número (3 + 4i o 3 + 4j) y la visualización directa en consola en formato 
'  binomial (3.0000 + 4.0000i), exactamente el estilo que usa es>BASIC.
'• Python: Adoptó el sufijo j (3 + 4j, heredado de la ingeniería eléctrica) 
'  junto con el constructor complex(re, im) y el módulo cmath (phase, polar, rect, exp, sqrt).
'• Julia: Llevó los complejos al cómputo científico moderno con la constante im 
'  (3 + 4im) y despacho múltiple para que cualquier función matemática funcione 
'  con reales o complejos sin cambiar de nombre.
'• C99 / C++ (<complex.h> / std::complex): Estandarizó la aritmética compleja en
'  programación de sistemas con funciones como cabs, carg, conj, cexp, clog y 
'  csqrt (nombres que usamos en e_complx.bi).
'/

Private Const CPLX_PI As Double = 3.1415926535897932

' --- Declaraciones anticipadas internas ---
'Declare Function cEncode_(re As Double, im As Double) As String
'Declare Function cIsNumeric_(s As String) As Boolean
'Declare Function cDecode_(rawVal As String, Byref outRe As Double, Byref outIm As Double) As Boolean
'Declare Function cFormat_(re As Double, im As Double) As String
' --- Operaciones aritméticas básicas ---
'Declare Sub cAdd_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cSub_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cMul_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cDiv_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cPow_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
' --- Valor absoluto, exponencial, logaritmos y raíz cuadrada ---
'Declare Function cAbs_(re As Double, im As Double) As Double
Declare Sub cExp_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
Declare Sub cLog_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cLog10_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cSqrt_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
' --- Trigonometría e hipervólicas (directas e inversas) ---
'Declare Sub cSin_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cCos_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cTan_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
' --- Conversión entre radianes y grados: deg(rad), rad(deg) ---
'Declare Function mathDeg_(radVal As Double) As Double
'Declare Function mathRad_(degVal As Double) As Double
' --- Hiperbólicas complejas ---
'Declare Sub cSinh_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cCosh_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cTanh_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
' --- Trigonométricas inversas complejas ---
'Declare Sub cAsin_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cAcos_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
'Declare Sub cAtan_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
' --- Coordenadas polares desde complejo ---
'Declare Function cPolar_(re As Double, im As Double, modo As Integer) As Double

' 1. SERIALIZACIÓN, DECODIFICACIÓN Y FORMATEO DE NÚMEROS COMPLEJOS
' Serializa (re, im) al formato interno de almacenamiento en g_vars ("CPLX:re,im")
Function cEncode_(re As Double, im As Double) As String
    Return "CPLX:" & Trim(Str(re)) & "," & Trim(Str(im))
End Function

Private Function cIsNumeric_(s As String) As Boolean
    Dim t As String = Trim(s)
    If Len(t) = 0 Then Return False
    
    If Left(t, 1) = "-" Or Left(t, 1) = "+" Then t = Mid(t, 2)
    If Len(t) = 0 Then Return False
    
    Dim hasDigit As Boolean = False
    Dim hasDot As Boolean = False
    Dim hasExp As Boolean = False
    
    /'
    For k As Integer = 1 To Len(t)
        Dim c As String = Mid(t, k, 1)
        If c >= "0" Andalso c <= "9" Then
            hasDigit = True
        Elseif c = "." Andalso hasDot = False Then
            hasDot = True
        Elseif (c = "e" Orelse c = "E") Andalso hasDigit Andalso (hasExp = False) Then
            hasExp = True
        Elseif (c = "-" Orelse c = "+") Andalso hasExp Andalso (k > 1) Then
            ' Signo tras E/e
        Else
            Return False
        End If
    Next
    '/
    For k As Integer = 1 To Len(t)
        Dim c As String = Mid(t, k, 1)
        
        Dim isDigit   As Boolean = (c >= "0" Andalso c <= "9")
        Dim isDot     As Boolean = (c = ".")
        Dim isExpMark As Boolean = (c = "e") Orelse (c = "E")
        Dim isSign    As Boolean = (c = "-") Orelse (c = "+")
        
        If isDigit Then
            hasDigit = True
        Elseif isDot Then
            If hasDot Then Return False
            hasDot = True
        Elseif isExpMark Then
            If (hasDigit = False) Orelse hasExp Then Return False
            hasExp = True
        Elseif isSign Then
            If Not hasExp Then Return False
        Else
            Return False
        End If
    Next
    
    Return hasDigit
End Function

' Intenta decodificar una cadena "CPLX:re,im"; devuelve True si es compleja
Function cDecode_(rawVal As String, Byref outRe As Double, Byref outIm As Double) As Boolean
    outRe = 0.0: outIm = 0.0
    
    If Left(rawVal, 5) <> "CPLX:" Then Return False
    
    Dim body As String = Mid(rawVal, 6)
    Dim commaPos As Integer = Instr(body, ",")
    If commaPos <= 1 Or commaPos = Len(body) Then Return False
    
    Dim rePart As String = Left(body, commaPos - 1)
    Dim imPart As String = Mid(body, commaPos + 1)
    If Not cIsNumeric_(rePart) Orelse Not cIsNumeric_(imPart) Then Return False
    
    outRe = Val(rePart)
    outIm = Val(imPart)
    
    Return True
End Function

' Formatea un número complejo en notación matemática estándar (ej. "3 + 4i", "-2i", "5")
Function cFormat_(re As Double, im As Double) As String
    Dim r As Double = Iif(Abs(re) < 1e-15, 0.0, re)
    Dim m As Double = Iif(Abs(im) < 1e-15, 0.0, im)
    If m = 0.0 Then Return Trim(Str(r))
    
    Dim imStr As String
    If m = 1.0 Then
        imStr = "i"
    Elseif m = -1.0 Then
        imStr = "-i"
    Else
        imStr = Trim(Str(m)) & "i"
    End If
    
    If r = 0.0 Then Return imStr
    If m > 0.0 Then Return Trim(Str(r)) & " + " & imStr
    
    Dim absIm As Double = Abs(m)
    Dim absImStr As String = Iif(m = -1.0, "i", Trim(Str(Abs(absIm))) & "i")
    
    Return Trim(Str(r)) & " - " & absImStr
End Function


' 2. ARITMÉTICA BÁSICA Y ESTABLE EN C (+, -, *, /, ^, ABS)
' Módulo |z| = sqrt(re^2 + im^2) sin riesgo de overflow intermedio
Function cAbs_(re As Double, im As Double) As Double
    Dim a As Double = Abs(re)
    Dim b As Double = Abs(im)
    If a = 0.0 Then Return b
    If b = 0.0 Then Return a
    If a >= b Then
        Dim ratio As Double = b / a
        Return a * Sqr(1.0 + ratio * ratio)
    Else
        Dim ratio As Double = a / b
        Return b * Sqr(1.0 + ratio * ratio)
    End If
End Function

' --- Operaciones aritméticas básicas ---
Sub cAdd_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
    outRe = r1 + r2
    outIm = i1 + i2
End Sub

Sub cSub_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
    outRe = r1 - r2
    outIm = i1 - i2
End Sub

' Producto complejo: (r1 + i1*i) * (r2 + i2*i) = (r1*r2 - i1*i2) + (r1*i2 + i1*r2)*i
Sub cMul_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
    outRe = r1 * r2 - i1 * i2
    outIm = r1 * i2 + i1 * r2
End Sub

' División compleja estable mediante el algoritmo de escalado de Smith
Sub cDiv_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
    outRe = 0.0 : outIm = 0.0
    
    If r2 = 0.0 Andalso i2 = 0.0 Then
        evalError_("Division by zero in complex arithmetic")
        outRe = 0.0: outIm = 0.0
        Exit Sub
    End If
    If Abs(r2) >= Abs(i2) Then
        Dim ratio As Double = i2 / r2
        Dim denom As Double = r2 + i2 * ratio
        outRe = (r1 + i1 * ratio) / denom
        outIm = (i1 - r1 * ratio) / denom
    Else
        Dim ratio As Double = r2 / i2
        Dim denom As Double = i2 + r2 * ratio
        outRe = (r1 * ratio + i1) / denom
        outIm = (i1 * ratio - r1) / denom
    End If
End Sub

' Potencia compleja general: z1 ^ z2 = exp(z2 * ln(z1))
Sub cPow_(r1 As Double, i1 As Double, r2 As Double, i2 As Double, Byref outRe As Double, Byref outIm As Double)
    outRe = 0.0 : outIm = 0.0
    
    ' 0 ^ 0 = 1 por convención de esBASIC
    If r1 = 0.0 Andalso i1 = 0.0 Then
        outRe = Iif(r2 = 0.0 Andalso i2 = 0.0, 1.0, 0.0)
        outIm = 0.0
        Exit Sub
    End If
    
    ' Exponente entero: potencia binaria exacta
    If i2 = 0.0 Andalso r2 = Fix(r2) Andalso Abs(r2) <= 1024.0 Then
        Dim n As Longint = Clngint(r2)
        Dim negExp As Boolean = (n < 0)
        
        If negExp Then n = -n
        
        Dim baseRe As Double = r1
        Dim baseIm As Double = i1
        Dim resRe As Double = 1.0
        Dim resIm As Double = 0.0
        
        While n > 0
            If (n And 1) <> 0 Then
                Dim tmpRe As Double = resRe * baseRe - resIm * baseIm
                Dim tmpIm As Double = resRe * baseIm + resIm * baseRe
                
                resRe = tmpRe
                resIm = tmpIm
            End If
            
            n Shr= 1
            
            If n > 0 Then
                Dim bRe As Double = baseRe * baseRe - baseIm * baseIm
                Dim bIm As Double = 2.0 * baseRe * baseIm
                
                baseRe = bRe
                baseIm = bIm
            End If
        Wend
        
        If negExp Then
            Dim invRe As Double, invIm As Double
            cDiv_(1.0, 0.0, resRe, resIm, invRe, invIm)
            
            outRe = invRe
            outIm = invIm
        Else
            outRe = resRe
            outIm = resIm
        End If
        
        Exit Sub
    End If
    
    ' Exponente complejo o no entero: fórmula general
    Dim lnRe As Double, lnIm As Double
    Dim prodRe As Double, prodIm As Double
    
    cLog_(r1, i1, lnRe, lnIm)
    cMul_(r2, i2, lnRe, lnIm, prodRe, prodIm)
    cExp_(prodRe, prodIm, outRe, outIm)
End Sub


' 3. EXPONENCIAL, LOGARITMOS Y RAÍZ CUADRADA PRINCIPAL
' Exponencial compleja: exp(a + bi) = exp(a) * (cos(b) + i*sin(b))
Sub cExp_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim ea As Double = Exp(re)
    outRe = ea * Cos(im)
    outIm = ea * Sin(im)
End Sub

' Logaritmo natural complejo (rama principal): ln(z) = ln(|z|) + i*atan2(im, re)
Sub cLog_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    If re = 0.0 Andalso im = 0.0 Then
        outRe = -mathInf_() : outIm = 0.0
        evalError_("Domain error in CLOG(0)")
        Exit Sub
    End If
    
    outRe = Log(cAbs_(re, im))
    outIm = Atan2(im, re)
End Sub

' Logaritmo decimal complejo: log10(z) = ln(z) / ln(10)
Sub cLog10_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Const INV_LN10 As Double = 0.43429448190325182765
    Dim lnRe As Double, lnIm As Double
    cLog_(re, im, lnRe, lnIm)
    outRe = lnRe * INV_LN10
    outIm = lnIm * INV_LN10
End Sub

' Raíz cuadrada compleja principal (con parte real >= 0)
Sub cSqrt_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim mag As Double = cAbs_(re, im)
    If mag = 0.0 Then
        outRe = 0.0: outIm = 0.0
        Exit Sub
    End If
    If re >= 0.0 Then
        Dim t As Double = Sqr(0.5 * (mag + re))
        outRe = t
        outIm = 0.5 * im / t
    Else
        Dim t As Double = Sqr(0.5 * (mag - re))
        outRe = 0.5 * Abs(im) / t
        outIm = Iif(im >= 0.0, t, -t)
    End If
End Sub


' 4. TRIGONOMETRÍA E HIPERBÓLICAS EN C (DIRECTAS E INVERSAS)
' sin(a + bi) = sin(a)*cosh(b) + i*cos(a)*sinh(b)
Sub cSin_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim eb As Double = Exp(im)
    Dim emb As Double = Exp(-im)
    outRe = Sin(re) * 0.5 * (eb + emb)
    outIm = Cos(re) * 0.5 * (eb - emb)
End Sub

' cos(a + bi) = cos(a)*cosh(b) - i*sin(a)*sinh(b)
Sub cCos_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim eb As Double = Exp(im)
    Dim emb As Double = Exp(-im)
    outRe = Cos(re) * 0.5 * (eb + emb)
    outIm = -Sin(re) * 0.5 * (eb - emb)
End Sub

' tan(z) = sin(z) / cos(z)
Sub cTan_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim sRe As Double, sIm As Double, cRe As Double, cIm As Double
    cSin_(re, im, sRe, sIm)
    cCos_(re, im, cRe, cIm)
    cDiv_(sRe, sIm, cRe, cIm, outRe, outIm)
End Sub

' --- Conversión entre radianes y grados: deg(rad), rad(deg) ---
Function mathDeg_(radVal As Double) As Double
    If mathIsNan_(radVal) Then Return mathNan_()
    Return radVal * (180.0 / 3.14159265358979323846)
End Function

Function mathRad_(degVal As Double) As Double
    If mathIsNan_(degVal) Then Return mathNan_()
    Return degVal * (3.14159265358979323846 / 180.0)
End Function

' --- Hiperbólicas complejas ---
' sinh(a + bi) = sinh(a)*cos(b) + i*cosh(a)*sin(b)
Sub cSinh_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim ea As Double = Exp(re)
    Dim ema As Double = Exp(-re)
    outRe = 0.5 * (ea - ema) * Cos(im)
    outIm = 0.5 * (ea + ema) * Sin(im)
End Sub

' cosh(a + bi) = cosh(a)*cos(b) + i*sinh(a)*sin(b)
Sub cCosh_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim ea As Double = Exp(re)
    Dim ema As Double = Exp(-re)
    outRe = 0.5 * (ea + ema) * Cos(im)
    outIm = 0.5 * (ea - ema) * Sin(im)
End Sub

' tanh(z) = sinh(z) / cosh(z)
Sub cTanh_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim shRe As Double, shIm As Double, chRe As Double, chIm As Double
    cSinh_(re, im, shRe, shIm)
    cCosh_(re, im, chRe, chIm)
    cDiv_(shRe, shIm, chRe, chIm, outRe, outIm)
End Sub

' --- Trigonométricas inversas complejas (definidas mediante logaritmos complejos) ---
' asin(z) = -i * ln(i*z + sqrt(1 - z^2))
Sub cAsin_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim z2Re As Double, z2Im As Double
    cMul_(re, im, re, im, z2Re, z2Im)
    Dim sqRe As Double, sqIm As Double
    cSqrt_(1.0 - z2Re, -z2Im, sqRe, sqIm)
    ' i * z = -im + re*i
    Dim argRe As Double = -im + sqRe
    Dim argIm As Double = re + sqIm
    Dim lnRe As Double, lnIm As Double
    cLog_(argRe, argIm, lnRe, lnIm)
    ' -i * (lnRe + lnIm*i) = lnIm - lnRe*i
    outRe = lnIm
    outIm = -lnRe
End Sub

' acos(z) = pi/2 - asin(z)
Sub cAcos_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    Dim asRe As Double, asIm As Double
    cAsin_(re, im, asRe, asIm)
    outRe = 0.5 * CPLX_PI - asRe
    outIm = -asIm
End Sub

' atan(z) = (i / 2) * ln((1 - iz) / (1 + iz))
Sub cAtan_(re As Double, im As Double, Byref outRe As Double, Byref outIm As Double)
    ' 1 - iz = (1 + im) - rei ; 1 + iz = (1 - im) + rei
    Dim qRe As Double, qIm As Double
    cDiv_(1.0 + im, -re, 1.0 - im, re, qRe, qIm)
    Dim lnRe As Double, lnIm As Double
    cLog_(qRe, qIm, lnRe, lnIm)
    ' (i / 2) * (lnRe + lnImi) = -0.5lnIm + 0.5lnRei
    outRe = -0.5 * lnIm
    outIm = 0.5 * lnRe
End Sub

' Coordenadas polares desde complejo z = a + bi:
' modo = 0 -> devuelve módulo r = |z|
' modo = 1 -> devuelve argumento/ángulo theta = arg(z) en radianes (-pi .. pi]
Function cPolar_(re As Double, im As Double, modo As Integer) As Double
    Return Iif(modo = 1, Atan2(im, re), cAbs_(re, im))
End Function
' Sobre coordenadas polares, lo esencial está cubierto entre rect(r, phi)
' (polar -> cartesiano) y cpolar(z, modo)/cabs(z)/carg(z) (cartesiano -> polar)
