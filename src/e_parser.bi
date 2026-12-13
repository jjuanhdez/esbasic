' e_parser.bi (Analizador Sintáctico Descendente Recursivo)

/'
Módulo encargado de transformar el flujo de tokens (TokenListT) en un Árbol
de Sintaxis Abstracta (AST) ejecutable:
- Gestión de tablas en tiempo de compilación: Data (g_dataExprs), Type (g_typeDefs)
y procedimientos Sub/Function (g_procs) con bloqueo de ámbito (Goto/Gosub/etiquetas).
- Evaluador de expresiones con jerarquía completa de precedencia de operadores.
- Parser de sentencias estructuradas, clásicas, audio MML (PLAY) y sistema (Shell/Environ).
- Emparejamiento de bloques de control en una pasada (resolveBlocks_).
- Liberación recursiva de memoria de nodos Expr y Stmt (freeExpr_ / freeStmt_).
'/

#include once "e_types.bi"
#include once "e_lexer.bi"
'#include once "e_ration.bi"

' --- Declaraciones anticipadas ---
Declare Function expression(p As ParserT Ptr) As Any Ptr
Declare Function parseSingleStmt(p As ParserT Ptr) As Any Ptr
Declare Function unaryExpr(p As ParserT Ptr) As Any Ptr
Declare Sub resolveBlocks_(sl As StmtListT Ptr, lbls As MapT Ptr)
Declare Sub freeStmt_(stmt As Any Ptr)
Declare Sub freeStmtList_(sl As StmtListT Ptr)
Declare Sub funcExprAddArg_(f As FuncExpr Ptr, argExpr As Any Ptr)

'Función auxiliar para añadir argumentos
' Duplica la capacidad del bloque solo cuando se llena (crecimiento exponencial 4 -> 8 -> 16 -> 32...)
Sub funcExprAddArg_(f As FuncExpr Ptr, argExpr As Any Ptr)
    If f = 0 Then Exit Sub
    
    If f->argCnt >= f->argCap Then
        Dim nuevaCap As Integer = Iif(f->argCap = 0, 4, f->argCap * 2)
        Dim nuevoPtr As Any Ptr Ptr
        
        If f->args = 0 Then
            nuevoPtr = Callocate(Sizeof(Any Ptr) * nuevaCap)
        Else
            nuevoPtr = Reallocate(f->args, Sizeof(Any Ptr) * nuevaCap)
        End If
        
        If nuevoPtr = 0 Then
            evalError_("Out of memory expanding function arguments")
            Exit Sub
        End If
        
        f->args = nuevoPtr
        f->argCap = nuevaCap
    End If
    
    f->args[f->argCnt] = argExpr
    f->argCnt += 1
End Sub

' 1. REINICIO Y BÚSQUEDA EN TABLAS DE COMPILACIÓN (DATA, TYPE, SUB/FUNCTION)
' --- FUNCIONES AUXILIARES DATA ---
Private Sub dataReset_()
    If g_dataExprCap > 0 Then
        For i As Integer = 0 To g_dataExprCnt - 1
            If g_dataExprs(i) <> 0 Then g_dataExprs(i) = 0
        Next
    End If
    g_dataExprCnt = 0
    g_dataCnt = 0
    g_dataPtr = 0
    If g_dataLabels <> 0 Then mapDelete_(g_dataLabels)
    g_dataLabels = mapNew_()
End Sub

Private Sub dataAddExpr_(ePtr As Any Ptr)
    If g_dataExprCnt >= g_dataExprCap Then
        g_dataExprCap = Iif(g_dataExprCap = 0, 64, g_dataExprCap * 2)
        Redim Preserve g_dataExprs(0 To g_dataExprCap - 1)
    End If
    g_dataExprs(g_dataExprCnt) = ePtr
    g_dataExprCnt += 1
End Sub

Sub dataAddValue_(v As ValueT Ptr)
    If g_dataCnt >= g_dataCap Then
        g_dataCap = Iif(g_dataCap = 0, 64, g_dataCap * 2)
        Redim Preserve g_dataItems(0 To g_dataCap - 1)
    End If
    If v = 0 Then
        g_dataItems(g_dataCnt).isNum = True
        g_dataItems(g_dataCnt).numVal = 0
    Else
        g_dataItems(g_dataCnt).isNum = v->isNum
        g_dataItems(g_dataCnt).isBool = v->isBool
        g_dataItems(g_dataCnt).isComplex = v->isComplex
        g_dataItems(g_dataCnt).isRational = v->isRational
        g_dataItems(g_dataCnt).numVal = v->numVal
        g_dataItems(g_dataCnt).imagVal = v->imagVal
        g_dataItems(g_dataCnt).ratNum = v->ratNum
        g_dataItems(g_dataCnt).ratDen = v->ratDen
        g_dataItems(g_dataCnt).strVal = v->strVal
    End If
    g_dataCnt += 1
End Sub

' --- FUNCIONES AUXILIARES TYPE ---
Private Sub typeReset_()
    For i As Integer = 0 To g_typeDefCnt - 1
        g_typeDefs(i).typeName = ""
        For f As Integer = 0 To 31
            g_typeDefs(i).fields(f).fieldName = ""
            g_typeDefs(i).fields(f).defaultVal = ""
        Next
    Next
    g_typeDefCnt = 0
    If g_typeDefCap = 0 Then
        Erase g_typeDefs
        g_typeDefCap = 16
        Redim g_typeDefs(0 To g_typeDefCap - 1)
    End If
End Sub

Function typeFindDef_(tName As String) As Integer
    Dim lowT As String = Lcase(Trim(tName))
    For i As Integer = 0 To g_typeDefCnt - 1
        If g_typeDefs(i).typeName = lowT Then Return i
    Next
    Return -1
End Function

' --- FUNCIONES AUXILIARES SUB / FUNCTION ---
Private Sub procReset_()
    For i As Integer = 0 To g_procCnt - 1
        g_procs(i).procName = ""
        g_procs(i).origName = ""
        For p As Integer = 0 To 15
            g_procs(i).params(p).paramName = ""
        Next
        If g_procs(i).bodyStmts <> 0 Then
            freeStmtList_(Cast(StmtListT Ptr, g_procs(i).bodyStmts))
            g_procs(i).bodyStmts = 0
        End If
        If g_procs(i).localLbls <> 0 Then
            mapDelete_(g_procs(i).localLbls)
            g_procs(i).localLbls = 0
        End If
    Next
    g_procCnt = 0
    g_callDepth = 0
    If g_procCap = 0 Then
        Erase g_procs
        g_procCap = 32
        Redim g_procs(0 To g_procCap - 1)
    End If
End Sub

Function procFind_(pName As String) As Integer
    Dim lowP As String = Lcase(Trim(pName))
    For i As Integer = 0 To g_procCnt - 1
        If g_procs(i).procName = lowP Then Return i
    Next
    Return -1
End Function


' 2. PRIMITIVAS DE NAVEGACIÓN DE TOKENS Y PALABRAS RESERVADAS
Private Function getToken(p As ParserT Ptr, offset As Integer) As TokenT Ptr
    Dim idx As Integer = p->posic + offset
    If idx < 0 Then idx = 0
    If idx >= p->tokens->cnt Then Return @(p->tokens->tokens)[p->tokens->cnt - 1]
    Return @(p->tokens->tokens)[idx]
End Function

Private Function match(p As ParserT Ptr, typ As TokenType) As Boolean
    If getToken(p, 0)->typ = typ Then
        p->posic += 1
        Return True
    End If
    Return False
End Function

Private Function matchWord(p As ParserT Ptr, word As String) As Boolean
    Dim tok As TokenT Ptr = getToken(p, 0)
    If tok->typ = TK_WORD Andalso Lcase(Trim(tok->txt)) = Lcase(word) Then
        p->posic += 1
        Return True
    End If
    Return False
End Function

Private Function consume(p As ParserT Ptr, typ As TokenType) As TokenT Ptr
    Dim tok As TokenT Ptr = getToken(p, 0)
    If tok->typ <> typ Then
        Print "Expected token: "; typ; " (got '"; tok->txt; "')"
        If g_parseError < 65535 Then g_parseError += 1
    End If
    p->posic += 1
    Return tok
End Function

Private Sub addStmt(sl As StmtListT Ptr, stmt As Any Ptr)
    If sl->capacity <= 0 Then
        sl->capacity = 64
        sl->stmts = Callocate(Sizeof(Any Ptr) * sl->capacity)
        If sl->stmts = 0 Then evalError_("Out of memory creating statement list"): Exit Sub
        
    Elseif sl->cnt >= sl->capacity Then
        sl->capacity *= 2
        Dim nuevoPtr As Any Ptr Ptr = Reallocate(sl->stmts, Sizeof(Any Ptr) * sl->capacity)
        If nuevoPtr = 0 Then evalError_("Out of memory expanding statement list"): Exit Sub
        
        sl->stmts = nuevoPtr
    End If
    
    sl->stmts[sl->cnt] = stmt
    sl->cnt += 1
End Sub

Private Function isReservedWord(w As String) As Boolean
    Select Case Lcase(Trim(w))
    Case "pi", "tau", "euler", "epsilon", "null", "inf", "nan", "true", "false", _
        "phi", "sqrt2", "ln2", "ln10", "c_light", "g_earth", _
        "and", "or", "xor", "not", "mod", "div", "to", "step", "then", "else", _
        "elseif", "endif", "end", "if", "for", "next", "while", "wend", "do", _
        "loop", "until", "goto", "gosub", "return", "print", "input", "line", _
        "let", "dim", "redim", "preserve", "erase", "swap", "inc", "dec", _
        "break", "continue", "cycle", "select", "case", "is", "endselect", "endsel", _
        "push", "append", "pop", "insert", "delete", "sort", "reverse", _
        "unshift", "shift", "unique", "split", "mat", "mxprint", _
        "dict", "dset", "ddel", "keyremove", "dclear", "dkeys", "dvals", "dvals$", "dmerge", _
        "open", "close", "put", "get", "seek", "kill", "name", "as", "binary", "output", "append", "random", _
        "cls", "clear", "color", "colour", "locate", "at", "inverse", "normal", _
        "beep", "bell", "alert", "sound", "play", "playsound", _
        "sleep", "wait", "pause", "nop", "stop", "system", "shell", "environ", _
        "data", "read", "restore", "type", "endtype", "exit", "import", _
        "sub", "endsub", "function", "endfunction", "local", "call", "byval", "byref", _
        "shl", "shr", "band", "bor", "bxor", "bnot", "lambda", "map", "filter"
        ' "label", "playwave" 
        Return True
    Case Else
        Return False
    End Select
End Function

' 3. PARSER DE EXPRESIONES (JERARQUÍA DE PRECEDENCIA DE MENOR A MAYOR)
Private Function makeBinOp(opTxt As String, izda As Any Ptr, dcha As Any Ptr) As Any Ptr
    Dim op As OpExpr Ptr = Callocate(Sizeof(OpExpr))
    If op = 0 Then evalError_("Out of memory"): Return 0
    op->bbase.typ = 3
    op->oper = opTxt
    op->izda = izda
    op->dcha = dcha
    Return op
