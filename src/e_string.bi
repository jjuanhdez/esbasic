' e_string.bi - Procesamiento Avanzado de Cadenas y Formato

/'
Módulo de manipulación y formateo de texto en tiempo de ejecución:
- Extracción, búsqueda y transformación: Left$, Right$, Mid$, Instr, rinstr,
Trim$, Ltrim$, Rtrim$, Ucase$, Lcase$, replace$, reverse$, repeat$.
- Tokenización y unión: split, join$, word$, wordcount.
- Conversión y formato: Str$, Val, Chr$, Asc, Bin$, Hex$, Oct$, Format$ y
motor completo de plantillas Print USING.
'/

#include once "e_types.bi"
#include once "e_arrays.bi"
#include once "string.bi"      ' para Format

' --- DECLARACIONES ANTICIPADAS OBLIGATORIAS ---
'Declare Function strLeft_(s As String, n As Integer) As String 
'Declare Function strRight_(s As String, n As Integer) As String 
'Declare Function strMid_(s As String, startPos As Integer, lengthVal As Integer = -1) As String
'Declare Function strSlice_(s As String, startIdx As Integer, endIdx As Integer = 0, hasEnd As Boolean = False) As String
'Declare Function strInstr_(startPos As Integer, src As String, subStr As String) As Integer
'Declare Function strReplace_(src As String, findStr As String, repStr As String) As String
'Declare Function strWord_(src As String, wordNum As Integer, sep As String = " ") As String
'Declare Function strToBase_(numVal As Double, baseNum As Integer, minDigits As Integer = 0) As String
'Declare Function strFormat_(Byval numVal As Double, Byval fmtSpec As String) As String
'Declare Function strJoin_(arrName As String, sep As String = "") As String
'Declare Function strSplit_(src As String, sep As String, arrName As String) As Boolean
'Declare Function strRepeat_(n As Integer, s As String) As String
'Declare Function strSpace_(n As Integer) As String
'Declare Function strRinstr_(src As String, subStr As String, startPos As Integer) As Integer
'Declare Function strPadLeft_(s As String, width As Integer) As String
'Declare Function strGroup3_(digits As String) As String


' 1. EXTRACCIÓN Y REBANADO DE SUBCADENAS (LEFT$, RIGHT$, MID$, SLICE$)

Function strLeft_(s As String, n As Integer) As String
    If n <= 0 Or Len(s) = 0 Then Return ""
    If n >= Len(s) Then Return s
    Return Left(s, n)
End Function

Function strRight_(s As String, n As Integer) As String
    If n <= 0 Or Len(s) = 0 Then Return ""
    If n >= Len(s) Then Return s
    Return Right(s, n)
End Function

' Extrae subcadena desde startPos (1-based); si lengthVal < 0 toma hasta el final
Function strMid_(s As String, startPos As Integer, lengthVal As Integer = -1) As String
    Dim slen As Integer = Len(s)
    If slen = 0 Or startPos < 1 Or startPos > slen Then Return ""
    If lengthVal < 0 Then Return Mid(s, startPos)
    If lengthVal = 0 Then Return ""
    Return Mid(s, startPos, lengthVal)
End Function

' Rebanado estilo slice (0-based, admite índices negativos y extremo abierto)
Function strSlice_(s As String, startIdx As Integer, endIdx As Integer, hasEnd As Boolean) As String
    Dim slen As Integer = Len(s)
    If slen = 0 Then Return ""
    
    Dim st As Integer = startIdx
    If st < 0 Then st = slen + st
    If st < 0 Then st = 0
    If st >= slen Then Return ""
    
    Dim en As Integer = Iif(hasEnd, endIdx, slen)
    If en <= st Then Return ""
    If en > slen Then en = slen
    
    Return Mid(s, st + 1, en - st)
End Function

' 2. BÚSQUEDA INVERSA, REEMPLAZO GLOBAL Y REPETICIÓN

' Búsqueda de subcadena de derecha a izquierda (1-based; 0 si no existe)
Function strRinstr_(s As String, subStr As String, startPos As Integer = 0) As Integer
    Dim slen As Integer = Len(s)
    Dim subLen As Integer = Len(subStr)
    If slen = 0 Or subLen = 0 Or subLen > slen Then Return 0
    
    Dim maxStart As Integer = slen - subLen + 1
    If startPos > 0 And startPos < maxStart Then maxStart = startPos
    
    For i As Integer = maxStart To 1 Step -1
        If Mid(s, i, subLen) = subStr Then Return i
    Next
    Return 0
