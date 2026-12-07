' e_string.bi - Procesamiento Avanzado de Cadenas y Formato

/'
Módulo de manipulación y formateo de texto en tiempo de ejecución:
- Extracción, búsqueda y transformación: left$, right$, mid$, instr, rinstr,
  trim$, ltrim$, rtrim$, ucase$, lcase$, replace$, reverse$, repeat$.
- Tokenización y unión: split, join$, word$, wordcount.
- Conversión y formato: str$, val, chr$, asc, bin$, hex$, oct$, format$ y
  motor completo de plantillas PRINT USING.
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
'Declare Function strFormat_(numVal As Double, fmt As String) As String
'Declare Function strJoin_(arrName As String, sep As String = "") As String
'Declare Function strSplit_(src As String, sep As String, arrName As String) As Boolean
'Declare Function strRepeat_(n As Integer, s As String) As String
'Declare Function strSpace_(n As Integer) As String
'Declare Function strRinstr_(src As String, subStr As String, startPos As Integer) As Integer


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
    
    res &= Mid(s, posic)
    Return res
End Function

' Repite un patrón de cadena count veces
Function strRepeat_(count As Integer, pattern As String) As String
    If count <= 0 Or Len(pattern) = 0 Then Return ""
    Dim res As String = ""
    For i As Integer = 1 To count
        res &= pattern
    Next
    Return res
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
    If Right(cleanArr, 1) <> "$" Then
        Print "Expected destination string array in SPLIT: "; cleanArr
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
        Print "Expected 1D array in JOIN$: "; arrName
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
        Print "Base out of range in BASE$ (must be 2..36)"
        Return ""
    End If
    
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

' Formatea un valor numérico siguiendo una plantilla estilo PRINT USING o decimales
Function strFormat_(numVal As Double, fmtSpec As String) As String
    Dim f As String = Trim(fmtSpec)
    If Len(f) = 0 Then Return Trim(Str(numVal))
    
    ' Si la plantilla contiene '#' o '0' o '.', aplicar formato numérico
    Dim dotPos As Integer = Instr(f, ".")
    If dotPos > 0 Then
        Dim decCount As Integer = Len(f) - dotPos
        Dim scalePow As Double = 10.0 ^ decCount
        Dim rounded As Double = Fix(numVal * scalePow + Sgn(numVal) * 0.5) / scalePow
        Dim sOut As String = Trim(Str(rounded))
        Dim outDot As Integer = Instr(sOut, ".")
        If outDot = 0 Then
            sOut &= "." & String(decCount, "0")
        Else
            Dim curDecs As Integer = Len(sOut) - outDot
            If curDecs < decCount Then sOut &= String(decCount - curDecs, "0")
        End If
        Return sOut
    End If
    
    Return Trim(Str(Fix(numVal + Sgn(numVal) * 0.5)))
End Function