End Function
' --- EXPRESIONES ATÓMICAS ---
' Nivel 10 (máxima precedencia): literales, constantes, variables, arrays, llamadas y (expr)
Private Function atomic(p As ParserT Ptr) As Any Ptr
    Dim tok As TokenT Ptr = getToken(p, 0)
    
    ' Referencia a función: @nombre (ej. f = @doble o f = @sin)
    If tok->typ = TK_OPERATOR Andalso tok->txt = "@" Then
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then
            Print "Expected function name after '@'"
            If g_parseError < 65535 Then g_parseError += 1
            Return 0
        End If
        Dim fnTarget As String = Lcase(Trim(getToken(p, 0)->txt))
        p->posic += 1
        Dim se As StringExpr Ptr = Callocate(Sizeof(StringExpr))
        If se = 0 Then evalError_("Out of memory"): Return 0
        se->bbase.typ = 1
        se->valor = "__FN:" & fnTarget
        Return se
    End If
    
    ' Expresión anónima LAMBDA(p1, p2, ...) -> expr
    If tok->typ = TK_WORD Andalso Lcase(Trim(tok->txt)) = "lambda" Then
        p->posic += 1
        consume(p, TK_LPAREN)
        If g_procCnt >= g_procCap Then
            g_procCap = Iif(g_procCap = 0, 32, g_procCap * 2)
            Redim Preserve g_procs(0 To g_procCap - 1)
        End If
        Dim pIdx As Integer = g_procCnt
        g_procCnt += 1
        Dim lName As String = "__lambda_" & Trim(Str(pIdx))
        g_procs(pIdx).procName = lName
        g_procs(pIdx).origName = lName
        g_procs(pIdx).isFunc = True
        g_procs(pIdx).paramCnt = 0
        g_procs(pIdx).localLbls = mapNew_()
        If Not match(p, TK_RPAREN) Then
            Do
                If getToken(p, 0)->typ = TK_WORD Andalso g_procs(pIdx).paramCnt < 16 Then
                    g_procs(pIdx).params(g_procs(pIdx).paramCnt).paramName = Trim(getToken(p, 0)->txt)
                    g_procs(pIdx).paramCnt += 1
                    p->posic += 1
                End If
                If Not match(p, TK_COMMA) Then Exit Do
            Loop
            consume(p, TK_RPAREN)
        End If
        If getToken(p, 0)->typ = TK_OPERATOR Andalso (getToken(p, 0)->txt = "->" Or getToken(p, 0)->txt = "=") Then
            p->posic += 1
        Else
            Print "Expected '->' after LAMBDA parameters"
            If g_parseError < 65535 Then g_parseError += 1
        End If
        Dim retS As ReturnStmt Ptr = Callocate(Sizeof(ReturnStmt))
        retS->bbase.typ = 7
        retS->retExpr = expression(p)
        Dim bList As StmtListT Ptr = Callocate(Sizeof(StmtListT))
        bList->cnt = 1
        bList->capacity = 2
        bList->stmts = Callocate(Sizeof(Any Ptr) * 2)
        bList->stmts[0] = retS
        g_procs(pIdx).bodyStmts = bList
        Dim se As StringExpr Ptr = Callocate(Sizeof(StringExpr))
        se->bbase.typ = 1
        se->valor = "__FN:" & lName
        Return se
    End If
    
    ' Número literal (entero, decimal, racional 1/3r o complejo 3i)
    If tok->typ = TK_NUMBER Then
        p->posic += 1
        Dim numTxt As String = Lcase(Trim(tok->txt))
        If Right(numTxt, 1) = "r" Then
            Dim body As String = Left(numTxt, Len(numTxt) - 1)
            Dim slashPos As Integer = Instr(body, "/")
            Dim re As RationalExpr Ptr = Callocate(Sizeof(RationalExpr))
            re->bbase.typ = 7
            
            If slashPos > 0 Then
                Dim nD As Double = Val(Left(body, slashPos - 1))
                Dim dD As Double = Val(Mid(body, slashPos + 1))
                
                If mathIsNan_(nD) Orelse mathIsInf_(nD) Orelse mathIsNan_(dD) Orelse mathIsInf_(dD) Then
                    evalError_("Invalid rational literal: " & numTxt)
                    re->num = 0 : re->den = 1
                    Return re
                End If
                
                If dD = 0.0 Then
                    evalError_("Division by zero in rational literal: " & numTxt)
                    re->num = 0 : re->den = 1
                    Return re
                End If
                
                If Abs(nD) > 9.2e18 Orelse Abs(dD) > 9.2e18 Then
                    evalError_("Rational literal out of range: " & numTxt)
                    re->num = 0 : re->den = 1
                    Return re
                End If
                
                re->num = Clngint(nD)
                re->den = Clngint(dD)
                rNormalize_(re->num, re->den)
                
            Elseif Instr(body, ".") > 0 Orelse Instr(body, "e") > 0 Then
                rFromDouble_(Val(body), re->num, re->den)
                
            Else
                Dim iD As Double = Val(body)
                If mathIsNan_(iD) Orelse mathIsInf_(iD) Orelse Abs(iD) > 9.2e18 Then
                    evalError_("Rational literal out of range: " & numTxt)
                    re->num = 0 : re->den = 1
                    Return re
                End If
                
                re->num = Clngint(iD)
                re->den = 1
                rNormalize_(re->num, re->den)
            End If
            
            Return re
        Elseif Right(numTxt, 1) = "i" Or Right(numTxt, 1) = "j" Then
            Dim ce As ComplexExpr Ptr = Callocate(Sizeof(ComplexExpr))
            ce->bbase.typ = 6
            ce->re = 0
            ce->im = Val(Left(numTxt, Len(numTxt) - 1))
            Return ce
        Else
            Dim ne As NumberExpr Ptr = Callocate(Sizeof(NumberExpr))
            ne->bbase.typ = 0
            ne->valor = Val(numTxt)
            Return ne
        End If
    End If
    
    ' Cadena literal "..."
    If tok->typ = TK_STRING Then
        p->posic += 1
        Dim se As StringExpr Ptr = Callocate(Sizeof(StringExpr))
        se->bbase.typ = 1
        se->valor = tok->txt
        Return se
    End If
    
    ' Paréntesis de agrupación (expr)
    If match(p, TK_LPAREN) Then
        Dim subE As Any Ptr = expression(p)
        consume(p, TK_RPAREN)
        Return subE
    End If
    
    ' Identificadores: true/false, funciones, arrays, variables o acceso a campos .campo
    If tok->typ = TK_WORD Then
        Dim wOrig As String = Trim(tok->txt)
        Dim wLow As String = Lcase(wOrig)
        p->posic += 1
        
        If wLow = "true" Or wLow = "false" Then
            Dim be As BoolExpr Ptr = Callocate(Sizeof(BoolExpr))
            be->bbase.typ = 5
            be->valor = (wLow = "true")
            Return be
        End If
        ' Llamada a función o acceso indexado a array: nombre(...)
        If match(p, TK_LPAREN) Then
            Dim fe As FuncExpr Ptr = Callocate(Sizeof(FuncExpr))
            fe->bbase.typ = 4
            fe->nombre = wLow
            fe->argCnt = 0
            If Not match(p, TK_RPAREN) Then
                Do
                    If match(p, TK_HASH) Then
                        ' Ignorar '#' opcional en funciones de archivo como EOF(#1)
                    End If
                    Dim argTok As TokenT Ptr = getToken(p, 0)
                    ' Paso de array completo con paréntesis vacíos: func(arr())
                    If argTok->typ = TK_WORD Andalso getToken(p, 1)->typ = TK_LPAREN Andalso getToken(p, 2)->typ = TK_RPAREN Then
                        Dim arrNameE As StringExpr Ptr = Callocate(Sizeof(StringExpr))
                        arrNameE->bbase.typ = 1
                        arrNameE->valor = Trim(argTok->txt)
                        funcExprAddArg_(fe, arrNameE)
                        p->posic += 3
                    Else
                        funcExprAddArg_(fe, expression(p))
                    End If
                    If Not match(p, TK_COMMA) Then Exit Do
                Loop
                consume(p, TK_RPAREN)
            End If
            ' Acceso a campo de elemento de array de estructuras: arr(i).campo
            If getToken(p, 0)->typ = TK_OPERATOR Andalso getToken(p, 0)->txt = "." Then
                p->posic += 1
                If getToken(p, 0)->typ <> TK_WORD Then
                    Print "Expected field name after array element": Return fe
                End If
                Dim fldName As String = Trim(getToken(p, 0)->txt)
                p->posic += 1
                fe->nombre = wLow & "." & Lcase(fldName)
            End If
            Return fe
        End If
        ' Acceso a campo de instancia de estructura TYPE: p.campo
        If getToken(p, 0)->typ = TK_OPERATOR Andalso getToken(p, 0)->txt = "." Then
            p->posic += 1
            If getToken(p, 0)->typ <> TK_WORD Then
                Print "Expected field name after '.'": Return 0
            End If
            Dim fldName As String = Trim(getToken(p, 0)->txt)
            p->posic += 1
            Dim ve As VarExpr Ptr = Callocate(Sizeof(VarExpr))
            ve->bbase.typ = 2
            ve->nombre = wOrig & "." & fldName
            Return ve
        End If
        ' Variable escalar o constante predefinida
        Dim ve As VarExpr Ptr = Callocate(Sizeof(VarExpr))
        ve->bbase.typ = 2
        ve->nombre = wOrig
        Return ve
    End If
    Print "Unexpected token in expression: '"; tok->txt; "'"
    If g_parseError < 65535 Then g_parseError += 1
    p->posic += 1
    Return 0
End Function