End Function

' Sustituye todas las apariciones de oldSub por newSub dentro de s
Function strReplace_(s As String, oldSub As String, newSub As String) As String
    Dim oldLen As Integer = Len(oldSub)
    If oldLen = 0 Or Len(s) = 0 Then Return s
    
    Dim res As String = ""
    Dim posic As Integer = 1
    Dim found As Integer = Instr(posic, s, oldSub)
    
    While found > 0
        res &= Mid(s, posic, found - posic) & newSub
        posic = found + oldLen
        found = Instr(posic, s, oldSub)
    Wend
    
    If posic <= Len(s) Then res &= Mid(s, posic)
    Return res
End Function

' Repite un patrón de cadena 'count' veces
'   strRepeat_(4, "ab") -> "abababab"
'   strRepeat_(3, "-")  -> "---"
Function strRepeat_(count As Integer, pattern As String) As String
    If count <= 0 Or Len(pattern) = 0 Then Return ""
    Dim res As String = ""
    For i As Integer = 1 To count
        res &= pattern
    Next
    Return res
    'Return String(count, pattern)  ' Sólo repite el 1er carácter de pattern
End Function

' 3. TOKENIZACIÓN, DIVISIÓN EN ARRAYS Y UNIÓN (WORD$, SPLIT, JOIN$)

' Extrae la palabra/campo número wordIdx (1-based) separado por sep
Function strWord_(s As String, wordIdx As Integer, sep As String = " ") As String
    If wordIdx < 1 Or Len(s) = 0 Then Return ""
    If Len(sep) = 0 Then sep = " "
    
    Dim currentIdx As Integer = 0
    Dim slen As Integer = Len(s)
    Dim sepLen As Integer = Len(sep)
    
    ' Si el separador es un espacio, colapsar secuencias de espacios múltiples
    If sep = " " Then
        Dim i As Integer = 1
        While i <= slen
            While i <= slen Andalso (Mid(s, i, 1) = " " Or Mid(s, i, 1) = Chr(9)): i += 1: Wend
            If i > slen Then Exit While
            Dim wStart As Integer = i
            While i <= slen Andalso Mid(s, i, 1) <> " " Andalso Mid(s, i, 1) <> Chr(9): i += 1: Wend
            currentIdx += 1
            If currentIdx = wordIdx Then Return Mid(s, wStart, i - wStart)
        Wend
        Return ""
    End If
    
    ' Separador explícito: conserva campos vacíos entre delimitadores
    Dim posic As Integer = 1
    While True
        currentIdx += 1
        Dim found As Integer = Instr(posic, s, sep)
        If found = 0 Then
            If currentIdx = wordIdx Then Return Mid(s, posic)
            Return ""
        End If
        If currentIdx = wordIdx Then Return Mid(s, posic, found - posic)
        posic = found + sepLen
    Wend
    Return ""
End Function

' Divide una cadena s mediante sep y almacena los fragmentos en el array 1D destArr$
Function strSplit_(s As String, sep As String, destArrName As String) As Boolean
    Dim cleanArr As String = Trim(destArrName)
    
    If Len(cleanArr) = 0 Or Right(cleanArr, 1) <> "$" Then
        evalError_("Expected destination string array in SPLIT: " & cleanArr)
        Return False
    End If
    
    ' Caso cadena vacía -> array vacío de 0 elementos
    If Len(s) = 0 Then
        Return arrayCreate_(g_arrays, cleanArr, 1, 0, -1)
    End If
    
    ' Si sep es "", dividir carácter a carácter
    If Len(sep) = 0 Then
        Dim nChars As Integer = Len(s)
        If Not arrayCreate_(g_arrays, cleanArr, 1, 0, nChars - 1) Then Return False
        Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, cleanArr)
        For i As Integer = 0 To nChars - 1
            arr->strData[i] = Mid(s, i + 1, 1)
        Next
        Return True
    End If
    
    ' Contar ocurrencias para dimensionar exactamente en una pasada
    Dim sepLen As Integer = Len(sep)
    Dim count As Integer = 1
    Dim scanPos As Integer = 1
    Dim fPos As Integer = Instr(scanPos, s, sep)
    While fPos > 0
        count += 1
        scanPos = fPos + sepLen
        fPos = Instr(scanPos, s, sep)
    Wend
    
    If Not arrayCreate_(g_arrays, cleanArr, 1, 0, count - 1) Then Return False
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, cleanArr)
    
    Dim idx As Integer = 0
    scanPos = 1
    fPos = Instr(scanPos, s, sep)
    While fPos > 0
        arr->strData[idx] = Mid(s, scanPos, fPos - scanPos)
        idx += 1
        scanPos = fPos + sepLen
        fPos = Instr(scanPos, s, sep)
    Wend
    arr->strData[idx] = Mid(s, scanPos)
    Return True
