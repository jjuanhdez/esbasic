' e_lexer.bi - Analizador Léxico / Tokenizador

/'
Módulo responsable de convertir el código fuente de es>BASIC en un flujo
lineal de tokens (TokenListT):
- Reconocimiento de palabras clave, identificadores con sufijos de tipo
($, %, &, !, #), literales numéricos (decimal, hexadecimal &H, binario &B,
octal &O), racionales (1/3r) e imaginarios (3+4i).
- Procesamiento de cadenas con secuencias de Escape (\n, \t, \r, \", \\).
- Soporte de comentarios clásicos (REM, '), etiquetas y números de línea.
'/

#include once "e_types.bi"
#include once "e_error.bi"

' --- DECLARACIONES ANTICIPADAS OBLIGATORIAS ---
'Declare Function getDirPath_(filePath As String) As String
'Declare Function readFile_(path As String) As String
'Function preprocessIncludes_(src As String, baseDir As String, includedFiles() As String, Byref incCount As Integer) As String
'Declare Sub addToken_(tl As TokenListT Ptr, typ As TokenType, txt As String)
'Declare Sub freeTokenList_(tl As TokenListT Ptr)
'Declare Function isAlpha_(ch As String) As Boolean
'Declare Function isDigit_(ch As String) As Boolean
'Declare Function tokenize_(source As String) As TokenListT Ptr
'Declare Function hashKey_(k As String, cap As Integer) As Integer
'Declare Function mapNew_() As MapT Ptr
'Declare Function mapResize_(m As MapT Ptr) As Boolean
'Declare Sub mapPut_(m As MapT Ptr, key As String, valor As String)
'Declare Function mapGet_(m As MapT Ptr, key As String) As String
'Declare Function mapHasKey_(m As MapT Ptr, key As String) As Boolean
'Declare Sub mapDelete_(m As MapT Ptr)


' 1. UTILIDADES DE RUTAS, LECTURA DE FICHEROS Y PREPROCESADOR IMPORT
'' Función auxiliar para extraer el directorio de una ruta (soporta "/" y "\")
Function getDirPath_(filePath As String) As String
    Dim lastSlash As Integer = 0
    For i As Integer = Len(filePath) To 1 Step -1
        Dim ch As String = Mid(filePath, i, 1)
        If ch = "/" Or ch = "\" Then
            lastSlash = i
            Exit For
        End If
    Next
    If lastSlash > 0 Then Return Left(filePath, lastSlash)
    
    Return ""
End Function

'' Lectura de archivos fuente
Function readFile_(filePath As String) As String
    Dim ff As Integer = Freefile
    If Open(filePath For Binary Access Read As #ff) <> 0 Then Return ""
    
    Dim fSize As Longint = Lof(ff)
    If fSize <= 0 Orelse fSize > 2147483647 Then
        Close #ff
        Return ""
    End If
    
    Dim buf As String = Space(Cint(fSize))
    Get #ff, , buf
    Close #ff
    
    Return buf
End Function

' Resuelve recursivamente directivas IMPORT "archivo.ebs" evitando ciclos
Function preprocessIncludes_(src As String, baseDir As String, includedFiles() As String, Byref incCount As Integer) As String
    Dim result As String = ""
    Dim posic As Integer = 1
    Dim totalLen As Integer = Len(src)
    
    While posic <= totalLen
        Dim nlPos As Integer = Instr(posic, src, Chr(10))
        Dim rawLine As String
        If nlPos > 0 Then
            rawLine = Mid(src, posic, nlPos - posic)
            posic = nlPos + 1
        Else
            rawLine = Mid(src, posic)
            posic = totalLen + 1
        End If
        If Right(rawLine, 1) = Chr(13) Then rawLine = Left(rawLine, Len(rawLine) - 1)
        
        Dim trimmed As String = Trim(rawLine)
        If Lcase(Left(trimmed, 6)) = "import" Andalso (Len(trimmed) = 6 Or Mid(trimmed, 7, 1) = " " Or Mid(trimmed, 7, 1) = Chr(9) Or Mid(trimmed, 7, 1) = """") Then
            Dim restLine As String = Trim(Mid(trimmed, 7))
            If Left(restLine, 1) = """" Andalso Right(restLine, 1) = """" Andalso Len(restLine) >= 2 Then
                Dim incRel As String = Mid(restLine, 2, Len(restLine) - 2)
                Dim fullPath As String = Iif(Instr(incRel, ":") > 0 Or Left(incRel, 1) = "/" Or Left(incRel, 1) = "\", incRel, baseDir & incRel)
                Dim lowPath As String = Lcase(fullPath)
                
                Dim alreadyInc As Boolean = False
                For k As Integer = 0 To incCount - 1
                    If includedFiles(k) = lowPath Then alreadyInc = True: Exit For
                Next
                
                If Not alreadyInc Then
                    If incCount > Ubound(includedFiles) Then
                        evalError_("Import error: too many nested imports")
                        Return result
                    End If
                    
                    includedFiles(incCount) = lowPath
                    incCount += 1
                    
                    Dim subSrc As String = readFile_(fullPath)
                    If Len(subSrc) = 0 Then
                        evalError_("Import error: Could not read file " & Chr(34) & fullPath & Chr(34))
                        Return result
                    Else
                        result &= preprocessIncludes_(subSrc, getDirPath_(fullPath), includedFiles(), incCount) & Chr(10)
                    End If
                End If
                Continue While
            End If
        End If
        
        result &= rawLine & Chr(10)
    Wend
    
    Return result
End Function

' 2. GESTIÓN DE LISTA DE TOKENS Y ANÁLISIS LÉXICO (tokenize_)
''  convertir texto fuente en tokens
Private Sub addToken_(tl As TokenListT Ptr, typ As TokenType, txt As String)
    If tl = 0 Then Exit Sub
    
    If tl->capacity <= 0 Then
        tl->capacity = 256
        tl->tokens = Callocate(Sizeof(TokenT) * tl->capacity)
        If tl->tokens = 0 Then
            evalError_("Out of memory creating token list")
            Exit Sub
        End If
        
    Elseif tl->cnt >= tl->capacity Then
        Dim oldCap As Integer = tl->capacity
        Dim newCap As Integer = oldCap * 2
        
        Dim newBuf As TokenT Ptr = Callocate(Sizeof(TokenT) * newCap)
        If newBuf = 0 Then
            evalError_("Out of memory expanding token list")
            Exit Sub
        End If
        
        For i As Integer = 0 To oldCap - 1
            newBuf[i].typ = tl->tokens[i].typ
            newBuf[i].txt = tl->tokens[i].txt
            tl->tokens[i].txt = ""
        Next
        
        Deallocate(tl->tokens)
        tl->tokens = newBuf
        tl->capacity = newCap
    End If
    
    tl->tokens[tl->cnt].typ = typ
    tl->tokens[tl->cnt].txt = txt
    tl->cnt += 1
End Sub

Sub freeTokenList_(tl As TokenListT Ptr)
    If tl = 0 Then Exit Sub
    If tl->tokens <> 0 Then
        For i As Integer = 0 To tl->cnt - 1
            tl->tokens[i].txt = ""
        Next
        Deallocate(tl->tokens)
    End If
    Deallocate(tl)
End Sub

Private Function isAlpha_(ch As String) As Boolean
    If Len(ch) = 0 Then Return False
    Dim c As Integer = Asc(ch)
    Return Cbool((c >= 65 And c <= 90) Or (c >= 97 And c <= 122) Or (c = 95))
End Function

Private Function isDigit_(ch As String) As Boolean
    If Len(ch) = 0 Then Return False
    Dim c As Integer = Asc(ch)
    Return Cbool(c >= 48 And c <= 57)
End Function

Function tokenize_(src As String) As TokenListT Ptr
    Dim tl As TokenListT Ptr = Callocate(Sizeof(TokenListT))
    If tl = 0 Then Return 0
    
    Dim state As TokenizeSt = ST_NORMAL
    Dim i As Integer = 1
    Dim n As Integer = Len(src)
    Dim atLineStart As Boolean = True
    Dim atStmtStart As Boolean = True
    
    While i <= n
        Dim ch As String = Mid(src, i, 1)
        Dim nxt As String = Iif(i < n, Mid(src, i + 1, 1), "")
        
        Select Case state
        ' --- Estado: Comentario de bloque /' ... '/ ---
        Case ST_IN_BLOCK_COMMENT
            If ch = "'" And nxt = "/" Then
                state = ST_NORMAL
                i += 2
            Else
                If ch = Chr(10) Then addToken_(tl, TK_LINE, "\n") : atLineStart = True : atStmtStart = True
                i += 1
            End If
            
            ' --- Estado: Comentario de línea ' ... ---
        Case ST_IN_COMMENT
            If ch = Chr(10) Then
                state = ST_NORMAL
                addToken_(tl, TK_LINE, "\n")
                atLineStart = True
                atStmtStart = True
            End If
            i += 1
            
            ' --- Estado: Literal de cadena "..." con escapes ---
        Case ST_IN_STRING
            Dim sBuf As String = ""
            Dim closed As Boolean = False  ' protege de cadena sin cerrar
            
            While i <= n
                Dim sc As String = Mid(src, i, 1)
                
                If sc = """" Then
                    If i < n Andalso Mid(src, i + 1, 1) = """" Then
                        ' Doble comilla "" dentro de cadena -> insertar una comilla literal "
                        sBuf &= """"
                        i += 2
                    Else
                        i += 1
                        state = ST_NORMAL
                        closed = True
                        Exit While
                    End If
                Elseif sc = "\" Andalso i < n Then
                    Dim esc As String = Mid(src, i + 1, 1)
                    
                    Select Case esc
                    Case "n"  : sBuf &= Chr(10): i += 2 ' Salto de línea (LF)
                    Case "r"  : sBuf &= Chr(13): i += 2 ' Retorno de carro (CR)
                    Case "t"  : sBuf &= Chr(9) : i += 2 ' Tabulador horizontal (TAB)
                    Case """" : sBuf &= """"   : i += 2 ' Comilla doble \"
                    Case "\"  : sBuf &= "\"    : i += 2 ' Barra invertida literal \\
                    Case "0"  : sBuf &= Chr(0) : i += 2 ' Carácter nulo (NUL)
                    Case "x"
                        If i + 3 <= n Then
                            sBuf &= Chr(Val("&H" & Mid(src, i + 2, 2)))
                            i += 4
                        Else
                            sBuf &= "\x"
                            i += 2
                        End If
                    Case Else
                        sBuf &= "\" & esc
                        i += 2
                    End Select
                Else            ' Conservar "\" si no es secuencia conocida
                    sBuf &= sc
                    i += 1
                End If
            Wend
            
            If Not closed Then evalError_("Unterminated string literal")
            
            addToken_(tl, TK_STRING, sBuf)
            atLineStart = False
            atStmtStart = False
            
            ' --- Estado: Normal ---
        Case ST_NORMAL
            If ch = Chr(13) Then
                i += 1
            Elseif ch = Chr(10) Then
                addToken_(tl, TK_LINE, "\n")
                atLineStart = True
                atStmtStart = True
                i += 1
            Elseif ch = " " Or ch = Chr(9) Then
                i += 1
            Elseif ch = "/" And nxt = "'" Then
                state = ST_IN_BLOCK_COMMENT
                i += 2
            Elseif ch = "'" Then
                state = ST_IN_COMMENT
                i += 1
            Elseif ch = """" Then
                state = ST_IN_STRING
                i += 1
                
                ' Números: enteros, decimales, científicos, racionales (1/3r) y complejos (3i)
            Elseif isDigit_(ch) Orelse (Cbool(ch = ".") Andalso isDigit_(nxt)) Then
                Dim numStr As String = ""
                Dim hasDot As Boolean = False
                Dim hasExp As Boolean = False
                Dim hasSlash As Boolean = False
                Dim expDigits As Integer = 0
                
                While i <= n
                    Dim nc As String = Mid(src, i, 1)
                    Dim nNext As String = Iif(i < n, Mid(src, i + 1, 1), "")
                    
                    If isDigit_(nc) Then
                        numStr &= nc : i += 1
                        If hasExp Then expDigits += 1
                        
                    Elseif Cbool(nc = ".") And (Not hasDot) And (Not hasExp) And (Not hasSlash) Then
                        hasDot = True : numStr &= nc : i += 1
                        
                    Elseif Cbool((Lcase(nc) = "e")) And (Not hasExp) And (Not hasSlash) Then
                        hasExp = True : expDigits = 0 : numStr &= nc : i += 1
                        If i <= n Andalso (Mid(src, i, 1) = "+" Or Mid(src, i, 1) = "-") Then
                            numStr &= Mid(src, i, 1) : i += 1
                        End If
                        
                    Elseif Cbool(nc = "/") And (Not hasDot) And (Not hasExp) And (Not hasSlash) And isDigit_(nNext) Then
                        ' Mirar adelante para comprobar si termina en sufijo racional 'r'/'R'
                        Dim look As Integer = i + 1
                        While look <= n Andalso isDigit_(Mid(src, look, 1))
                            look += 1
                        Wend
                        If look <= n Andalso Lcase(Mid(src, look, 1)) = "r" Then
                            hasSlash = True : numStr &= nc : i += 1
                        Else
                            Exit While
                        End If
                        
                    Elseif Lcase(nc) = "r" Or Lcase(nc) = "i" Or Lcase(nc) = "j" Then
                        numStr &= nc : i += 1
                        Exit While
                        
                    Else
                        Exit While
                    End If
                Wend
                
                If hasExp Andalso expDigits = 0 Then evalError_("Malformed number: " & numStr)
                
                addToken_(tl, TK_NUMBER, numStr)
                atLineStart = False
                atStmtStart = False
                
                ' Identificadores, palabras clave, REM y etiquetas al inicio de línea
            Elseif isAlpha_(ch) Then
                Dim wordStr As String = ""
                
                While i <= n
                    Dim wc As String = Mid(src, i, 1)
                    If isAlpha_(wc) Or isDigit_(wc) Or wc = "$" Then
                        wordStr &= wc : i += 1
                        If wc = "$" Then Exit While
                    Else
                        Exit While
                    End If
                Wend
                
                If Lcase(wordStr) = "rem" Andalso atStmtStart Then
                    state = ST_IN_COMMENT
                    ' Etiqueta al inicio de línea: nombre_etiqueta:
                Elseif atLineStart Andalso i <= n Andalso Mid(src, i, 1) = ":" Then
                    addToken_(tl, TK_LABEL, wordStr & ":")
                    i += 1
                    atLineStart = False
                    atStmtStart = True
                Else
                    addToken_(tl, TK_WORD, wordStr)
                    atLineStart = False
                    atStmtStart = True
                End If
                
            Else
                ' Delimitadores y operadores simples / compuestos
                Dim opensStmt As Boolean = False
                
                Select Case ch
                Case "(" : addToken_(tl, TK_LPAREN, "(")    : i += 1
                Case ")" : addToken_(tl, TK_RPAREN, ")")    : i += 1
                Case "{" : addToken_(tl, TK_LBRACE, "{")    : i += 1
                Case "}" : addToken_(tl, TK_RBRACE, "}")    : i += 1
                Case "," : addToken_(tl, TK_COMMA, ",")     : i += 1
                Case ";" : addToken_(tl, TK_SEMICOLON, ";") : i += 1
                Case ":" : addToken_(tl, TK_COLON, ":")     : i += 1
                Case "#" : addToken_(tl, TK_HASH, "#")      : i += 1
                Case "=" : addToken_(tl, TK_EQUALS, "=")    : i += 1
                Case "+"
                    If nxt = "+" Then 
                        addToken_(tl, TK_INCDEC, "++") : i += 2 
                    Elseif nxt = "=" Then 
                        addToken_(tl, TK_COMPOUND_ASSIGN, "+=") : i += 2 
                    Else 
                        addToken_(tl, TK_OPERATOR, "+") : i += 1
                    End If
                Case "-"
                    If nxt = "-" Then 
                        addToken_(tl, TK_INCDEC, "--") : i += 2 
                    Elseif nxt = "=" Then 
                        addToken_(tl, TK_COMPOUND_ASSIGN, "-=") : i += 2 
                    Elseif nxt = ">" Then
                        addToken_(tl, TK_OPERATOR, "->") : i += 2
                    Else
                        addToken_(tl, TK_OPERATOR, "-") : i += 1
                    End If
                Case "*"
                    If nxt = "*" Then 
                        addToken_(tl, TK_OPERATOR, "**") : i += 2 
                    Elseif nxt = "=" Then 
                        addToken_(tl, TK_COMPOUND_ASSIGN, "*=") : i += 2 
                    Else
                        addToken_(tl, TK_OPERATOR, "*") : i += 1
                    End If
                Case "/"
                    If nxt = "=" Then 
                        addToken_(tl, TK_COMPOUND_ASSIGN, "/=") : i += 2 
                    Else 
                        addToken_(tl, TK_OPERATOR, "/") : i += 1
                    End If
                Case "\"
                    If nxt = "=" Then 
                        addToken_(tl, TK_COMPOUND_ASSIGN, "\=") : i += 2 
                    Else 
                        addToken_(tl, TK_OPERATOR, "\") : i += 1
                    End If
                Case "^"
                    If nxt = "=" Then 
                        addToken_(tl, TK_COMPOUND_ASSIGN, "^=") : i += 2 
                    Else 
                        addToken_(tl, TK_OPERATOR, "^") : i += 1
                    End If
                Case "&"
                    If nxt = "=" Then 
                        addToken_(tl, TK_COMPOUND_ASSIGN, "&=") : i += 2 
                    Else 
                        addToken_(tl, TK_OPERATOR, "&") : i += 1
                    End If
                Case "%"
                    addToken_(tl, TK_OPERATOR, "%") : i += 1
                Case "<"
                    If nxt = ">" Then
                        addToken_(tl, TK_OPERATOR, "<>") : i += 2
                    Elseif nxt = "=" Then
                        addToken_(tl, TK_OPERATOR, "<=") : i += 2
                    Elseif nxt = "<" Then
                        addToken_(tl, TK_OPERATOR, "<<") : i += 2
                    Else
                        addToken_(tl, TK_OPERATOR, "<") : i += 1
                    End If
                Case ">"
                    If nxt = "=" Then
                        addToken_(tl, TK_OPERATOR, ">=") : i += 2
                    Elseif nxt = ">" Then
                        addToken_(tl, TK_OPERATOR, ">>") : i += 2
                    Else
                        addToken_(tl, TK_OPERATOR, ">") : i += 1
                    End If
                Case "!"
                    If nxt = "=" Then
                        addToken_(tl, TK_OPERATOR, "<>") : i += 2
                    Elseif nxt = """" Then
                        i += 1
                    Else
                        addToken_(tl, TK_OPERATOR, "!") : i += 1
                    End If
                Case "."
                    addToken_(tl, TK_OPERATOR, ".") : i += 1
                Case Else
                    addToken_(tl, TK_OPERATOR, ch) : i += 1
                End Select
                atLineStart = False
                atStmtStart = opensStmt
            End If
        End Select
    Wend
    
    addToken_(tl, TK_EOF, "")
    Return tl
End Function


' 3. TABLA HASH DE CACHÉ (MapT) CON SONDEO LINEAL Y REDIMENSIONAMIENTO
'' Gestión tablas clave-valor
Private Function hashKey_(k As String, cap As Integer) As Integer
    If cap <= 0 Then Return 0
    
    Dim h As Ulong = 2166136261UL
    For i As Integer = 1 To Len(k)
        h = (h Xor Asc(Mid(k, i, 1))) * 16777619UL
    Next
    
    Return Int(h Mod Culng(cap))
End Function

Function mapNew_() As MapT Ptr
    Dim m As MapT Ptr = Callocate(Sizeof(MapT))
    
    If m = 0 Then
        evalError_("Out of memory creating map")
        Return 0
    End If
    
    m->capacity = 64
    m->cnt = 0
    m->buckets = Callocate(Sizeof(MapEntryT) * m->capacity)
    
    If m->buckets = 0 Then
        Deallocate(m)
        evalError_("Out of memory creating map buckets")
        Return 0
    End If
    
    Return m
End Function

Private Function mapResize_(m As MapT Ptr) As Boolean
    If m = 0 Orelse m->buckets = 0 Then Return False
    
    Dim oldCap As Integer = m->capacity
    Dim oldBuckets As MapEntryT Ptr = m->buckets
    Dim newCap As Integer = oldCap * 2
    
    Dim newBuckets As MapEntryT Ptr = Callocate(Sizeof(MapEntryT) * newCap)
    If newBuckets = 0 Then Return False
    
    m->capacity = newCap
    m->cnt = 0
    m->buckets = newBuckets
    
    For i As Integer = 0 To oldCap - 1
        If oldBuckets[i].inUse Then
            Dim idx As Integer = hashKey_(oldBuckets[i].key, m->capacity)
            
            While m->buckets[idx].inUse
                idx = (idx + 1) Mod m->capacity
            Wend
            
            m->buckets[idx].key = oldBuckets[i].key
            m->buckets[idx].value = oldBuckets[i].value
            m->buckets[idx].inUse = True
            m->cnt += 1
            
            oldBuckets[i].key = ""
            oldBuckets[i].value = ""
        End If
    Next
    
    Deallocate(oldBuckets)
    Return True
End Function

Sub mapPut_(m As MapT Ptr, key As String, value As String)
    If m = 0 Orelse m->buckets = 0 Then Exit Sub
    If m->capacity <= 0 Then Exit Sub
    
    If m->cnt * 10 >= m->capacity * 7 Then
        If Not mapResize_(m) Then
            If m->cnt >= m->capacity Then
                evalError_("Map is full and resize failed")
                Exit Sub
            End If
        End If
    End If
    
    Dim idx As Integer = hashKey_(key, m->capacity)
    Dim probes As Integer = 0
    
    While m->buckets[idx].inUse
        If m->buckets[idx].key = key Then
            m->buckets[idx].value = value
            Exit Sub
        End If
        
        idx = (idx + 1) Mod m->capacity
        probes += 1
        
        If probes >= m->capacity Then
            evalError_("Map is full")
            Exit Sub
        End If
    Wend
    
    m->buckets[idx].key = key
    m->buckets[idx].value = value
    m->buckets[idx].inUse = True
    m->cnt += 1
End Sub

Function mapGet_(m As MapT Ptr, key As String) As String
    If m = 0 Or m->capacity <= 0 Then Return ""
    Dim idx As Integer = hashKey_(key, m->capacity)
    Dim startIdx As Integer = idx
    While m->buckets[idx].inUse
        If m->buckets[idx].key = key Then Return m->buckets[idx].value
        idx = (idx + 1) Mod m->capacity
        If idx = startIdx Then Exit While
    Wend
    Return ""
End Function

Function mapHasKey_(m As MapT Ptr, key As String) As Boolean
    If m = 0 Or m->capacity <= 0 Then Return False
    Dim idx As Integer = hashKey_(key, m->capacity)
    Dim startIdx As Integer = idx
    While m->buckets[idx].inUse
        If m->buckets[idx].key = key Then Return True
        idx = (idx + 1) Mod m->capacity
        If idx = startIdx Then Exit While
    Wend
    Return False
End Function

Sub mapDelete_(m As MapT Ptr)
    If m = 0 Then Exit Sub
    If m->buckets <> 0 Then
        For i As Integer = 0 To m->capacity - 1
            m->buckets[i].key = ""
            m->buckets[i].value = ""
        Next
        Deallocate(m->buckets)
    End If
    Deallocate(m)
End Sub