' Nivel 9: Potencia (^ o **) - asociativa por la derecha
Private Function powerExpr(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = atomic(p)
    Dim tok As TokenT Ptr = getToken(p, 0)
    If tok->typ = TK_OPERATOR Andalso (tok->txt = "^" Or tok->txt = "**") Then
        p->posic += 1
        Dim dcha As Any Ptr = unaryExpr(p)
        Return makeBinOp("^", izda, dcha)
    End If
    Return izda
End Function

' Nivel 8: Operadores unarios (+x, -x, bnot x)
Private Function unaryExpr(p As ParserT Ptr) As Any Ptr
    Dim tok As TokenT Ptr = getToken(p, 0)
    If tok->typ = TK_OPERATOR Andalso (tok->txt = "+" Or tok->txt = "-") Then
        Dim opStr As String = tok->txt
        p->posic += 1
        Dim operand As Any Ptr = unaryExpr(p)
        If opStr = "+" Then Return operand
        Dim zeroE As NumberExpr Ptr = Callocate(Sizeof(NumberExpr))
        zeroE->bbase.typ = 0
        zeroE->valor = 0
        Return makeBinOp("-", zeroE, operand)
    Elseif tok->typ = TK_WORD Andalso Lcase(Trim(tok->txt)) = "bnot" Then
        p->posic += 1
        Return makeBinOp("bnot", 0, unaryExpr(p))
    End If
    Return powerExpr(p)
End Function

' Nivel 7: Multiplicación, división real, entera () y módulo (%, MOD)
Private Function factor(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = unaryExpr(p)
    While True
        Dim tok As TokenT Ptr = getToken(p, 0)
        Dim lowT As String = Lcase(Trim(tok->txt))
        If (tok->typ = TK_OPERATOR Andalso (tok->txt = "*" Or tok->txt = "/" Or tok->txt = "\" Or tok->txt = "%")) Orelse _
        (tok->typ = TK_WORD Andalso (lowT = "mod" Or lowT = "div")) Then
        Dim opName As String = Iif(lowT = "div", "\", Iif(tok->txt = "%", "mod", lowT))
        p->posic += 1
        izda = makeBinOp(opName, izda, unaryExpr(p))
    Else
        Exit While
    End If
Wend
Return izda
End Function

' Nivel 6: Suma y resta (+, -)
Private Function term(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = factor(p)
    While True
        Dim tok As TokenT Ptr = getToken(p, 0)
        If tok->typ = TK_OPERATOR Andalso (tok->txt = "+" Or tok->txt = "-") Then
            Dim opName As String = tok->txt
            p->posic += 1
            izda = makeBinOp(opName, izda, factor(p))
        Else
            Exit While
        End If
    Wend
    Return izda
End Function

' Nivel 5.5: Desplazamiento de bits (SHL / <<, SHR / >>)
Private Function shiftExpr(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = term(p)
    While True
        Dim tok As TokenT Ptr = getToken(p, 0)
        Dim lowT As String = Lcase(Trim(tok->txt))
        If (tok->typ = TK_OPERATOR Andalso (tok->txt = "<<" Or tok->txt = ">>")) Orelse _
        (tok->typ = TK_WORD Andalso (lowT = "shl" Or lowT = "shr")) Then
        Dim opName As String = Iif(tok->txt = "<<" Or lowT = "shl", "shl", "shr")
        p->posic += 1
        izda = makeBinOp(opName, izda, term(p))
    Else
        Exit While
    End If
Wend
Return izda
End Function

' Nivel 5: Concatenación explícita de cadenas (&)
Private Function concatExpr(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = shiftExpr(p)
    While getToken(p, 0)->typ = TK_OPERATOR Andalso getToken(p, 0)->txt = "&"
        p->posic += 1
        izda = makeBinOp("&", izda, shiftExpr(p))
    Wend
    Return izda
End Function

' Nivel 4: Operadores relacionales (=, <>, !=, <, >, <=, >=)
Private Function comparison(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = concatExpr(p)
    Dim tok As TokenT Ptr = getToken(p, 0)
    If (tok->typ = TK_OPERATOR Andalso (tok->txt = "=" Or tok->txt = "==" Or tok->txt = "<>" Or tok->txt = "<" Or tok->txt = ">" Or tok->txt = "<=" Or tok->txt = ">=")) Orelse tok->typ = TK_EQUALS Then
        Dim opName As String = Iif(tok->txt = "==", "=", tok->txt)
        p->posic += 1
        If opName = "=" Andalso (getToken(p, 0)->typ = TK_EQUALS Orelse (getToken(p, 0)->typ = TK_OPERATOR Andalso getToken(p, 0)->txt = "=")) Then
            p->posic += 1
        End If
        Return makeBinOp(opName, izda, concatExpr(p))
    End If
    Return izda
End Function

' Nivel 3.8: AND a nivel de bits (BAND)
Private Function bandExpr(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = comparison(p)
    While matchWord(p, "band")
        izda = makeBinOp("band", izda, comparison(p))
    Wend
    Return izda
End Function

' Nivel 3.6: XOR a nivel de bits (BXOR)
Private Function bxorExpr(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = bandExpr(p)
    While matchWord(p, "bxor")
        izda = makeBinOp("bxor", izda, bandExpr(p))
    Wend
    Return izda
End Function

' Nivel 3.4: OR a nivel de bits (BOR)
Private Function borExpr(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = bxorExpr(p)
    While matchWord(p, "bor")
        izda = makeBinOp("bor", izda, bxorExpr(p))
    Wend
    Return izda
End Function

' Nivel 3: Negación lógica (NOT)
Private Function notExpr(p As ParserT Ptr) As Any Ptr
    If matchWord(p, "not") Then
        Return makeBinOp("not", 0, notExpr(p))
    End If
    Return borExpr(p)
End Function

' Nivel 2: Conjunción lógica (AND)
Private Function andExpr(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = notExpr(p)
    While matchWord(p, "and")
        izda = makeBinOp("and", izda, notExpr(p))
    Wend
    Return izda
End Function

' Nivel 1: Disyunción exclusiva (XOR)
Private Function xorExpr(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = andExpr(p)
    While matchWord(p, "xor")
        izda = makeBinOp("xor", izda, andExpr(p))
    Wend
    Return izda
End Function

' Nivel 0 (raíz): Disyunción inclusiva (OR)
Private Function expression(p As ParserT Ptr) As Any Ptr
    Dim izda As Any Ptr = xorExpr(p)
    While matchWord(p, "or")
        izda = makeBinOp("or", izda, xorExpr(p))
    Wend
    Return izda
End Function

' 4. ANALIZADOR DE SENTENCIAS INDIVIDUALES (parseSingleStmt)
Private Function parseSingleStmt(p As ParserT Ptr) As Any Ptr
    Dim tok As TokenT Ptr = getToken(p, 0)
    If tok->typ <> TK_WORD Then Return 0
    Dim word As String = Lcase(Trim(tok->txt))
    
    ' A) Declaraciones de tipos (TYPE), subprogramas (SUB/FUNCTION) y datos
    If word = "type" Then
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then
            Print "Expected type name after TYPE": Return 0
        End If
        Dim tName As String = Lcase(Trim(getToken(p, 0)->txt))
        p->posic += 1
        
        If g_typeDefCnt >= g_typeDefCap Then
            g_typeDefCap *= 2
            Redim Preserve g_typeDefs(0 To g_typeDefCap - 1)
        End If
        Dim tdIdx As Integer = g_typeDefCnt
        g_typeDefs(tdIdx).typeName = tName
        g_typeDefs(tdIdx).fieldCnt = 0
        
        Do
            While match(p, TK_LINE) Or match(p, TK_COLON): Wend
            Dim ft As TokenT Ptr = getToken(p, 0)
            If ft->typ = TK_EOF Then
                Print "Unterminated TYPE block: "; tName: Return 0
            End If
            Dim fw As String = Lcase(Trim(ft->txt))
            If fw = "endtype" Then
                p->posic += 1: Exit Do
            Elseif fw = "end" Andalso Lcase(Trim(getToken(p, 1)->txt)) = "type" Then
                p->posic += 2: Exit Do
            End If
            
            If ft->typ <> TK_WORD Then
                Print "Expected field name in TYPE "; tName: Return 0
            End If
            Dim fldName As String = Trim(ft->txt)
            p->posic += 1
            
            Dim isStrFld As Boolean = (Right(fldName, 1) = "$")
            If matchWord(p, "as") Then
                Dim asT As String = Lcase(Trim(getToken(p, 0)->txt))
                p->posic += 1
                If asT = "string" Then
                    isStrFld = True
                    If Right(fldName, 1) <> "$" Then fldName &= "$"
                End If
            End If
            
            If g_typeDefs(tdIdx).fieldCnt < 32 Then
                Dim fc As Integer = g_typeDefs(tdIdx).fieldCnt
                g_typeDefs(tdIdx).fields(fc).fieldName = fldName
                g_typeDefs(tdIdx).fields(fc).isStr = isStrFld
                g_typeDefs(tdIdx).fields(fc).defaultVal = Iif(isStrFld, "", "0")
                g_typeDefs(tdIdx).fieldCnt += 1
            End If
        Loop
        
        g_typeDefCnt += 1
        Dim nopS As StmtTyp Ptr = Callocate(Sizeof(StmtTyp))
        If nopS = 0 Then evalError_("Out of memory"): Return 0
        nopS->typ = 56
        Return nopS
        
    Elseif word = "sub" Or word = "function" Then
        Dim isFn As Boolean = (word = "function")
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then
            Print "Expected procedure name after "; Ucase(word): Return 0
        End If
        Dim origPName As String = Trim(getToken(p, 0)->txt)
        Dim lowPName As String = Lcase(origPName)
        p->posic += 1
        
        If g_procCnt >= g_procCap Then
            g_procCap *= 2
            Redim Preserve g_procs(0 To g_procCap - 1)
        End If
        Dim pIdx As Integer = g_procCnt
        g_procs(pIdx).procName = lowPName
        g_procs(pIdx).origName = origPName
        g_procs(pIdx).isFunc = isFn
        g_procs(pIdx).paramCnt = 0
        g_procs(pIdx).localLbls = mapNew_()
        
        If match(p, TK_LPAREN) Then
            If getToken(p, 0)->typ <> TK_RPAREN Then
                Do
                    Dim isRef As Boolean = False
                    If matchWord(p, "byref") Then isRef = True Else matchWord(p, "byval")
                    If getToken(p, 0)->typ <> TK_WORD Then
                        Print "Expected parameter name in "; origPName: Return 0
                    End If
                    Dim parName As String = Trim(getToken(p, 0)->txt)
                    p->posic += 1
                    ' Aceptar param() en la declaración de SUB y FUNCTION
                    Dim isArrParam As Boolean = False
                    If match(p, TK_LPAREN) Then
                        consume(p, TK_RPAREN)
                        isArrParam = True
                    End If
                    If matchWord(p, "as") Then p->posic += 1
                    
                    If g_procs(pIdx).paramCnt < 16 Then
                        Dim k As Integer = g_procs(pIdx).paramCnt
                        g_procs(pIdx).params(k).paramName = parName
                        g_procs(pIdx).params(k).isByRef = isRef
                        g_procs(pIdx).params(k).isArray = isArrParam
                        g_procs(pIdx).paramCnt += 1
                    End If
                    If Not match(p, TK_COMMA) Then Exit Do
                Loop
            End If
            consume(p, TK_RPAREN)
        End If
        If isFn Andalso matchWord(p, "as") Then p->posic += 1
        
        Dim bodySl As StmtListT Ptr = Callocate(Sizeof(StmtListT))
        If bodySl = 0 Then evalError_("Out of memory"): Return 0
        bodySl->cnt = 0
        Dim savedGlobalLbls As MapT Ptr = g_lbls
        g_lbls = g_procs(pIdx).localLbls
        Dim prevScope As Integer = p->inProcScope
        p->inProcScope = 1
        
        Do
            While match(p, TK_LINE) Or match(p, TK_COLON): Wend
            Dim bt As TokenT Ptr = getToken(p, 0)
            If bt->typ = TK_EOF Then
                Print "Unterminated "; Ucase(word); ": "; origPName
                p->inProcScope = prevScope
                g_lbls = savedGlobalLbls
                freeStmtList_(bodySl)
                Return 0
            End If
            
            Dim lw As String = Lcase(Trim(bt->txt))
            If (Not isFn Andalso lw = "endsub") Orelse (isFn Andalso lw = "endfunction") Then
                p->posic += 1: Exit Do
            Elseif lw = "end" Then
                Dim lwNext As String = Lcase(Trim(getToken(p, 1)->txt))
                If (Not isFn Andalso lwNext = "sub") Orelse (isFn Andalso lwNext = "function") Then
                    p->posic += 2: Exit Do
                End If
            End If
            
            If bt->typ = TK_LABEL Then
                Print "Syntax error: Labels are not allowed inside "; Ucase(word); " ("; origPName; ")"
                g_parseError += 1
                p->posic += 1
            Elseif bt->typ = TK_NUMBER Then
                Print "Syntax error: Line numbers are not allowed inside "; Ucase(word); " ("; origPName; ")"
                g_parseError += 1
                p->posic += 1
            Else
                Dim subStmt As Any Ptr = parseSingleStmt(p)
                If subStmt <> 0 Then
                    addStmt(bodySl, subStmt)
                Else
                    If g_parseError < 65535 Then g_parseError += 1
                    While getToken(p, 0)->typ <> TK_LINE Orelse getToken(p, 0)->typ <> TK_EOF
                        p->posic += 1
                    Wend
                End If
            End If
        Loop
        
        p->inProcScope = prevScope
        g_lbls = savedGlobalLbls
        resolveBlocks_(bodySl, g_procs(pIdx).localLbls)
        g_procs(pIdx).bodyStmts = bodySl
        g_procCnt += 1
        
        Dim nopS As StmtTyp Ptr = Callocate(Sizeof(StmtTyp))
        If nopS = 0 Then evalError_("Out of memory"): Return 0
        nopS->typ = 56
        Return nopS
        
    Elseif word = "local" Then
        p->posic += 1
        Dim stmt As LocalStmt Ptr = Callocate(Sizeof(LocalStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 59
        stmt->varCnt = 0
        Do
            If getToken(p, 0)->typ <> TK_WORD Then
                Print "Expected variable name after LOCAL": freeStmt_(stmt): Return 0
            End If
            If stmt->varCnt < 32 Then
                stmt->vars(stmt->varCnt) = Trim(getToken(p, 0)->txt)
                stmt->varCnt += 1
            End If
            p->posic += 1
            If matchWord(p, "as") Then p->posic += 1
            If Not match(p, TK_COMMA) Then Exit Do
        Loop
        Return stmt
        
    Elseif word = "data" Then
        p->posic += 1
        Do
            dataAddExpr_(expression(p))
            If Not match(p, TK_COMMA) Then Exit Do
        Loop
        Dim nopS As StmtTyp Ptr = Callocate(Sizeof(StmtTyp))
        If nopS = 0 Then evalError_("Out of memory"): Return 0
        nopS->typ = 56
        Return nopS
        
    Elseif word = "read" Then
        p->posic += 1
        Dim stmt As ReadStmt Ptr = Callocate(Sizeof(ReadStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 54
        stmt->varCnt = 0
        Do
            If getToken(p, 0)->typ <> TK_WORD Then
                Print "Expected variable in READ": freeStmt_(stmt): Return 0
            End If
            Dim vName As String = Trim(getToken(p, 0)->txt)
            p->posic += 1
            Dim i1 As Any Ptr = 0, i2 As Any Ptr = 0
            If match(p, TK_LPAREN) Then
                i1 = expression(p)
                If match(p, TK_COMMA) Then i2 = expression(p)
                consume(p, TK_RPAREN)
            End If
            If getToken(p, 0)->typ = TK_OPERATOR Andalso getToken(p, 0)->txt = "." Then
                p->posic += 1
                Dim fTok As TokenT Ptr = getToken(p, 0)
                If fTok->typ <> TK_WORD Then
                    Print "Expected field name after '.' in READ": freeStmt_(stmt): Return 0
                End If
                vName &= "." & Trim(fTok->txt)
                p->posic += 1
            End If
            If stmt->varCnt < 32 Then
                stmt->vars(stmt->varCnt) = vName
                stmt->idx1Exprs(stmt->varCnt) = i1
                stmt->idx2Exprs(stmt->varCnt) = i2
                stmt->varCnt += 1
            End If
            If Not match(p, TK_COMMA) Then Exit Do
        Loop
        Return stmt
        
    Elseif word = "restore" Then
        p->posic += 1
        Dim stmt As RestoreStmt Ptr = Callocate(Sizeof(RestoreStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 55
        Dim nt As TokenT Ptr = getToken(p, 0)
        If nt->typ = TK_WORD Or nt->typ = TK_NUMBER Then
            stmt->targetLabel = Lcase(Trim(nt->txt))
            p->posic += 1
        End If
        Return stmt
        
        ' ------------------------------------------------------------------------
        ' B) Entrada / Salida por consola y ficheros (PRINT, INPUT, OPEN, CLOSE)
        ' ------------------------------------------------------------------------
    Elseif word = "print" Then
        p->posic += 1
        Dim stmt As PrintStmt Ptr = Callocate(Sizeof(PrintStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 0
        stmt->itemCnt = 0
        stmt->noNewline = False
        If match(p, TK_HASH) Then
            stmt->fileChanExpr = expression(p)
            consume(p, TK_COMMA)
        End If
        If matchWord(p, "using") Then
            ' NOTA : USING solo formatea un campo numérico por llamada
            stmt->usingExpr = expression(p)
            consume(p, TK_SEMICOLON)
        End If
        Do
            Dim nt As TokenT Ptr = getToken(p, 0)
            If nt->typ = TK_LINE Or nt->typ = TK_COLON Or nt->typ = TK_EOF Or (nt->typ = TK_WORD Andalso Lcase(Trim(nt->txt)) = "else") Then
                Exit Do
            End If
            Dim idx As Integer = stmt->itemCnt
            If idx >= 64 Then Exit Do
            ' Detectar TAB(n), SPC(n) o SPACE(n)
			Dim lowW As String = Lcase(Trim(nt->txt))
            If nt->typ = TK_WORD Andalso lowW = "tab" Andalso getToken(p, 1)->typ = TK_LPAREN Then
                p->posic += 2
                stmt->items(idx).isTab = True
                stmt->items(idx).expr = expression(p)
                consume(p, TK_RPAREN)
                stmt->itemCnt += 1
            Elseif nt->typ = TK_WORD Andalso (lowW = "spc" Or lowW = "space") Andalso getToken(p, 1)->typ = TK_LPAREN Then
                p->posic += 2
                stmt->items(idx).isSpc = True
                stmt->items(idx).expr = expression(p)
                consume(p, TK_RPAREN)
                stmt->itemCnt += 1
            Elseif nt->typ = TK_WORD Andalso (lowW = "color" Or lowW = "colour") Andalso getToken(p, 1)->typ = TK_LPAREN Then
                p->posic += 2
                stmt->items(idx).isColor = True
                stmt->items(idx).expr = expression(p)
                If match(p, TK_COMMA) Then stmt->items(idx).expr2 = expression(p)
                consume(p, TK_RPAREN)
                stmt->itemCnt += 1
            Elseif nt->typ <> TK_SEMICOLON Andalso nt->typ <> TK_COMMA Then
                stmt->items(idx).expr = expression(p)
                stmt->itemCnt += 1
            End If
			' Comprobar si sigue ";" o "," después de la expresión
            If match(p, TK_SEMICOLON) Then
                If stmt->itemCnt > 0 Then stmt->items(stmt->itemCnt - 1).sep = 1
                stmt->noNewline = True
            Elseif match(p, TK_COMMA) Then
                If stmt->itemCnt > 0 Then stmt->items(stmt->itemCnt - 1).sep = 2
                stmt->noNewline = True
            Else
                stmt->noNewline = False
                Exit Do
            End If
        Loop
        Return stmt
    Elseif word = "input" Or word = "line" Then
        Dim isLine As Boolean = (word = "line")
        p->posic += 1
        If isLine Then
            If Not matchWord(p, "input") Then
                Print "Expected INPUT after LINE": Return 0
            End If
        End If
        Dim stmt As InputStmt Ptr = Callocate(Sizeof(InputStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 1
        stmt->isLineInput = isLine
        stmt->showQuestion = True
        If match(p, TK_HASH) Then
            stmt->fileChanExpr = expression(p)
            consume(p, TK_COMMA)
            stmt->showQuestion = False
        End If
		
		' INPUT ; (no salta de línea tras pulsar Enter)
        If match(p, TK_SEMICOLON) Then stmt->sameLine = True
        
		' Texto opcional: INPUT "Edad"; edad  o  INPUT "Edad: ", edad
		If getToken(p, 0)->typ = TK_STRING Then
            stmt->prompt = getToken(p, 0)->txt
            p->posic += 1
            If match(p, TK_COMMA) Then
                stmt->showQuestion = False
            Elseif match(p, TK_SEMICOLON) Then
                stmt->showQuestion = True
            Else
                Print "Expected ; or , after INPUT prompt"
                freeStmt_(stmt): Return 0
            End If
        End If
        
		' Lista de variables separadas por comas: a, b$, c
		Do
            If getToken(p, 0)->typ <> TK_WORD Then
                If stmt->fileChanExpr <> 0 Then
                    Print "Expected variable in INPUT #"
                Else
                    Print Iif(isLine, "Expected string variable in LINE INPUT", "Expected variable in INPUT")
                End If
                freeStmt_(stmt): Return 0
            End If
            If stmt->varCnt < 32 Then
                stmt->vars(stmt->varCnt) = Trim(getToken(p, 0)->txt)
                stmt->varCnt += 1
            End If
            p->posic += 1
            If isLine Or Not match(p, TK_COMMA) Then Exit Do
        Loop
        Return stmt
		
    Elseif word = "open" Then
        p->posic += 1
        Dim stmt As OpenStmt Ptr = Callocate(Sizeof(OpenStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 50
        stmt->pathExpr = expression(p)
        If Not matchWord(p, "for") Then Print "Expected FOR in OPEN statement": freeStmt_(stmt): Return 0
        Dim mTok As TokenT Ptr = getToken(p, 0)
        Dim mStr As String = Lcase(Trim(mTok->txt))
        If mStr <> "input" And mStr <> "output" And mStr <> "append" And mStr <> "binary" And mStr <> "random" Then
            Print "Expected INPUT, OUTPUT or APPEND after FOR": freeStmt_(stmt): Return 0
        End If
        stmt->modeStr = mStr
        p->posic += 1
        If Not matchWord(p, "as") Then Print "Expected AS in OPEN statement": freeStmt_(stmt): Return 0
        match(p, TK_HASH)
        stmt->chanExpr = expression(p)
        Return stmt
    Elseif word = "close" Then
        p->posic += 1
        Dim stmt As CloseStmt Ptr = Callocate(Sizeof(CloseStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 51
        Dim nt As TokenT Ptr = getToken(p, 0)
        If nt->typ <> TK_LINE Andalso nt->typ <> TK_COLON Andalso nt->typ <> TK_EOF Then
            Do
                match(p, TK_HASH)
                If stmt->chanCnt < 16 Then
                    stmt->chanExprs(stmt->chanCnt) = expression(p)
                    stmt->chanCnt += 1
                End If
                If Not match(p, TK_COMMA) Then Exit Do
            Loop
        End If
        Return stmt
    Elseif word = "put" Or word = "get" Then
        Dim isGetOp As Boolean = (word = "get")
        p->posic += 1
        Dim stmt As PutGetStmt Ptr = Callocate(Sizeof(PutGetStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 63
        stmt->isGet = isGetOp
        match(p, TK_HASH)
        stmt->chanExpr = expression(p)
        consume(p, TK_COMMA)
        ' Posición opcional: PUT #1, pos, dato  o  PUT #1, , dato
        If Not match(p, TK_COMMA) Then
            stmt->posExpr = expression(p)
            consume(p, TK_COMMA)
        End If
        
        Dim tTok As TokenT Ptr = getToken(p, 0)
        If isGetOp Then
            If tTok->typ <> TK_WORD Then
                Print "Expected variable or array in GET #": freeStmt_(stmt): Return 0
            End If
            stmt->targetName = Trim(tTok->txt)
            p->posic += 1
            If match(p, TK_LPAREN) Then
                If match(p, TK_RPAREN) Then
                    stmt->isWholeArr = True
                Else
                    stmt->idx1Expr = expression(p)
                    If match(p, TK_COMMA) Then stmt->idx2Expr = expression(p)
                    consume(p, TK_RPAREN)
                End If
            End If
        Else
            ' En PUT #, comprobar si es un array completo arr() o una expresión cualquiera
            If tTok->typ = TK_WORD Andalso getToken(p, 1)->typ = TK_LPAREN Andalso getToken(p, 2)->typ = TK_RPAREN Then
                stmt->targetName = Trim(tTok->txt)
                stmt->isWholeArr = True
                p->posic += 3
            Else
                stmt->valExpr = expression(p)
            End If
        End If
        Return stmt
    Elseif word = "seek" Or word = "kill" Or word = "name" Then
        p->posic += 1
        Dim stmt As FileOpStmt Ptr = Callocate(Sizeof(FileOpStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 52
        If word = "seek" Then
            stmt->mode = 0
            match(p, TK_HASH)
            stmt->expr1 = expression(p)
            consume(p, TK_COMMA)
            stmt->expr2 = expression(p)
        Elseif word = "kill" Then
            stmt->mode = 1
            stmt->expr1 = expression(p)
        Else
            stmt->mode = 2
            stmt->expr1 = expression(p)
            If Not matchWord(p, "as") Then Print "Expected AS in NAME statement": freeStmt_(stmt): Return 0
            stmt->expr2 = expression(p)
        End If
        Return stmt
        ' ------------------------------------------------------------------------
        ' C) Control de flujo (IF, SELECT CASE, FOR, WHILE, DO, GOTO, GOSUB, EXIT)
        ' ------------------------------------------------------------------------
    Elseif word = "goto" Or word = "gosub" Then
        If p->inProcScope <> 0 Then
            Print "Syntax error: "; Ucase(word); " is not allowed inside SUB or FUNCTION"
            g_parseError += 1
            p->posic += 1
            If getToken(p, 0)->typ = TK_WORD Or getToken(p, 0)->typ = TK_NUMBER Then p->posic += 1
            Return 0
        End If
        Dim isGosub As Boolean = (word = "gosub")
        p->posic += 1
        Dim lt As TokenT Ptr = getToken(p, 0)
        If lt->typ <> TK_WORD And lt->typ <> TK_NUMBER Then
            Print "Expected label or line number after "; Ucase(word): Return 0
        End If
        If isGosub Then
            Dim stmt As GosubStmt Ptr = Callocate(Sizeof(GosubStmt))
            If stmt = 0 Then evalError_("Out of memory"): Return 0
            stmt->bbase.typ = 6
            stmt->label = Trim(lt->txt)
            p->posic += 1
            Return stmt
        Else
            Dim stmt As GotoStmt Ptr = Callocate(Sizeof(GotoStmt))
            If stmt = 0 Then evalError_("Out of memory"): Return 0
            stmt->bbase.typ = 3
            stmt->label = Trim(lt->txt)
            p->posic += 1
            Return stmt
        End If
    Elseif word = "return" Then
        p->posic += 1
        Dim stmt As ReturnStmt Ptr = Callocate(Sizeof(ReturnStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 7
        Dim nt As TokenT Ptr = getToken(p, 0)
        If nt->typ <> TK_LINE Andalso nt->typ <> TK_COLON Andalso nt->typ <> TK_EOF Then
            stmt->retExpr = expression(p)
        End If
        Return stmt
    Elseif word = "exit" Then
        Dim nextW As String = Lcase(Trim(getToken(p, 1)->txt))
        If nextW = "sub" Or nextW = "function" Then
            p->posic += 2
            Dim stmt As ExitProcStmt Ptr = Callocate(Sizeof(ExitProcStmt))
            stmt->bbase.typ = 60
            stmt->isFunc = (nextW = "function")
            Return stmt
        Elseif nextW = "for" Or nextW = "while" Or nextW = "do" Then
            p->posic += 2
            Dim stmt As BreakStmt Ptr = Callocate(Sizeof(BreakStmt))
            stmt->bbase.typ = 24
            Return stmt
        End If
    Elseif word = "if" Then
        p->posic += 1
        Dim stmt As IfThenStmt Ptr = Callocate(Sizeof(IfThenStmt))
        stmt->bbase.typ = 4
        stmt->nextBranchPos = -1
        stmt->endIfPos = -1
        stmt->condition = expression(p)
        If Not matchWord(p, "then") Then Print "Expected THEN after IF": freeStmt_(stmt): Return 0
        
        Dim nt As TokenT Ptr = getToken(p, 0)
        If nt->typ = TK_LINE Or nt->typ = TK_EOF Then
            Return stmt
        Elseif nt->typ = TK_NUMBER Then
            stmt->label = Trim(nt->txt)
            p->posic += 1
            'Elseif nt->typ = TK_WORD Andalso (Not isReservedWord(nt->txt)) Andalso procFind_(nt->txt) < 0 Andalso _
            '(getToken(p, 1)->typ = TK_LINE Orelse getToken(p, 1)->typ = TK_EOF Orelse getToken(p, 1)->typ = TK_COLON Orelse (getToken(p, 1)->typ = TK_WORD Andalso Lcase(Trim(getToken(p, 1)->txt)) = "else")) Then
            Elseif (nt->typ = TK_WORD Andalso Not isReservedWord(nt->txt) _
            Andalso procFind_(nt->txt) < 0 Andalso getToken(p, 1)->typ = TK_LINE) _
            Orelse (getToken(p, 1)->typ = TK_EOF) _
            Orelse (getToken(p, 1)->typ = TK_COLON) _
            Orelse (getToken(p, 1)->typ = TK_WORD _
            Andalso Lcase(Trim(getToken(p, 1)->txt)) = "else") Then
            stmt->label = Trim(nt->txt)
            p->posic += 1
        Else
            Dim ms As MultiStmt Ptr = Callocate(Sizeof(MultiStmt))
            If ms = 0 Then evalError_("Out of memory"): Return 0
            ms->bbase.typ = 25
            Do
                Dim subS As Any Ptr = parseSingleStmt(p)
                If subS <> 0 Andalso ms->stmtCnt < 32 Then
                    ms->stmts(ms->stmtCnt) = subS
                    ms->stmtCnt += 1
                End If
                If Not match(p, TK_COLON) Then Exit Do
            Loop
            stmt->inlineStmt = ms
        End If
        If matchWord(p, "else") Then
            Dim elTok As TokenT Ptr = getToken(p, 0)
            If elTok->typ = TK_NUMBER Then
                Dim gs As GotoStmt Ptr = Callocate(Sizeof(GotoStmt))
                If gs = 0 Then evalError_("Out of memory"): Return 0
                gs->bbase.typ = 3
                gs->label = Trim(elTok->txt)
                p->posic += 1
                stmt->elseStmt = gs
                Elseif (elTok->typ = TK_WORD Andalso (Not isReservedWord(elTok->txt)) _
                Andalso procFind_(elTok->txt) < 0 Andalso getToken(p, 1)->typ = TK_LINE)_
                Orelse getToken(p, 1)->typ = TK_EOF Orelse getToken(p, 1)->typ = TK_COLON Then
                Dim gs As GotoStmt Ptr = Callocate(Sizeof(GotoStmt))
                If gs = 0 Then evalError_("Out of memory"): Return 0
                gs->bbase.typ = 3
                gs->label = Trim(elTok->txt)
                p->posic += 1
                stmt->elseStmt = gs
            Else
                Dim msElse As MultiStmt Ptr = Callocate(Sizeof(MultiStmt))
                If msElse = 0 Then evalError_("Out of memory"): Return 0
                msElse->bbase.typ = 25
                Do
                    Dim subS As Any Ptr = parseSingleStmt(p)
                    If subS <> 0 Andalso msElse->stmtCnt < 32 Then
                        msElse->stmts(msElse->stmtCnt) = subS
                        msElse->stmtCnt += 1
                    End If
                    If Not match(p, TK_COLON) Then Exit Do
                Loop
                stmt->elseStmt = msElse
            End If
        End If
        Return stmt
    Elseif word = "elseif" Then
        p->posic += 1
        Dim stmt As ElseIfStmt Ptr = Callocate(Sizeof(ElseIfStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 12
        stmt->nextBranchPos = -1
        stmt->endIfPos = -1
        stmt->condition = expression(p)
        If Not matchWord(p, "then") Then Print "Expected THEN after ELSEIF": freeStmt_(stmt): Return 0
        Return stmt
    Elseif word = "else" Then
        p->posic += 1
        Dim stmt As ElseStmt Ptr = Callocate(Sizeof(ElseStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 13
        stmt->endIfPos = -1
        Return stmt
    Elseif word = "endif" Orelse (word = "end" Andalso Lcase(Trim(getToken(p, 1)->txt)) = "if") Then
        p->posic += Iif(word = "endif", 1, 2)
        Dim stmt As EndIfStmt Ptr = Callocate(Sizeof(EndIfStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 14
        Return stmt
    Elseif word = "select" Andalso Lcase(Trim(getToken(p, 1)->txt)) = "case" Then
        p->posic += 2
        Dim stmt As SelectStmt Ptr = Callocate(Sizeof(SelectStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 44
        stmt->testExpr = expression(p)
        Return stmt
    Elseif word = "case" Then
        p->posic += 1
        Dim stmt As CaseStmt Ptr = Callocate(Sizeof(CaseStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 45
        If matchWord(p, "else") Then
            stmt->isElse = True
            Return stmt
        End If
        Do
            Dim k As Integer = stmt->itemCnt
            If k >= 16 Then Exit Do
            If matchWord(p, "is") Then
                Dim opTok As TokenT Ptr = getToken(p, 0)
                'If opTok->typ <> TK_OPERATOR Or (opTok->txt <> "=" And opTok->txt <> "<>" And opTok->txt <> "<" And opTok->txt <> ">" And opTok->txt <> "<=" And opTok->txt <> ">=") Then
                If opTok->typ <> TK_OPERATOR Then
                    evalError_("Expected relational operator after CASE IS"): Return 0
                    'freeStmt_(stmt): Return 0
                End If
                Select Case opTok->txt
                Case "<", ">", "<=", ">=", "<>", "="   ' operador válido
                Case Else 
                    evalError_("Expected relational operator after CASE IS")
                    Return 0
                End Select
                
                stmt->items(k).itemTyp = 2
                stmt->items(k).relOp = opTok->txt
                p->posic += 1
                stmt->items(k).expr1 = expression(p)
            Else
                Dim e1 As Any Ptr = expression(p)
                If matchWord(p, "to") Then
                    stmt->items(k).itemTyp = 1
                    stmt->items(k).expr1 = e1
                    stmt->items(k).expr2 = expression(p)
                Else
                    stmt->items(k).itemTyp = 0
                    stmt->items(k).expr1 = e1
                End If
            End If
            stmt->itemCnt += 1
            If Not match(p, TK_COMMA) Then Exit Do
        Loop
        Return stmt
    Elseif word = "endselect" Orelse word = "endsel" Orelse (word = "end" Andalso Lcase(Trim(getToken(p, 1)->txt)) = "select") Then
        p->posic += Iif(word = "end", 2, 1)
        'Dim stmt As EndSelectStmt Ptr = Callocate(Sizeof(EndSelectStmt))
        Dim stmt As StmtTyp Ptr = Callocate(Sizeof(StmtTyp))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->typ = 46
        Return stmt
    Elseif word = "for" Then
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected variable after FOR": Return 0
        Dim vName As String = Trim(getToken(p, 0)->txt)
        p->posic += 1
        If matchWord(p, "in") Then
            Dim arrTok As TokenT Ptr = getToken(p, 0)
            If arrTok->typ <> TK_WORD Then Print "Expected array name after IN": Return 0
            Dim stmt As ForInStmt Ptr = Callocate(Sizeof(ForInStmt))
            If stmt = 0 Then evalError_("Out of memory"): Return 0
            stmt->bbase.typ = 23
            stmt->varName = vName
            stmt->arrName = Trim(arrTok->txt)
            p->posic += 1
            If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
            Return stmt
        End If
        consume(p, TK_EQUALS)
        Dim stmt As ForStmt Ptr = Callocate(Sizeof(ForStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 8
        stmt->nombre = vName
        stmt->fromExpr = expression(p)
        If Not matchWord(p, "to") Then Print "Expected TO": freeStmt_(stmt): Return 0
        stmt->toExpr = expression(p)
        If matchWord(p, "step") Then
            stmt->stepExpr = expression(p)
        Else
            Dim stOne As NumberExpr Ptr = Callocate(Sizeof(NumberExpr))
            If stOne = 0 Then evalError_("Out of memory"): Return 0
            stOne->bbase.typ = 0
            stOne->valor = 1
            stmt->stepExpr = stOne
        End If
        Return stmt
    Elseif word = "next" Then
        p->posic += 1
        Dim stmt As NextStmt Ptr = Callocate(Sizeof(NextStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 9
        If getToken(p, 0)->typ = TK_WORD Andalso Not isReservedWord(getToken(p, 0)->txt) Then
            p->posic += 1
        End If
        Return stmt
    Elseif word = "while" Then
        p->posic += 1
        Dim stmt As WhileStmt Ptr = Callocate(Sizeof(WhileStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 10
        stmt->condition = expression(p)
        Return stmt
    Elseif word = "wend" Then
        p->posic += 1
        Dim stmt As WendStmt Ptr = Callocate(Sizeof(WendStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 11
        Return stmt
    Elseif word = "do" Then
        p->posic += 1
        Dim stmt As DoStmt Ptr = Callocate(Sizeof(DoStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 28
        If matchWord(p, "while") Then
            stmt->condType = 1: stmt->condition = expression(p)
        Elseif matchWord(p, "until") Then
            stmt->condType = 2: stmt->condition = expression(p)
        End If
        Return stmt
    Elseif word = "loop" Then
        p->posic += 1
        Dim stmt As LoopStmt Ptr = Callocate(Sizeof(LoopStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 29
        If matchWord(p, "while") Then
            stmt->condType = 1: stmt->condition = expression(p)
        Elseif matchWord(p, "until") Then
            stmt->condType = 2: stmt->condition = expression(p)
        End If
        Return stmt
    Elseif word = "break" Then
        p->posic += 1
        Dim stmt As BreakStmt Ptr = Callocate(Sizeof(BreakStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 24
        Dim nt As TokenT Ptr = getToken(p, 0)
        If nt->typ <> TK_LINE Andalso nt->typ <> TK_COLON Andalso nt->typ <> TK_EOF Then stmt->levelsExpr = expression(p)
        Return stmt
    Elseif word = "continue" Or word = "cycle" Then
        p->posic += 1
        Dim stmt As ContinueStmt Ptr = Callocate(Sizeof(ContinueStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 26
        Dim nt As TokenT Ptr = getToken(p, 0)
        If nt->typ <> TK_LINE Andalso nt->typ <> TK_COLON Andalso nt->typ <> TK_EOF Then stmt->levelsExpr = expression(p)
        Return stmt
        ' ------------------------------------------------------------------------
        ' D) Arrays, Colecciones, Pantalla, Audio y Sistema
        ' ------------------------------------------------------------------------
    Elseif word = "dim" Then
        p->posic += 1
        ' Declaración escalar tipada: DIM x AS Tipo | STRING | INTEGER | DOUBLE
        If getToken(p, 0)->typ = TK_WORD Andalso Lcase(Trim(getToken(p, 1)->txt)) = "as" Then
            Dim varName As String = Trim(getToken(p, 0)->txt)
            p->posic += 2
            Dim asTypeName As String = Lcase(Trim(getToken(p, 0)->txt))
            p->posic += 1
            Dim dts As DimTypeStmt Ptr = Callocate(Sizeof(DimTypeStmt))
            If dts = 0 Then evalError_("Out of memory"): Return 0
            dts->bbase.typ = 57
            dts->varName = varName
            dts->typeName = Iif(typeFindDef_(asTypeName) >= 0, asTypeName, "_prim" & asTypeName)
            dts->isArray = False
            Return dts
        End If
        Dim stmt As DimStmt Ptr = Callocate(Sizeof(DimStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 20
        Do
            If getToken(p, 0)->typ <> TK_WORD Then Print "Expected array name after DIM": freeStmt_(stmt): Return 0
            Dim arrName As String = Trim(getToken(p, 0)->txt)
            p->posic += 1
            consume(p, TK_LPAREN)
            Dim lb1 As Any Ptr = 0, ub1 As Any Ptr = 0, lb2 As Any Ptr = 0, ub2 As Any Ptr = 0
            If Not match(p, TK_RPAREN) Then
                Dim eFirst As Any Ptr = expression(p)
                If matchWord(p, "to") Then lb1 = eFirst: ub1 = expression(p) Else ub1 = eFirst
                If match(p, TK_COMMA) Then
                    Dim eSec As Any Ptr = expression(p)
                    If matchWord(p, "to") Then lb2 = eSec: ub2 = expression(p) Else ub2 = eSec
                End If
                consume(p, TK_RPAREN)
            End If
            ' Array de estructuras TYPE: DIM arr(n) AS Tipo | COMPLEX | RATIONAL
            ' Array tipado: DIM arr(n) AS Tipo | COMPLEX | RATIONAL
            If matchWord(p, "as") Then
                Dim tName As String = Lcase(Trim(getToken(p, 0)->txt))
                p->posic += 1
                If tName = "complex" Or tName = "rational" Then
                    freeStmt_(stmt)
                    Dim dts As DimTypeStmt Ptr = Callocate(Sizeof(DimTypeStmt))
                    If dts = 0 Then evalError_("Out of memory"): Return 0
                    dts->bbase.typ = 57
                    dts->varName = arrName
                    dts->typeName = "__prim_" & tName
                    dts->isArray = True
                    dts->lbExpr = lb1
                    dts->ubExpr = ub1
                    dts->lbExpr2 = lb2
                    dts->ubExpr2 = ub2
                    Return dts
                End If
                If typeFindDef_(tName) < 0 Then
                    Print "Unknown TYPE in DIM: "; tName
                    freeStmt_(stmt): Return 0
                End If
                freeStmt_(stmt)
                Dim dts As DimTypeStmt Ptr = Callocate(Sizeof(DimTypeStmt))
                If dts = 0 Then evalError_("Out of memory"): Return 0                
                dts->bbase.typ = 57
                dts->varName = arrName
                dts->typeName = tName
                dts->isArray = True
                dts->lbExpr = lb1
                dts->ubExpr = ub1
                Return dts
            End If
            Dim dIdx As Integer = stmt->declCnt
            stmt->decls(dIdx).nombre = arrName
            stmt->decls(dIdx).lowExpr = lb1
            stmt->decls(dIdx).sizeExpr = ub1
            stmt->decls(dIdx).lowExpr2 = lb2
            stmt->decls(dIdx).sizeExpr2 = ub2
            If match(p, TK_EQUALS) Then
                If ub2 <> 0 Then
                    Print "Initializer list {...} only supported for 1D arrays"
                    freeStmt_(stmt): Return 0
                End If
                If getToken(p, 0)->typ <> TK_LBRACE Then Print "Expected '{' after '=' in DIM": freeStmt_(stmt): Return 0
                p->posic += 1
                If Not match(p, TK_RBRACE) Then
                    Do
                        Dim ic As Integer = stmt->decls(dIdx).initCnt
                        If ic < 256 Then
                            stmt->decls(dIdx).initExprs(ic) = expression(p)
                            stmt->decls(dIdx).initCnt += 1
                        End If
                        If Not match(p, TK_COMMA) Then Exit Do
                    Loop
                    consume(p, TK_RBRACE)
                End If
            End If
            stmt->declCnt += 1
            If Not match(p, TK_COMMA) Then Exit Do
        Loop
        Return stmt
    Elseif word = "redim" Then
        p->posic += 1
        Dim stmt As RedimStmt Ptr = Callocate(Sizeof(RedimStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 30
        stmt->preserva = matchWord(p, "preserve")
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected array name after REDIM": freeStmt_(stmt): Return 0
        stmt->nombre = Trim(getToken(p, 0)->txt)
        p->posic += 1
        consume(p, TK_LPAREN)
        stmt->sizeExpr1 = expression(p)
        If match(p, TK_COMMA) Then stmt->sizeExpr2 = expression(p)
        consume(p, TK_RPAREN)
        Return stmt
    Elseif word = "erase" Then
        p->posic += 1
        Dim stmt As EraseStmt Ptr = Callocate(Sizeof(EraseStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 21
        Do
            If getToken(p, 0)->typ <> TK_WORD Then Print "Expected array name after ERASE": freeStmt_(stmt): Return 0
            stmt->names(stmt->nameCnt) = Trim(getToken(p, 0)->txt)
            stmt->nameCnt += 1
            p->posic += 1
            If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
            If Not match(p, TK_COMMA) Then Exit Do
        Loop
        Return stmt
    Elseif word = "swap" Then
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected first variable/array in SWAP": Return 0
        Dim stmt As SwapStmt Ptr = Callocate(Sizeof(SwapStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 22
        stmt->leftName = Trim(getToken(p, 0)->txt): p->posic += 1
        If match(p, TK_LPAREN) Then
            If Not match(p, TK_RPAREN) Then stmt->leftIdxExpr = expression(p): consume(p, TK_RPAREN)
        End If
        If Not match(p, TK_COMMA) Then Print "Expected comma in SWAP": freeStmt_(stmt): Return 0
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected second variable/array in SWAP": freeStmt_(stmt): Return 0
        stmt->rightName = Trim(getToken(p, 0)->txt): p->posic += 1
        If match(p, TK_LPAREN) Then
            If Not match(p, TK_RPAREN) Then stmt->rightIdxExpr = expression(p): consume(p, TK_RPAREN)
        End If
        Return stmt
    Elseif word = "map" Or word = "filter" Then
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected source array after "; Ucase(word): Return 0
        Dim stmt As ListOpStmt Ptr = Callocate(Sizeof(ListOpStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 31
        stmt->opMode = Iif(word = "map", 9, 10)
        stmt->arrName = Trim(getToken(p, 0)->txt): p->posic += 1
        If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
        consume(p, TK_COMMA)
        stmt->arg1Expr = expression(p)
        consume(p, TK_COMMA)
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected destination array in "; Ucase(word): freeStmt_(stmt): Return 0
        stmt->targetVar = Trim(getToken(p, 0)->txt): p->posic += 1
        If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
        Return stmt
        
    Elseif word = "push" Or word = "append" Or word = "pop" Or word = "unshift" Or word = "shift" Or word = "insert" Or word = "delete" Or word = "sort" Or word = "reverse" Or word = "unique" Then
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected array name": Return 0
        Dim stmt As ListOpStmt Ptr = Callocate(Sizeof(ListOpStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 31
        stmt->arrName = Trim(getToken(p, 0)->txt): p->posic += 1
        If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
        Select Case word
        Case "push", "append" : stmt->opMode = 0 : consume(p, TK_COMMA) : stmt->arg1Expr = expression(p)
        Case "pop"            : stmt->opMode = 1 : If match(p, TK_COMMA) Then stmt->targetVar = Trim(getToken(p, 0)->txt): p->posic += 1
        Case "insert"         : stmt->opMode = 2 : consume(p, TK_COMMA) : stmt->arg1Expr = expression(p) : consume(p, TK_COMMA) : stmt->arg2Expr = expression(p)
        Case "delete"         : stmt->opMode = 3 : consume(p, TK_COMMA) : stmt->arg1Expr = expression(p)
        Case "sort"
            stmt->opMode = 4
            If match(p, TK_COMMA) Then
                stmt->hasRange = True
                stmt->arg1Expr = expression(p)
                consume(p, TK_COMMA)
                stmt->arg2Expr = expression(p)
                If match(p, TK_COMMA) Then stmt->arg3Expr = expression(p)
            End If
        Case "reverse"        : stmt->opMode = 5
        Case "unshift"        : stmt->opMode = 6 : consume(p, TK_COMMA) : stmt->arg1Expr = expression(p)
        Case "shift"          : stmt->opMode = 7 : If match(p, TK_COMMA) Then stmt->targetVar = Trim(getToken(p, 0)->txt): p->posic += 1
        Case "unique"
            stmt->opMode = 8
            consume(p, TK_COMMA)
            If getToken(p, 0)->typ <> TK_WORD Then Print "Expected destination array in UNIQUE": freeStmt_(stmt): Return 0
            stmt->targetVar = Trim(getToken(p, 0)->txt): p->posic += 1
            If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
        End Select
        Return stmt
        
    Elseif word = "inc" Or word = "dec" Then
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected variable after INC/DEC": Return 0
        Dim stmt As IncDecStmt Ptr = Callocate(Sizeof(IncDecStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 36
        stmt->isDec = (word = "dec")
        stmt->varName = Trim(getToken(p, 0)->txt): p->posic += 1
        If match(p, TK_LPAREN) Then
            stmt->idxExpr1 = expression(p)
            If match(p, TK_COMMA) Then stmt->idxExpr2 = expression(p)
            consume(p, TK_RPAREN)
        End If
        If match(p, TK_COMMA) Then stmt->stepExpr = expression(p)
        Return stmt
    Elseif word = "split" Then
        p->posic += 1
        Dim stmt As SplitStmt Ptr = Callocate(Sizeof(SplitStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 37
        If getToken(p, 0)->typ = TK_WORD Andalso getToken(p, 1)->typ = TK_LPAREN Andalso getToken(p, 2)->typ = TK_RPAREN Then
            stmt->arrName = Trim(getToken(p, 0)->txt): p->posic += 3
            consume(p, TK_COMMA)
            stmt->strExpr = expression(p)
            consume(p, TK_COMMA)
            stmt->sepExpr = expression(p)
        Else
            stmt->strExpr = expression(p)
            consume(p, TK_COMMA)
            stmt->sepExpr = expression(p)
            consume(p, TK_COMMA)
            If getToken(p, 0)->typ <> TK_WORD Then
                Print "Expected destination string array in SPLIT": freeStmt_(stmt): Return 0
            End If
            stmt->arrName = Trim(getToken(p, 0)->txt): p->posic += 1
            If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
        End If
        Return stmt
    Elseif word = "dict" Or word = "dset" Or word = "ddel" Or word = "keyremove" Or word = "dclear" Or word = "dkeys" Or word = "dvals" Or word = "dvals$" Or word = "dmerge" Then
        p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then
            Print "Expected dictionary name after "; Ucase(word)
            Return 0
        End If
        Dim stmt As DictStmt Ptr = Callocate(Sizeof(DictStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 49
        stmt->dictName = Trim(getToken(p, 0)->txt): p->posic += 1
        Select Case word
        Case "dict"              : stmt->mode = 0
        Case "dset"              : stmt->mode = 1 : consume(p, TK_COMMA) : stmt->keyExpr = expression(p) : consume(p, TK_COMMA) : stmt->valExpr = expression(p)
        Case "ddel", "keyremove" : stmt->mode = 2 : consume(p, TK_COMMA) : stmt->keyExpr = expression(p)
        Case "dclear"            : stmt->mode = 3
        Case "dkeys"
            stmt->mode = 4
            consume(p, TK_COMMA)
            If getToken(p, 0)->typ <> TK_WORD Then Print "Expected destination string array in DKEYS": freeStmt_(stmt): Return 0
            stmt->arrName = Trim(getToken(p, 0)->txt)
            p->posic += 1
            If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
        Case "dvals", "dvals$"
            stmt->mode = 5
            consume(p, TK_COMMA)
            If getToken(p, 0)->typ <> TK_WORD Then Print "Expected destination array in "; Ucase(word): freeStmt_(stmt): Return 0
            stmt->arrName = Trim(getToken(p, 0)->txt)
            p->posic += 1
            If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
        Case "dmerge"
            stmt->mode = 6
            consume(p, TK_COMMA)
            If getToken(p, 0)->typ <> TK_WORD Then Print "Expected source dictionary in DMERGE": freeStmt_(stmt): Return 0
            stmt->arrName = Trim(getToken(p, 0)->txt)
            p->posic += 1
        End Select
        Return stmt
    Elseif (word = "mat" Andalso Lcase(Trim(getToken(p, 1)->txt)) = "print") Or word = "mxprint" Then
        p->posic += Iif(word = "mxprint", 1, 2)
        If getToken(p, 0)->typ <> TK_WORD Then
            Print "Expected matrix/array name after MAT PRINT": Return 0
        End If
        Dim stmt As MatPrintStmt Ptr = Callocate(Sizeof(MatPrintStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 48
        stmt->arrName = Trim(getToken(p, 0)->txt): p->posic += 1
        If match(p, TK_LPAREN) Then consume(p, TK_RPAREN)
        If match(p, TK_COMMA) Then stmt->fmtExpr = expression(p)
        Return stmt
    Elseif word = "cls" Or word = "clear" Then
        p->posic += 1
        Dim stmt As StmtTyp Ptr = Callocate(Sizeof(StmtTyp))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->typ = Iif(word = "cls", 62, 61)
        Return stmt
    Elseif word = "inverse" Or word = "normal" Or word = "beep" Or word = "bell" Or word = "stop" Or word = "end" Or word = "nop" Then
        p->posic += 1
        Dim stmt As StmtTyp Ptr = Callocate(Sizeof(StmtTyp))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        Select Case word
        Case "inverse"      : stmt->typ = 17
        Case "normal"       : stmt->typ = 18
        Case "beep", "bell" : stmt->typ = 42
        Case "stop"         : stmt->typ = 38
        Case "end"          : stmt->typ = 5
        Case "nop"          : stmt->typ = 56
        End Select
        Return stmt
    Elseif word = "sleep" Or word = "wait" Or word = "pause" Or word = "alert" Or word = "system" Then
        p->posic += 1
        If word = "alert" Then
            Dim stmt As AlertStmt Ptr = Callocate(Sizeof(AlertStmt))
            If stmt = 0 Then evalError_("Out of memory"): Return 0
            stmt->bbase.typ = 27
            stmt->expr = expression(p)
            Return stmt
        End If
        Dim stmt As SleepStmt Ptr = Callocate(Sizeof(SleepStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = Iif(word = "system", 39, 19)
        Dim nt As TokenT Ptr = getToken(p, 0)
        If nt->typ <> TK_LINE Andalso nt->typ <> TK_COLON Andalso nt->typ <> TK_EOF Then stmt->expr = expression(p)
        Return stmt
    Elseif word = "shell" Then
        p->posic += 1
        Dim stmt As ListOpStmt Ptr = Callocate(Sizeof(ListOpStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 65
        stmt->arg1Expr = expression(p)
        Return stmt
    Elseif word = "environ" Then
        p->posic += 1
        Dim stmt As ListOpStmt Ptr = Callocate(Sizeof(ListOpStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 66
        stmt->arg1Expr = expression(p)
        Return stmt
    Elseif word = "locate" Or word = "at" Or word = "color" Or word = "colour" Or word = "sound" Or word = "playsound" Then
        p->posic += 1
        Dim stmt As ListOpStmt Ptr = Callocate(Sizeof(ListOpStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        Select Case word
        Case "locate", "at"
            stmt->bbase.typ = 40
            Dim hasP As Boolean = match(p, TK_LPAREN)
            stmt->arg1Expr = expression(p) : consume(p, TK_COMMA) : stmt->arg2Expr = expression(p)
            If hasP Then consume(p, TK_RPAREN)
        Case "color", "colour"
            stmt->bbase.typ = 41
            stmt->arg1Expr = expression(p)
            If match(p, TK_COMMA) Then stmt->arg2Expr = expression(p)
        Case "sound"
            stmt->bbase.typ = 43
            stmt->arg1Expr = expression(p) : consume(p, TK_COMMA) : stmt->arg2Expr = expression(p)
        Case "playsound"
            stmt->bbase.typ = 47
            stmt->arg1Expr = expression(p)
            If match(p, TK_COMMA) Then stmt->arg2Expr = expression(p)
        End Select
        Return stmt
    Elseif word = "play" Then
        p->posic += 1
        Dim stmt As ListOpStmt Ptr = Callocate(Sizeof(ListOpStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 64
        stmt->arg1Expr = expression(p)
        If match(p, TK_COMMA) Then stmt->arg2Expr = expression(p)
        Return stmt
        
        ' E) Mutación directa de subcadenas: LEFT$(a, n) = ... / MID$ / RIGHT$
    Elseif (word = "left$" Or word = "mid$" Or word = "right$") Andalso getToken(p, 1)->typ = TK_LPAREN Then
        p->posic += 2
        If getToken(p, 0)->typ <> TK_WORD Then
            Print "Expected string variable in "; Ucase(word); " assignment": Return 0
        End If
        Dim stmt As SubstrAssignStmt Ptr = Callocate(Sizeof(SubstrAssignStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 53
        stmt->funcMode = Iif(word = "left$", 1, Iif(word = "mid$", 2, 3))
        stmt->varName = Trim(getToken(p, 0)->txt): p->posic += 1
        consume(p, TK_COMMA)
        stmt->arg1Expr = expression(p)
        If stmt->funcMode = 2 Andalso match(p, TK_COMMA) Then stmt->arg2Expr = expression(p)
        consume(p, TK_RPAREN)
        If Not match(p, TK_EQUALS) Then
            Print "Expected '=' after "; Ucase(word); "(...)": freeStmt_(stmt): Return 0
        End If
        stmt->valExpr = expression(p)
        Return stmt
        
        ' F) Invocación de SUB (con CALL o sin CALL) y Asignaciones (=, op=, ++, --)
    Elseif word = "call" Orelse (Not isReservedWord(word) Andalso getToken(p, 1)->typ <> TK_EQUALS Andalso getToken(p, 1)->typ <> TK_COMPOUND_ASSIGN Andalso getToken(p, 1)->typ <> TK_INCDEC Andalso Not (getToken(p, 1)->typ = TK_OPERATOR Andalso getToken(p, 1)->txt = ".") Andalso getToken(p, 1)->typ <> TK_LPAREN) Then
        If word = "call" Then p->posic += 1
        If getToken(p, 0)->typ <> TK_WORD Then Print "Expected SUB name": Return 0
        Dim sName As String = Lcase(Trim(getToken(p, 0)->txt))
        p->posic += 1
        Dim stmt As CallSubStmt Ptr = Callocate(Sizeof(CallSubStmt))
        If stmt = 0 Then evalError_("Out of memory"): Return 0
        stmt->bbase.typ = 58
        stmt->procName = sName
        Dim hasParen As Boolean = match(p, TK_LPAREN)
        Dim nt As TokenT Ptr = getToken(p, 0)
        If (hasParen Andalso nt->typ <> TK_RPAREN) Or (Not hasParen Andalso nt->typ <> TK_LINE Andalso nt->typ <> TK_COLON Andalso nt->typ <> TK_EOF) Then
            Do
                If stmt->argCnt < 16 Then
                    Dim argTok As TokenT Ptr = getToken(p, 0)
                    If argTok->typ = TK_WORD Andalso getToken(p, 1)->typ = TK_LPAREN Andalso getToken(p, 2)->typ = TK_RPAREN Then
                        Dim arrArgE As StringExpr Ptr = Callocate(Sizeof(StringExpr))
                        If arrArgE = 0 Then evalError_("Out of memory"): Return 0
                        arrArgE->bbase.typ = 1
                        arrArgE->valor = "__ARR:" & Trim(argTok->txt)
                        stmt->args(stmt->argCnt) = arrArgE
                        p->posic += 3
                    Else
                        stmt->args(stmt->argCnt) = expression(p)
                    End If
                    stmt->argCnt += 1
                End If
                If Not match(p, TK_COMMA) Then Exit Do
            Loop
        End If
        If hasParen Then consume(p, TK_RPAREN)
        Return stmt
    Elseif word = "let" Or getToken(p, 1)->typ = TK_EQUALS Or getToken(p, 1)->typ = TK_COMPOUND_ASSIGN Or getToken(p, 1)->typ = TK_INCDEC Or getToken(p, 1)->typ = TK_LPAREN Or (getToken(p, 1)->typ = TK_OPERATOR Andalso getToken(p, 1)->txt = ".") Then
        If word = "let" Then
            p->posic += 1
            If getToken(p, 0)->typ <> TK_WORD Then
                Print "Expected variable after LET": Return 0
            End If
        End If
        Dim destName As String = Trim(getToken(p, 0)->txt)
        If isReservedWord(destName) Then
            Print "Cannot use reserved word as variable: "; destName: Return 0
        End If
        p->posic += 1
        
        Dim idx1 As Any Ptr = 0, idx2 As Any Ptr = 0
        Dim hadParens As Boolean = False
        If match(p, TK_LPAREN) Then
            hadParens = True
            ' Llamada a SUB sin CALL con paréntesis: miSub(a, b)
            If procFind_(destName) >= 0 Andalso getToken(p, 0)->typ <> TK_RPAREN Then
                Dim savedPos As Integer = p->posic
                ' Comprobar si es un SUB conocido en lugar de asignación a array
                Dim stmt As CallSubStmt Ptr = Callocate(Sizeof(CallSubStmt))
                If stmt = 0 Then evalError_("Out of memory"): Return 0
                stmt->bbase.typ = 58
                stmt->procName = Lcase(destName)
                Do
                    ' Pasar arr() en las llamadas a SUB (con y sin CALL, con y sin paréntesis)
                    If stmt->argCnt < 16 Then
                        Dim argTok As TokenT Ptr = getToken(p, 0)
                        If argTok->typ = TK_WORD Andalso getToken(p, 1)->typ = TK_LPAREN Andalso getToken(p, 2)->typ = TK_RPAREN Then
                            Dim arrArgE As StringExpr Ptr = Callocate(Sizeof(StringExpr))
                            If arrArgE = 0 Then evalError_("Out of memory"): Return 0
                            arrArgE->bbase.typ = 1
                            arrArgE->valor = "__ARR:" & Trim(argTok->txt)
                            stmt->args(stmt->argCnt) = arrArgE
                            p->posic += 3
                        Else
                            stmt->args(stmt->argCnt) = expression(p)
                        End If
                        stmt->argCnt += 1
                    End If
                    If Not match(p, TK_COMMA) Then Exit Do
                Loop
                consume(p, TK_RPAREN)
                Return stmt
            End If
            If Not match(p, TK_RPAREN) Then
                idx1 = expression(p)
                If match(p, TK_COMMA) Then idx2 = expression(p)
                consume(p, TK_RPAREN)
            Else
                ' Llamada a SUB sin argumentos: miSub()
                Dim stmt As CallSubStmt Ptr = Callocate(Sizeof(CallSubStmt))
                If stmt = 0 Then evalError_("Out of memory"): Return 0
                stmt->bbase.typ = 58
                stmt->procName = Lcase(destName)
                Return stmt
            End If
        End If
        ' Acceso a campo de estructura: p.campo = ... o arr(i).campo = ...
        If getToken(p, 0)->typ = TK_OPERATOR Andalso getToken(p, 0)->txt = "." Then
            p->posic += 1
            If getToken(p, 0)->typ <> TK_WORD Then
                If hadParens Then
                    Print "Expected field name after array element"
                Else
                    Print "Expected field name after '"; destName; ".'"
                End If
                Return 0
            End If
            Dim fldName As String = Trim(getToken(p, 0)->txt)
            p->posic += 1
            destName &= "." & fldName
        End If
        ' Post-incremento / post-decremento: x++ / x--
        If getToken(p, 0)->typ = TK_INCDEC Then
            Dim isDecOp As Boolean = (getToken(p, 0)->txt = "--")
            p->posic += 1
            Dim ids As IncDecStmt Ptr = Callocate(Sizeof(IncDecStmt))
            If ids = 0 Then evalError_("Out of memory"): Return 0
            ids->bbase.typ = 36
            ids->varName = destName
            ids->idxExpr1 = idx1
            ids->idxExpr2 = idx2
            ids->isDec = isDecOp
            Return ids
        End If
        Dim asmt As AssignStmt Ptr = Callocate(Sizeof(AssignStmt))
        If asmt = 0 Then evalError_("Out of memory"): Return 0
        asmt->bbase.typ = 2
        asmt->nombre = destName
        asmt->indexExpr = idx1
        asmt->indexExpr2 = idx2
        If getToken(p, 0)->typ = TK_COMPOUND_ASSIGN Then
            asmt->compoundOp = getToken(p, 0)->txt
            p->posic += 1
        Elseif Not match(p, TK_EQUALS) Then
            Print "Expected = in assignment"
            freeStmt_(asmt): Return 0
        End If
        asmt->expr = expression(p)
        Return asmt
        
    End If
    Return 0
End Function


'' Resuelve los saltos de los bloques IF / ELSEIF / ELSE / END IF, WHILE, DO, FOR y SELECT CASE
'' (usando una pila, igual que con WHILE / WEND
' 5. PARSER PRINCIPAL Y EMPAREJAMIENTO DE BLOQUES DE CONTROL (resolveBlocks_)
Function parser(tokens As TokenListT Ptr) As StmtListT Ptr
    Dim sl As StmtListT Ptr = Callocate(Sizeof(StmtListT))
    If sl = 0 Then evalError_("Out of memory"): Return 0
    Dim p As ParserT
    p.tokens = tokens
    p.posic = 0
    g_parseError = 0
    
    dataReset_()
    typeReset_()
    procReset_()
    
    While p.posic < tokens->cnt
        While match(@p, TK_LINE) Or match(@p, TK_COLON): Wend
        If p.posic >= tokens->cnt Then Exit While
        
        Dim nextTok As TokenT Ptr = getToken(@p, 0)
        If nextTok->typ = TK_EOF Then Exit While
        
        If nextTok->typ = TK_LABEL Then
            Dim labelName As String = Trim(nextTok->txt)
            If Right(labelName, 1) = ":" Then labelName = Left(labelName, Len(labelName) - 1)
            mapPut_(g_lbls, labelName, Trim(Str(sl->cnt)))
            mapPut_(g_dataLabels, Lcase(labelName), Trim(Str(g_dataExprCnt)))
            p.posic += 1
            '' Para soportar 'LABEL etiqueta' además de 'etiqueta:'
            'Elseif nextTok->typ = TK_WORD Andalso Lcase(Trim(nextTok->txt)) = "label" Then
            '    p.posic += 1
            '    Dim lblTok As TokenT Ptr = getToken(@p, 0)
            '    If lblTok->typ = TK_WORD Or lblTok->typ = TK_NUMBER Then
            '        mapPut_(g_lbls, Trim(lblTok->txt), Trim(Str(sl->cnt)))
            '        p.posic += 1
            '    Else
            '        Print "Expected label name after LABEL"
            '    End If
        Elseif nextTok->typ = TK_NUMBER Then
            ' Número de línea estilo Tiny BASIC (ej. 5, 10, 20...)
            Dim lineNum As String = Trim(nextTok->txt)
            mapPut_(g_lbls, lineNum, Trim(Str(sl->cnt)))
            mapPut_(g_dataLabels, Lcase(lineNum), Trim(Str(g_dataExprCnt)))
            p.posic += 1
        Elseif nextTok->typ = TK_WORD Then
            Dim prevPos As Integer = p.posic
            Dim stmt As Any Ptr = parseSingleStmt(@p)
            If stmt <> 0 Then
                addStmt(sl, stmt)
            Else
                ' Error dentro de una sentencia conocida
                Print "Syntax error near: '"; getToken(@p, prevPos - p.posic)->txt; "'"
                If g_parseError < 65535 Then g_parseError += 1
                If p.posic = prevPos Then p.posic += 1
                While getToken(@p, 0)->typ <> TK_LINE Andalso getToken(@p, 0)->typ <> TK_EOF
                    p.posic += 1
                Wend
                If getToken(@p, 0)->typ = TK_LINE Then p.posic += 1
            End If
        Else
            ' Token ilegal o inesperado al inicio de una línea
            Print "Syntax error: unexpected token '"; nextTok->txt; "'"
            If g_parseError < 65535 Then g_parseError += 1
            While getToken(@p, 0)->typ <> TK_LINE Andalso getToken(@p, 0)->typ <> TK_EOF
                p.posic += 1
            Wend
            If getToken(@p, 0)->typ = TK_LINE Then p.posic += 1
        End If
    Wend
    
    ' Resolver etiquetas y bloques de control del programa principal
    resolveBlocks_(sl, g_lbls)
    Return sl
End Function

Private Sub resolveBlocks_(sl As StmtListT Ptr, lbls As MapT Ptr)
    ' 1. Validar etiquetas en GOTO, IF...GOTO y GOSUB
    For i As Integer = 0 To sl->cnt - 1
        Dim st As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[i])
        If st->typ = 3 Then ' GOTO
            Dim gs As GotoStmt Ptr = Cast(GotoStmt Ptr, st)
            If Len(mapGet_(lbls, gs->label)) = 0 Then
                Print "Undefined label in GOTO: "; gs->label
                g_parseError += 1
            End If
        Elseif st->typ = 4 Then ' IF ... GOTO label
            Dim ifs As IfThenStmt Ptr = Cast(IfThenStmt Ptr, st)
            If Len(Trim(ifs->label)) > 0 Then
                If Len(mapGet_(lbls, Trim(ifs->label))) = 0 Then
                    Print "Undefined label in IF...GOTO: "; ifs->label
                    g_parseError += 1
                End If
            End If
        Elseif st->typ = 6 Then ' GOSUB
            Dim gss As GosubStmt Ptr = Cast(GosubStmt Ptr, st)
            If Len(mapGet_(lbls, gss->label)) = 0 Then
                Print "Undefined label in GOSUB: "; gss->label
                g_parseError += 1
            End If
        End If
    Next
    
    ' 2. Emparejar bucles WHILE / WEND y DO / LOOP
    Dim loopStack(0 To 255) As Integer
    Dim loopTop As Integer = -1
    For i As Integer = 0 To sl->cnt - 1
        Dim st As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[i])
        If st->typ = 10 Or st->typ = 28 Then ' WHILE o DO
            loopTop += 1
            loopStack(loopTop) = i
        Elseif st->typ = 11 Then ' WEND
            If loopTop < 0 Then
                Print "WEND without WHILE"
                g_parseError += 1
            Else
                Dim wPos As Integer = loopStack(loopTop)
                loopTop -= 1
                Dim wSt As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[wPos])
                If wSt->typ <> 10 Then
                    Print "WEND does not match DO"
                    g_parseError += 1
                Else
                    Cast(WhileStmt Ptr, wSt)->wendPos = i
                    Cast(WendStmt Ptr, st)->whilePos = wPos
                End If
                'loopTop -= 1
            End If
        Elseif st->typ = 29 Then ' LOOP
            If loopTop < 0 Then
                Print "LOOP without DO"
                g_parseError += 1
            Else
                Dim dPos As Integer = loopStack(loopTop)
                loopTop -= 1
                Dim dSt As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[dPos])
                If dSt->typ <> 28 Then ' WHILE
                    Print "LOOP does not match WHILE"
                    g_parseError += 1
                Else
                    Cast(DoStmt Ptr, dSt)->loopPos = i
                    Cast(LoopStmt Ptr, st)->doPos = dPos
                End If
                'loopTop -= 1
            End If
        End If
    Next
    If loopTop >= 0 Then 
        Print "Unclosed WHILE or DO loop"
        g_parseError += 1
    End If
    
    ' 3. Emparejar bloques IF / ELSEIF / ELSE / END IF
    Dim ifStack(0 To 255) As Integer      ' Guarda la posición del último IF o ELSEIF abierto
    Dim ifBranches(0 To 255, 0 To 63) As Integer
    Dim ifBranchCnt(0 To 255) As Integer
    Dim ifTop As Integer = -1
    For i As Integer = 0 To sl->cnt - 1
        Dim st As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[i])
        If st->typ = 4 Then ' IF
            Dim ifs As IfThenStmt Ptr = Cast(IfThenStmt Ptr, st)
            ' Solo apilar si es un bloque multilínea (no tiene inlineStmt ni label)
            If ifs->inlineStmt = 0 And Len(Trim(ifs->label)) = 0 Then
                ifTop += 1
                ifStack(ifTop) = i
                ifBranchCnt(ifTop) = 1
                ifBranches(ifTop, 0) = i
            End If
            
        Elseif st->typ = 12 Or st->typ = 13 Then ' ELSEIF o ELSE
            If ifTop < 0 Then
                Print "ELSEIF/ELSE without IF"
                g_parseError += 1
            Else
                Dim prevIdx As Integer = ifStack(ifTop)
                Dim prevSt As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[prevIdx])
                If prevSt->typ = 4 Then Cast(IfThenStmt Ptr, prevSt)->nextBranchPos = i
                If prevSt->typ = 12 Then Cast(ElseIfStmt Ptr, prevSt)->nextBranchPos = i
                ifStack(ifTop) = i
                ifBranches(ifTop, ifBranchCnt(ifTop)) = i
                ifBranchCnt(ifTop) += 1
            End If
            
        Elseif st->typ = 14 Then ' END IF
            If ifTop < 0 Then
                Print "END IF without IF": g_parseError += 1
            Else
                Dim lastIdx As Integer = ifStack(ifTop)
                Dim lastSt As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[lastIdx])
                If lastSt->typ = 4 Then Cast(IfThenStmt Ptr, lastSt)->nextBranchPos = i
                If lastSt->typ = 12 Then Cast(ElseIfStmt Ptr, lastSt)->nextBranchPos = i
                ' Asignar endIfPos exactamente a las ramas de ESTE nivel
                For k As Integer = 0 To ifBranchCnt(ifTop) - 1
                    Dim bIdx As Integer = ifBranches(ifTop, k)
                    Dim branchSt As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[bIdx])
                    If branchSt->typ = 4 Then Cast(IfThenStmt Ptr, branchSt)->endIfPos = i
                    If branchSt->typ = 12 Then Cast(ElseIfStmt Ptr, branchSt)->endIfPos = i
                    If branchSt->typ = 13 Then Cast(ElseStmt Ptr, branchSt)->endIfPos = i
                Next
                ifTop -= 1
            End If
        End If
    Next
    If ifTop >= 0 Then 
        Print "IF without END IF"
        g_parseError += 1
    End If
    
    ' 4. Emparejar FOR / FOR IN con NEXT
    Dim forParseStack(0 To 255) As Integer
    Dim forParseTop As Integer = -1
    For i As Integer = 0 To sl->cnt - 1
        Dim st As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[i])
        If st->typ = 8 Or st->typ = 23 Then
            forParseTop += 1
            forParseStack(forParseTop) = i
        Elseif st->typ = 9 Then
            If forParseTop < 0 Then
                Print "NEXT without FOR": g_parseError += 1
            Else
                Dim fPos As Integer = forParseStack(forParseTop)
                forParseTop -= 1
                Dim fSt As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[fPos])
                If fSt->typ = 8 Then Cast(ForStmt Ptr, fSt)->endPos = i
                If fSt->typ = 23 Then Cast(ForInStmt Ptr, fSt)->endPos = i
            End If
        End If
    Next
    If forParseTop >= 0 Then 
        Print "FOR without NEXT"
        g_parseError += 1
    End If
    
    ' 5. Emparejar SELECT CASE / CASE / END SELECT
    Dim selStack(0 To 255) As Integer
    Dim selCases(0 To 255, 0 To 63) As Integer
    Dim selCaseCnt(0 To 255) As Integer
    Dim selTop As Integer = -1
    For i As Integer = 0 To sl->cnt - 1
        Dim st As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[i])
        If st->typ = 44 Then ' SELECT CASE
            selTop += 1
            selStack(selTop) = i
            selCaseCnt(selTop) = 0
        Elseif st->typ = 45 Then ' CASE
            If selTop < 0 Then
                Print "CASE without SELECT CASE"
                g_parseError += 1
            Else
                Dim cIdx As Integer = selCaseCnt(selTop)
                If cIdx > 0 Then
                    Dim prevCasePos As Integer = selCases(selTop, cIdx - 1)
                    Cast(CaseStmt Ptr, (sl->stmts)[prevCasePos])->nextCasePos = i
                Else
                    Dim selPos As Integer = selStack(selTop)
                    Cast(SelectStmt Ptr, (sl->stmts)[selPos])->firstCasePos = i
                End If
                selCases(selTop, cIdx) = i
                selCaseCnt(selTop) += 1
            End If
        Elseif st->typ = 46 Then ' END SELECT
            If selTop < 0 Then
                Print "END SELECT without SELECT CASE": g_parseError += 1
            Else
                Dim selPos As Integer = selStack(selTop)
                Cast(SelectStmt Ptr, (sl->stmts)[selPos])->endSelectPos = i
                Dim cntC As Integer = selCaseCnt(selTop)
                If cntC = 0 Then
                    Cast(SelectStmt Ptr, (sl->stmts)[selPos])->firstCasePos = i
                Else
                    Dim lastCasePos As Integer = selCases(selTop, cntC - 1)
                    Cast(CaseStmt Ptr, (sl->stmts)[lastCasePos])->nextCasePos = i
                    For k As Integer = 0 To cntC - 1
                        Dim cp As Integer = selCases(selTop, k)
                        Cast(CaseStmt Ptr, (sl->stmts)[cp])->endSelectPos = i
                    Next
                End If
                selTop -= 1
            End If
        End If
    Next
    If selTop >= 0 Then 
        Print "SELECT CASE without END SELECT"
        g_parseError += 1
    End If
End Sub

' 6. LIBERACIÓN RECURSIVA DE MEMORIA DEL AST (freeExpr_, freeStmt_, freeStmtList_)
Sub freeExpr_(expr As Any Ptr)
    If expr = 0 Then Exit Sub
    Dim et As ExprTyp Ptr = Cast(ExprTyp Ptr, expr)
    Select Case et->typ
    Case 1 ' StringExpr
        Cast(StringExpr Ptr, expr)->valor = ""
    Case 2 ' VarExpr
        Cast(VarExpr Ptr, expr)->nombre = ""
    Case 3 ' OpExpr
        Dim oe As OpExpr Ptr = Cast(OpExpr Ptr, expr)
        oe->oper = ""
        freeExpr_(oe->izda)
        freeExpr_(oe->dcha)
    Case 4 ' FuncExpr
        Dim fe As FuncExpr Ptr = Cast(FuncExpr Ptr, expr)
        fe->nombre = ""
        If fe->args <> 0 Then
            For i As Integer = 0 To fe->argCnt - 1
                freeExpr_(fe->args[i])
            Next
            Deallocate(fe->args)
            fe->args = 0
        End If
    End Select
    Deallocate(expr)
End Sub

Sub freeStmt_(stmt As Any Ptr)
    If stmt = 0 Then Exit Sub
    Dim styp As StmtTyp Ptr = Cast(StmtTyp Ptr, stmt)
    
    Select Case styp->typ
    Case 0 ' PrintStmt
        Dim ps As PrintStmt Ptr = Cast(PrintStmt Ptr, stmt)
        freeExpr_(ps->fileChanExpr)
        freeExpr_(ps->usingExpr)
        For i As Integer = 0 To ps->itemCnt - 1
            freeExpr_(ps->items(i).expr)
            freeExpr_(ps->items(i).expr2)
        Next
    Case 1 ' InputStmt
        Dim ins As InputStmt Ptr = Cast(InputStmt Ptr, stmt)
        ins->prompt = ""
        freeExpr_(ins->fileChanExpr)
        For i As Integer = 0 To ins->varCnt - 1
            ins->vars(i) = ""
        Next
    Case 2 ' AssignStmt
        Dim asmt As AssignStmt Ptr = Cast(AssignStmt Ptr, stmt)
        asmt->nombre = ""
        asmt->compoundOp = ""
        freeExpr_(asmt->indexExpr)
        freeExpr_(asmt->indexExpr2)
        freeExpr_(asmt->expr)
    Case 3 ' GotoStmt
        Cast(GotoStmt Ptr, stmt)->label = ""
    Case 4 ' IfThenStmt
        Dim ifs As IfThenStmt Ptr = Cast(IfThenStmt Ptr, stmt)
        ifs->label = ""
        freeExpr_(ifs->condition)
        freeStmt_(ifs->inlineStmt)
        freeStmt_(ifs->elseStmt)
    Case 6 ' GosubStmt
        Cast(GosubStmt Ptr, stmt)->label = ""
    Case 7 
        freeExpr_(Cast(ReturnStmt Ptr, stmt)->retExpr)
    Case 8 ' ForStmt
        Dim fs As ForStmt Ptr = Cast(ForStmt Ptr, stmt)
        fs->nombre = ""
        freeExpr_(fs->fromExpr)
        freeExpr_(fs->toExpr)
        freeExpr_(fs->stepExpr)
    Case 10 ' WhileStmt
        freeExpr_(Cast(WhileStmt Ptr, stmt)->condition)
    Case 12 ' ElseIfStmt
        freeExpr_(Cast(ElseIfStmt Ptr, stmt)->condition)
        'Case 19, 38, 39 ' SleepStmt (SLEEP, STOP, SYSTEM)
    Case 19, 39 ' SleepStmt (SLEEP, SYSTEM)
        freeExpr_(Cast(SleepStmt Ptr, stmt)->expr)
    Case 20 ' DimStmt
        Dim ds As DimStmt Ptr = Cast(DimStmt Ptr, stmt)
        For i As Integer = 0 To ds->declCnt - 1
            ds->decls(i).nombre = ""
            freeExpr_(ds->decls(i).lowExpr)
            freeExpr_(ds->decls(i).sizeExpr)
            freeExpr_(ds->decls(i).lowExpr2)
            freeExpr_(ds->decls(i).sizeExpr2)
            For k As Integer = 0 To ds->decls(i).initCnt - 1
                freeExpr_(ds->decls(i).initExprs(k))
            Next
        Next
    Case 21 ' EraseStmt
        Dim es As EraseStmt Ptr = Cast(EraseStmt Ptr, stmt)
        For i As Integer = 0 To es->nameCnt - 1
            es->names(i) = ""
        Next
    Case 22 ' SwapStmt
        Dim sw As SwapStmt Ptr = Cast(SwapStmt Ptr, stmt)
        sw->leftName = ""
        sw->rightName = ""
        freeExpr_(sw->leftIdxExpr)
        freeExpr_(sw->rightIdxExpr)
    Case 23 ' ForInStmt
        Dim fis As ForInStmt Ptr = Cast(ForInStmt Ptr, stmt)
        fis->varName = ""
        fis->arrName = ""
    Case 24, 26 ' BreakStmt / ContinueStmt
        freeExpr_(Cast(BreakStmt Ptr, stmt)->levelsExpr)
    Case 25 ' MultiStmt
        Dim ms As MultiStmt Ptr = Cast(MultiStmt Ptr, stmt)
        For i As Integer = 0 To ms->stmtCnt - 1
            freeStmt_(ms->stmts(i))
        Next
    Case 27 ' AlertStmt
        freeExpr_(Cast(AlertStmt Ptr, stmt)->expr)
    Case 28, 29 ' DoStmt / LoopStmt
        freeExpr_(Cast(DoStmt Ptr, stmt)->condition)
    Case 30 ' RedimStmt
        Dim rs As RedimStmt Ptr = Cast(RedimStmt Ptr, stmt)
        rs->nombre = ""
        freeExpr_(rs->sizeExpr1)
        freeExpr_(rs->sizeExpr2)
        'Case 31 To 35, 40, 41, 43, 47 ' ListOpStmt (PUSH, POP, INSERT, DELETE, SORT, REVERSE, LOCATE, COLOR, SOUND, PLAYSOUND)
    Case 31, 40, 41, 43, 47, 64, 65, 66 ' ListOpStmt / Locate / Color / Sound / PlaySound / Play / Shell / Environ
        Dim ls As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        ls->arrName = ""
        ls->targetVar = ""
        freeExpr_(ls->arg1Expr)
        freeExpr_(ls->arg2Expr)
        freeExpr_(ls->arg3Expr)
    Case 36 ' IncDecStmt
        Dim ids As IncDecStmt Ptr = Cast(IncDecStmt Ptr, stmt)
        ids->varName = ""
        freeExpr_(ids->idxExpr1)
        freeExpr_(ids->idxExpr2)
        freeExpr_(ids->stepExpr)
    Case 37 ' SplitStmt
        Dim sps As SplitStmt Ptr = Cast(SplitStmt Ptr, stmt)
        sps->arrName = ""
        freeExpr_(sps->strExpr)
        freeExpr_(sps->sepExpr)
    Case 44 ' SelectStmt
        freeExpr_(Cast(SelectStmt Ptr, stmt)->testExpr)
    Case 45 ' CaseStmt
        Dim cs As CaseStmt Ptr = Cast(CaseStmt Ptr, stmt)
        For i As Integer = 0 To cs->itemCnt - 1
            cs->items(i).relOp = ""
            freeExpr_(cs->items(i).expr1)
            freeExpr_(cs->items(i).expr2)
        Next
    Case 48 ' MatPrintStmt
        Dim mps As MatPrintStmt Ptr = Cast(MatPrintStmt Ptr, stmt)
        mps->arrName = ""
        freeExpr_(mps->fmtExpr)
    Case 49 ' DictStmt
        Dim ds As DictStmt Ptr = Cast(DictStmt Ptr, stmt)
        ds->dictName = ""
        ds->arrName = ""
        freeExpr_(ds->keyExpr)
        freeExpr_(ds->valExpr)
    Case 50 ' OpenStmt
        Dim ops As OpenStmt Ptr = Cast(OpenStmt Ptr, stmt)
        ops->modeStr = ""
        freeExpr_(ops->pathExpr)
        freeExpr_(ops->chanExpr)
    Case 51 ' CloseStmt
        Dim clsS As CloseStmt Ptr = Cast(CloseStmt Ptr, stmt)
        For i As Integer = 0 To clsS->chanCnt - 1
            freeExpr_(clsS->chanExprs(i))
        Next
    Case 52 ' FileOpStmt
        Dim fop As FileOpStmt Ptr = Cast(FileOpStmt Ptr, stmt)
        freeExpr_(fop->expr1)
        freeExpr_(fop->expr2)
    Case 53 ' SubstrAssignStmt
        Dim sas As SubstrAssignStmt Ptr = Cast(SubstrAssignStmt Ptr, stmt)
        sas->varName = ""
        freeExpr_(sas->arg1Expr)
        freeExpr_(sas->arg2Expr)
        freeExpr_(sas->valExpr)
    Case 54 ' ReadStmt
        Dim rs As ReadStmt Ptr = Cast(ReadStmt Ptr, stmt)
        For i As Integer = 0 To rs->varCnt - 1
            rs->vars(i) = ""
            freeExpr_(rs->idx1Exprs(i))
            freeExpr_(rs->idx2Exprs(i))
        Next
    Case 55 ' RestoreStmt
        Dim rts As RestoreStmt Ptr = Cast(RestoreStmt Ptr, stmt)
        rts->targetLabel = ""
    Case 56 ' DATA (no hace nada en tiempo de ejecución)
    Case 57 ' DimTypeStmt
        Dim dts As DimTypeStmt Ptr = Cast(DimTypeStmt Ptr, stmt)
        dts->varName = ""
        dts->typeName = ""
        freeExpr_(dts->lbExpr)
        freeExpr_(dts->ubExpr)
        freeExpr_(dts->lbExpr2)
        freeExpr_(dts->ubExpr2)
    Case 58 ' CallSubStmt
        Dim css As CallSubStmt Ptr = Cast(CallSubStmt Ptr, stmt)
        css->procName = ""
        For i As Integer = 0 To css->argCnt - 1
            freeExpr_(css->args(i))
        Next
    Case 59 ' LocalStmt
        Dim lcs As LocalStmt Ptr = Cast(LocalStmt Ptr, stmt)
        For i As Integer = 0 To lcs->varCnt - 1
            lcs->vars(i) = ""
        Next
    Case 60 ' ExitProcStmt
        freeExpr_(Cast(ExitProcStmt Ptr, stmt)->retExpr)
    Case 63 ' PutGetStmt
        Dim pgs As PutGetStmt Ptr = Cast(PutGetStmt Ptr, stmt)
        pgs->targetName = ""
        freeExpr_(pgs->chanExpr)
        freeExpr_(pgs->posExpr)
        freeExpr_(pgs->idx1Expr)
        freeExpr_(pgs->idx2Expr)
        freeExpr_(pgs->valExpr)
        
        
    End Select
    Deallocate(stmt)
End Sub

Sub freeStmtList_(sl As StmtListT Ptr)
    If sl = 0 Then Exit Sub
    If sl->stmts <> 0 Then
        For i As Integer = 0 To sl->cnt - 1
            freeStmt_((sl->stmts)[i])
        Next
        Deallocate(sl->stmts)
    End If
    Deallocate(sl)
End Sub