End Function

' Une los elementos de un array 1D en una única cadena intercalando sep
Function strJoin_(arrName As String, sep As String = "") As String
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If arr = 0 Or arr->dims <> 1 Then
        evalError_("Expected 1D array in JOIN$: " & arrName)
        Return ""
    End If
    
    Dim total As Integer = arr->upperBound - arr->lowerBound + 1
    If total <= 0 Then Return ""
    If (arr->isStr And arr->strData = 0) Or ((Not arr->isStr) And arr->numData = 0) Then Return ""
    
    Dim res As String = ""
    For i As Integer = 0 To total - 1
        If i > 0 Then res &= sep
        If arr->isStr Then
            res &= arr->strData[i]
        Else
            res &= Trim(Str(arr->numData[i]))
        End If
    Next
    Return res
End Function

' 4. CONVERSIÓN DE BASES NUMÉRICAS Y FORMATEO (BASE$, FORMAT$)

' Convierte un entero a cualquier base entre 2 y 36 con relleno opcional minDigits
Function strToBase_(numVal As Double, baseNum As Integer, minDigits As Integer = 0) As String
    If baseNum < 2 Or baseNum > 36 Then
        evalError_("Base out of range in BASE$ (must be 2..36)")
        Return ""
    End If
    
    If minDigits < 0 Then minDigits = 0
    
    Const DIGITS As String = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    Dim n As Longint = Clngint(Fix(numVal))
    Dim neg As Boolean = (n < 0)
    Dim u As Ulongint = Culngint(Abs(n))
    
    Dim res As String = ""
    If u = 0ULL Then
        res = "0"
    Else
        While u > 0ULL
            Dim remDigit As Integer = Int(u Mod Culngint(baseNum))
            res = Mid(DIGITS, remDigit + 1, 1) & res
            u \= Culngint(baseNum)
        Wend
    End If
    
    While Len(res) < minDigits
        res = "0" & res
    Wend
    
    If neg Then res = "-" & res
    Return res
End Function

' Rellena con espacios a la izquierda hasta el ancho indicado
Private Function strPadLeft_(s As String, ancho As Integer) As String
    Dim r As String = s
    While Len(r) < ancho
        r = " " & r
    Wend
    Return r
End Function

' Inserta separador de miles cada 3 dígitos
Private Function strGroup3_(digits As String) As String
    Dim r As String = ""
    Dim cnt As Integer = 0
    
    For i As Integer = Len(digits) To 1 Step -1
        r = Mid(digits, i, 1) & r
        cnt += 1
        If (cnt Mod 3) = 0 And i > 1 Then r = "," & r
    Next
    
    Return r
End Function

' Formatea un valor numérico siguiendo un patrón de formato estilo PRINT USING
' Un patrón de formato es una plantilla donde cada carácter tiene
' un significado especial:
'
'   #    -> posición de dígito (se rellena con espacio o con 0)
'   .    -> punto decimal
'   ,    -> separador de miles (agrupa de 3 en 3)
'   +    -> fuerza mostrar siempre el signo
'   -    -> muestra espacio si es positivo, '-' si es negativo
'   ^^^^ -> fuerza notación científica (4 o más carets)
Function strFormat_(Byval numVal As Double, Byval fmtSpec As String) As String
    Dim f As String = Trim(fmtSpec)
    ' Si no hay patrón, devolvemos el número en su forma normal.
    If Len(f) = 0 Then Return Trim(Str(numVal))
    
    ' Detectar ^^^^ (4 o más carets) para notación científica
    Dim sciCount As Integer = 0
    
    For i As Integer = 1 To Len(f)
        If Mid(f, i, 1) = "^" Then sciCount += 1
    Next
    
    Dim useSci As Boolean = (sciCount >= 4)
    
    ' Analizar el patrón
    Dim intDigits As Integer = 0
    Dim fracDigits As Integer = 0
    ' ¿El patrón pide separador de miles?
    Dim hasComma As Boolean = (Instr(f, ",") > 0)
    Dim wantSign As Integer = 0     ' 0 = ninguno, 1 = +, -1 = -
    
    If Instr(f, "+") > 0 Then wantSign = 1
    If Instr(f, "-") > 0 And wantSign = 0 Then wantSign = -1
    
    Dim afterDot As Boolean = False
    Dim intZeroPad As Boolean = False
    
    For i As Integer = 1 To Len(f)
        Dim c As String = Mid(f, i, 1)
        If c = "." Then
            afterDot = True
        Elseif c = "#" Orelse c = "0" Then
            If afterDot Then
                fracDigits += 1
            Else
                intDigits += 1
                If c = "0" Then intZeroPad = True
            End If
        End If
    Next
    
    ' Si el patrón no tenía ningún '#', asumimos al menos un dígito.
    If intDigits = 0 And fracDigits = 0 Then intDigits = 1
    
    Dim neg As Boolean = (numVal < 0.0)
    Dim av As Double = Abs(numVal)
    Dim body As String
    
    If useSci Then
        ' Normalizar mantisa en [1, 10)
        Dim expo As Integer = 0
        
        If av <> 0.0 Then
            ' Si es grande, dividimos por 10 hasta que quede < 10.
            While av >= 10.0
                av /= 10.0
                expo += 1
            Wend
            ' Si es pequeño, multiplicamos por 10 hasta que quede >= 1.
            While av < 1.0
                av *= 10.0
                expo -= 1
            Wend
        End If
        
        ' Redondear mantisa a los decimales pedidos.
        Dim scale As Double = 10.0 ^ fracDigits
        Dim mant As Double = Int(av * scale + 0.5) / scale
        
        ' Si al redondear llegamos a 10 (por ejemplo 9.99 -> 10.0),
        ' reajustamos a 1.0 y subimos el exponente.
        If mant >= 10.0 Then
            mant /= 10.0
            expo += 1
        End If
        
        ' Convertimos la mantisa a texto.
        Dim mantStr As String = Trim(Str(mant))
        Dim mDot As Integer = Instr(mantStr, ".")
        ' Ajustamos el número de decimales exactamente al patrón.
        If fracDigits > 0 Then
            If mDot = 0 Then
                ' No había punto: lo añadimos con los ceros necesarios.
                mantStr &= "." & String(fracDigits, "0")
            Else
                Dim curFrac As Integer = Len(mantStr) - mDot
                
                If curFrac < fracDigits Then
                    ' Faltan decimales: añadimos ceros.
                    mantStr &= String(fracDigits - curFrac, "0")
                Elseif curFrac > fracDigits Then
                    ' Sobran decimales: recortamos.
                    mantStr = Left(mantStr, mDot + fracDigits)
                End If
            End If
        Elseif mDot > 0 Then
            ' Sin decimales: quitamos la parte decimal entera.
            mantStr = Left(mantStr, mDot - 1)
        End If
        
        ' Exponente con signo y dos dígitos: E+04, E-05.
        Dim expSign As String = Iif(expo < 0, "-", "+")
        Dim expAbs As Integer = Abs(expo)
        Dim expStr As String = Right("00" & Trim(Str(expAbs)), 2)
        
        body = mantStr & "E" & expSign & expStr
        
    Else
        ' Notación fija
        ' Redondeamos el valor absoluto a los decimales pedidos.
        Dim scale As Double = 10.0 ^ fracDigits
        Dim rounded As Double = Int(av * scale + 0.5) / scale
        ' Separamos parte entera y fraccionaria.
        Dim intPart As Double = Int(rounded)
        Dim fracPart As Double = rounded - intPart
        
        Dim intStr As String = Trim(Str(intPart))
        
        If intZeroPad Then
            While Len(intStr) < intDigits
                intStr = "0" & intStr
            Wend
        End If
        
        ' Si el patrón lleva comas, agrupamos de 3 en 3.
        If hasComma Then intStr = strGroup3_(intStr)
        
        If fracDigits > 0 Then
            ' Convertimos la parte fraccionaria a un entero escalado
            ' para poder rellenarla con ceros a la izquierda.
            Dim fracInt As Longint = Clngint(Int(fracPart * scale + 0.5))
            Dim fracStr As String = Right(String(fracDigits, "0") & Trim(Str(fracInt)), fracDigits)
            body = intStr & "." & fracStr
        Else
            body = intStr
        End If
        
        ' Respetamos el número de '#' de la parte entera añadiendo espacios a la izquierda.
        If Not intZeroPad Then body = strPadLeft_(body, intDigits)
    End If
    
    ' Aplicar signo
    If neg Then
        body = "-" & body
    Elseif wantSign = 1 Then
        body = "+" & body
    Elseif wantSign = -1 Then
        body = " " & body
    End If
    
    Return body
End Function
