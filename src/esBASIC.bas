' ============================================================================
' es>BASIC Interpreter in FreeBASIC
' Educative & Scientific BASIC
' ============================================================================

/' Estructura modular del proyecto:
esbasic/
+-- esBASIC.bas  <-- Núcleo ejecutor (main, CLI args, interpret_, pila de llamadas, executeSingleStmt)
+-- binder.bi    <-- Empaquetador de ejecutables autónomos (--bind) y carga de código incrustado
+-- e_types.bi   <-- Enums (TokenType, TokenizeSt), nodos AST (Expr, Stmt) y estado global
+-- e_lexer.bi   <-- Lectura de ficheros, preprocesador Import, tokenizador y tablas MapT
+-- e_arrays.bi  <-- Arrays dinámicos 1D/2D y operaciones de lista (push, pop, unshift, shift, unique, etc.)
+-- e_string.bi  <-- Procesamiento de cadenas, conversión de bases, formateo, join$ y split
+-- e_math.bi    <-- Funciones aritméticas, redondeo, trigonometría, logaritmos e IEEE 754
+-- e_dict.bi    <-- Diccionarios asociativos clave-valor sobre MapT (DICT, DSET, DGET$, DMERGE, etc.)
+-- e_complx.bi  <-- Aritmética compleja estable (Smith) y funciones trascendentes complejas
+-- e_matrix.bi  <-- Álgebra lineal sobre arrays 2D, descomposiciones LU/QR, rango y MAT Print
+-- e_ration.bi  <-- Aritmética racional exacta sobre Longint (64 bits) y fracciones continuas
+-- e_files.bi   <-- Gestión de canales de E/S secuencial y binaria de ficheros (#1..#32)
+-- e_parser.bi  <-- Analizador sintáctico descendente recursivo, bloques y freeStmtList_
+-- e_eval.bi    <-- Evaluador de expresiones (evaluate, evalCondition, lambda, bits) y funciones integradas
+-- e_sound.bi   <-- Sonido: tonos, archivos de audio y música MML
+-- e_error.bi   <-- Manejo centralizado de errores en tiempo de ejecución.
'/

Const APP_VERSION = "0.9.5"

' - Perfiles de Compilación Multiplataforma y Retro
' Definir modo consola pura (sin fbgfx) para WebAssembly, MS-DOS y AmigaOS
#If Defined(TARGET_WASM) Or Defined(TARGET_DOS) Or Defined(TARGET_AMIGA)
#Define NO_FBGFX
#EndIf
#Ifndef NO_FBGFX
' Aquí van tus inclusiones gráficas si las usas en escritorio (Windows/Linux/macOS)
' #Include Once "fbgfx.bi"
#EndIf

Declare Sub emscripten_run_script Cdecl Alias "emscripten_run_script" (Byval script As Zstring Ptr)
Declare Function procFind_(pName As String) As Integer

#Ifdef __FB_DOS__
Extern _stklen Alias "_stklen" As Uinteger
Dim Shared _stklen As Uinteger = 4 * 1024 * 1024
#EndIf

' --- Configuración global de ejecución ---
Dim Shared As Boolean g_BatchMode = False
Dim Shared As Integer g_ScriptArgc = 0
Dim Shared As String  g_ScriptArgv(0 To 64)

#include once "crt/math.bi"
#include once "e_error.bi"
#include once "binder.bi"
#include once "e_types.bi"

' --- Declaraciones anticipadas para recursión mutua entre evaluador y ejecutor ---
Declare Function callUserProc_(procIdx As Integer, argVals As ValueT Ptr Ptr, argCnt As Integer) As ValueT Ptr
Declare Function executeSingleStmt(stmt As Any Ptr) As Boolean

#include once "e_lexer.bi"
#include once "e_arrays.bi"
#include once "e_files.bi"
#include once "e_string.bi"
#include once "e_math.bi"
#include once "e_complx.bi"
#include once "e_dict.bi"
#include once "e_matrix.bi"
#include once "e_ration.bi"
#include once "e_eval.bi"
#include once "e_parser.bi"
#include once "e_sound.bi"

' setWebColor_: Sincroniza el color de primer plano entre consola nativa y WASM
Sub setWebColor_(c As Integer)
    g_fgColor = c
    Color c
    #Ifdef WASM_WEB
    Dim webFg As Integer = Iif(g_fgColor = 0 Andalso g_bgColor = 0, 7, g_fgColor)
    Print "<<EBS_COL:" & Trim(Str(webFg)) & ">>";
    #EndIf
End Sub

' frameSaveAndSetVar_: Guarda el valor previo de una variable en el marco de
' llamada actual (shadowing) antes de asignarle su valor local o de parámetro.
' Permite recursividad arbitraria sin corromper variables globales ni externas.
Sub frameSaveAndSetVar_(frameIdx As Integer, varName As String, newEncodedVal As String)
    Dim lowV As String = Lcase(Trim(varName))
    
    ' Si la variable ya fue sombreada en este mismo marco, actualizar directamente
    For i As Integer = 0 To g_callStack(frameIdx).savedCnt - 1
        If Lcase(g_callStack(frameIdx).savedVars[i].varName) = lowV Then
            mapPut_(g_vars, varName, newEncodedVal)
            Exit Sub
        End If
    Next
    
    ' Expandir dinámicamente el búfer de variables guardadas (Callocate pone Strings a 0)
    If g_callStack(frameIdx).savedCnt >= g_callStack(frameIdx).savedCap Then
        Dim oldCap As Integer = g_callStack(frameIdx).savedCap
        Dim newCap As Integer = Iif(oldCap = 0, 16, oldCap * 2)
        Dim newBuf As SavedVarT Ptr = Callocate(newCap * Sizeof(SavedVarT))
        If newBuf = 0 Then evalError_("Out of memory saving variable frame"): Exit Sub
        If g_callStack(frameIdx).savedVars <> 0 Then
            For k As Integer = 0 To oldCap - 1
                newBuf[k].varName = g_callStack(frameIdx).savedVars[k].varName
                newBuf[k].existed = g_callStack(frameIdx).savedVars[k].existed
                newBuf[k].oldVal  = g_callStack(frameIdx).savedVars[k].oldVal
                g_callStack(frameIdx).savedVars[k].varName = ""
                g_callStack(frameIdx).savedVars[k].oldVal  = ""
            Next
            Deallocate(g_callStack(frameIdx).savedVars)
        End If
        g_callStack(frameIdx).savedVars = newBuf
        g_callStack(frameIdx).savedCap = newCap
    End If
    
    ' Registrar el estado anterior en el marco y escribir el nuevo valor en g_vars
    Dim idx As Integer = g_callStack(frameIdx).savedCnt
    g_callStack(frameIdx).savedVars[idx].varName = varName
    Dim prevStr As String = mapGet_(g_vars, varName)
    g_callStack(frameIdx).savedVars[idx].existed = (Len(prevStr) > 0)
    g_callStack(frameIdx).savedVars[idx].oldVal = prevStr
    g_callStack(frameIdx).savedCnt += 1
    
    mapPut_(g_vars, varName, newEncodedVal)
End Sub

Sub frameSaveAndSetAlias_(frameIdx As Integer, aliasName As String, targetArrName As String)
    Dim lowA As String = Lcase(Trim(aliasName))
    Dim resolvedTarget As String = arrayResolveName_(targetArrName)
    
    For i As Integer = 0 To g_callStack(frameIdx).aliasCnt - 1
        If Lcase(g_callStack(frameIdx).savedAliases[i].aliasName) = lowA Then
            mapPut_(g_arrayAliases, lowA, resolvedTarget)
            Exit Sub
        End If
    Next
    
    If g_callStack(frameIdx).aliasCnt >= g_callStack(frameIdx).aliasCap Then
        Dim oldCap As Integer = g_callStack(frameIdx).aliasCap
        Dim newCap As Integer = Iif(oldCap = 0, 8, oldCap * 2)
        Dim newBuf As SavedAliasT Ptr = Callocate(newCap * Sizeof(SavedAliasT))
        If newBuf = 0 Then evalError_("Out of memory saving variable frame"): Exit Sub
        If g_callStack(frameIdx).savedAliases <> 0 Then
            For k As Integer = 0 To oldCap - 1
                newBuf[k].aliasName = g_callStack(frameIdx).savedAliases[k].aliasName
                newBuf[k].existed   = g_callStack(frameIdx).savedAliases[k].existed
                newBuf[k].oldTarget = g_callStack(frameIdx).savedAliases[k].oldTarget
                g_callStack(frameIdx).savedAliases[k].aliasName = ""
                g_callStack(frameIdx).savedAliases[k].oldTarget = ""
            Next
            Deallocate(g_callStack(frameIdx).savedAliases)
        End If
        g_callStack(frameIdx).savedAliases = newBuf
        g_callStack(frameIdx).aliasCap = newCap
    End If
    
    Dim idx As Integer = g_callStack(frameIdx).aliasCnt
    g_callStack(frameIdx).savedAliases[idx].aliasName = lowA
    Dim prevTarget As String = mapGet_(g_arrayAliases, lowA)
    g_callStack(frameIdx).savedAliases[idx].existed = (Len(prevTarget) > 0)
    g_callStack(frameIdx).savedAliases[idx].oldTarget = prevTarget
    g_callStack(frameIdx).aliasCnt += 1
    
    mapPut_(g_arrayAliases, lowA, resolvedTarget)
End Sub

' encodeValueForVars_: Serializa un ValueT al formato interno almacenado en g_vars
' (booleanos, racionales codificados, complejos codificados, números o cadenas).
Function encodeValueForVars_(v As ValueT Ptr) As String
    If v = 0 Then Return "0"
    If v->isBool     Then Return Iif(v->numVal <> 0, "true", "false")
    If v->isRational Then Return rEncode_(v->ratNum, v->ratDen)
    If v->isComplex  Then Return cEncode_(v->numVal, v->imagVal)
    If v->isNum      Then Return Trim(Str(v->numVal))
    Return v->strVal
End Function

' callUserProc_: Ejecuta un SUB o FUNCTION definido por el usuario.
' Gestiona la creación del marco en g_callStack, el paso de argumentos (incluidas
' estructuras TYPE), la ejecución de sentencias y la restauración de variables.
Function callUserProc_(procIdx As Integer, argVals As ValueT Ptr Ptr, argCnt As Integer) As ValueT Ptr
    'Print "[DEBUG PROC] "; g_procs(procIdx).origName; " paramCnt="; g_procs(procIdx).paramCnt; " argCnt="; argCnt; " p0="; Iif(argCnt>0 Andalso argVals[0]<>0, Str(argVals[0]->numVal), "nil")
    
    Dim retResult As ValueT Ptr = New ValueT  'Callocate(Sizeof(ValueT))
    retResult->isNum = True
    retResult->numVal = 0
    
    If g_callDepth >= 255 Then
        Print "Runtime error: Stack overflow (max recursion depth 255)"
        g_currStmt = 99999999: Return retResult
    End If
    
    Dim fIdx As Integer = g_callDepth
    g_callDepth += 1
    
    g_callStack(fIdx).procIdx = procIdx
    g_callStack(fIdx).savedVars = 0
    g_callStack(fIdx).savedCnt = 0
    g_callStack(fIdx).savedCap = 0
    g_callStack(fIdx).savedAliases = 0
    g_callStack(fIdx).aliasCnt = 0
    g_callStack(fIdx).aliasCap = 0
    g_callStack(fIdx).exitRequested = False
    
    ' 1. Si es FUNCTION, sombrear el propio nombre de la función para retorno estilo QBasic (func = val)
    If g_procs(procIdx).isFunc Then
        Dim defRet As String = Iif(Right(g_procs(procIdx).origName, 1) = "$", "", "0")
        frameSaveAndSetVar_(fIdx, g_procs(procIdx).origName, defRet)
    End If
    
    ' 2. Sombrear y asignar los parámetros recibidos
    For p As Integer = 0 To g_procs(procIdx).paramCnt - 1
        Dim pName As String = g_procs(procIdx).params(p).paramName
        If g_procs(procIdx).params(p).isArray Then
            If p < argCnt Andalso argVals[p] <> 0 Andalso argVals[p]->isNum = 0 Then
                Dim rawArrArg As String = argVals[p]->strVal
                If Left(rawArrArg, 6) = "__ARR:" Then rawArrArg = Mid(rawArrArg, 7)
                If arrayFind_(g_arrays, rawArrArg) = 0 Then
                    Print "Runtime error: Array not dimensioned for parameter "; pName; "(): "; rawArrArg
                    g_currStmt = 99999999
                Else
                    frameSaveAndSetAlias_(fIdx, pName, rawArrArg)
                End If
            Else
                Print "Runtime error: Expected array argument for parameter "; pName; "()"
                g_currStmt = 99999999
            End If
            Continue For
        End If
        Dim pValStr As String = ""
        If p < argCnt Andalso argVals[p] <> 0 Then
            pValStr = encodeValueForVars_(argVals[p])
            ' Si el argumento es una estructura TYPE (ej. vA), sombrear y copiar sus campos p1.x = vA.x
            If argVals[p]->isNum = 0 Then
                Dim srcStructName As String = argVals[p]->strVal
                Dim stType As String = mapGet_(g_varTypes, Lcase(srcStructName))
                If Len(stType) > 0 Then
                    Dim tdIdx As Integer = typeFindDef_(stType)
                    mapPut_(g_varTypes, Lcase(pName), stType)
                    For f As Integer = 0 To g_typeDefs(tdIdx).fieldCnt - 1
                        Dim fnField As String = g_typeDefs(tdIdx).fields(f).fieldName
                        frameSaveAndSetVar_(fIdx, pName & "." & fnField, mapGet_(g_vars, srcStructName & "." & fnField))
                    Next
                End If
            End If
        Else
            pValStr = Iif(Right(pName, 1) = "$", "", "0")
        End If
        frameSaveAndSetVar_(fIdx, pName, pValStr)
    Next
    
    ' 3. Guardar estado de ejecución global y ejecutar el cuerpo del procedimiento
    Dim savedStmts As StmtListT Ptr = g_stmts
    Dim savedCurrStmt As Integer = g_currStmt
    Dim savedLbls As MapT Ptr = g_lbls
    
    Dim bodyList As StmtListT Ptr = Cast(StmtListT Ptr, g_procs(procIdx).bodyStmts)
    g_stmts = bodyList
    g_lbls = g_procs(procIdx).localLbls
    g_currStmt = 0
    
    While g_currStmt < bodyList->cnt
        If g_callStack(fIdx).exitRequested Then Exit While
        Dim currIdx As Integer = g_currStmt
        Dim st As Any Ptr = (bodyList->stmts)[currIdx]
        If st = 0 Then g_currStmt += 1: Continue While
        
        Dim jumped As Boolean = executeSingleStmt(st)
        If Not jumped Then
            g_currStmt += 1
            If g_currStmt >= 0 And g_currStmt < bodyList->cnt Then
                Dim nextSt As StmtTyp Ptr = Cast(StmtTyp Ptr, (bodyList->stmts)[g_currStmt])
                If nextSt <> 0 Then
                    If nextSt->typ = 12 And Cast(ElseIfStmt Ptr, nextSt)->endIfPos >= 0 Then
                        g_currStmt = Cast(ElseIfStmt Ptr, nextSt)->endIfPos
                    Elseif nextSt->typ = 13 And Cast(ElseStmt Ptr, nextSt)->endIfPos >= 0 Then
                        g_currStmt = Cast(ElseStmt Ptr, nextSt)->endIfPos
                    End If
                End If
            End If
        End If
    Wend
    g_stmts = savedStmts
    
    ' 4. Capturar valor de retorno (tipado dinámicamente) antes de restaurar variables
    If g_procs(procIdx).isFunc Then
        Dim rawRet As String = mapGet_(g_vars, g_procs(procIdx).origName)
        If Right(g_procs(procIdx).origName, 1) = "$" Then
            retResult->isNum = False
            retResult->strVal = rawRet
        Elseif Lcase(rawRet) = "true" Or Lcase(rawRet) = "false" Then
            retResult->isNum = True
            retResult->isBool = True
            retResult->isComplex = False
            retResult->isRational = False
            retResult->strVal = ""
            retResult->imagVal = 0.0
            retResult->numVal = Iif(Lcase(rawRet) = "true", -1.0, 0.0)
        Elseif rDecode_(rawRet, retResult->ratNum, retResult->ratDen) Then
            retResult->isNum = True
            retResult->isRational = True
            If retResult->ratDen <> 0 Then
                retResult->numVal = Cdbl(retResult->ratNum) / Cdbl(retResult->ratDen)
            Else
                retResult->numVal = 0.0
            End If
        Elseif cDecode_(rawRet, retResult->numVal, retResult->imagVal) Then
            retResult->isNum = True
            retResult->isComplex = True
        Else
            retResult->isNum = True
            retResult->numVal = Val(rawRet)
        End If
    End If
    
    ' 5. Restaurar en orden inverso todas las variables sombreadas del marco
    For s As Integer = g_callStack(fIdx).savedCnt - 1 To 0 Step -1
        Dim vN As String = g_callStack(fIdx).savedVars[s].varName
        If g_callStack(fIdx).savedVars[s].existed Then
            mapPut_(g_vars, vN, g_callStack(fIdx).savedVars[s].oldVal)
        Else
            mapPut_(g_vars, vN, "")
        End If
        g_callStack(fIdx).savedVars[s].varName = ""
        g_callStack(fIdx).savedVars[s].oldVal = ""
    Next
    For a As Integer = g_callStack(fIdx).aliasCnt - 1 To 0 Step -1
        Dim aN As String = g_callStack(fIdx).savedAliases[a].aliasName
        If g_callStack(fIdx).savedAliases[a].existed Then
            mapPut_(g_arrayAliases, aN, g_callStack(fIdx).savedAliases[a].oldTarget)
        Else
            mapPut_(g_arrayAliases, aN, "")
        End If
        g_callStack(fIdx).savedAliases[a].aliasName = ""
        g_callStack(fIdx).savedAliases[a].oldTarget = ""
    Next
    If g_callStack(fIdx).savedVars <> 0 Then
        Deallocate(g_callStack(fIdx).savedVars)
        g_callStack(fIdx).savedVars = 0
    End If
    
    g_lbls = savedLbls
    g_currStmt = savedCurrStmt
    g_callDepth -= 1
    
    Return retResult
End Function

' executeSingleStmt: Ejecuta una única instrucción del AST.
' Devuelve True si la sentencia alteró directamente g_currStmt (saltos/bucles),
' o False si el bucle ejecutor debe avanzar secuencialmente a la siguiente.
Function executeSingleStmt(stmt As Any Ptr) As Boolean
    Dim styp As StmtTyp Ptr = stmt
    
    ' BLOQUE 1: ENTRADA / SALIDA EN CONSOLA Y FICHEROS (PRINT, INPUT)
    Select Case styp->typ
    Case 0 ' PRINT [#canal,] [USING fmt$;] lista_expresiones
        Dim ps As PrintStmt Ptr = Cast(PrintStmt Ptr, stmt)
        Dim fmtStr As String = ""
        If ps->usingExpr <> 0 Then fmtStr = evaluate(ps->usingExpr)->strVal
        
        ' A) Salida a fichero si se especificó canal (#n)
        If ps->fileChanExpr <> 0 Then
            Dim chan As Integer = Int(evaluate(ps->fileChanExpr)->numVal)
            Dim ff As Integer = fileGetHandle_(chan, False, True)
            If ff = 0 Then g_currStmt = 99999999: Return True
            
            For i As Integer = 0 To ps->itemCnt - 1
                If ps->items(i).isTab Then
                    Dim tv As ValueT Ptr = evaluate(ps->items(i).expr)
                    Dim colTarget As Integer = Int(tv->numVal)
                    If colTarget < 1 Then colTarget = 1
                    Print #ff, Tab(colTarget);
                    
                Elseif ps->items(i).isSpc Then
                    Dim sv As ValueT Ptr = evaluate(ps->items(i).expr)
                    Dim nSpc As Integer = Int(sv->numVal)
                    If nSpc > 0 Then Print #ff, Space(nSpc);
                    
                Elseif ps->items(i).isColor Then
                    ' Las directivas COLOR(...) se ignoran en salida a archivo
                    
                Elseif ps->items(i).expr <> 0 Then
                    Dim pval As ValueT Ptr = evaluate(ps->items(i).expr)
                    If evalHasError_() Then Return True
                    If Len(fmtStr) > 0 Then
                        If pval->isNum Then
                            Print #ff, strFormat_(pval->numVal, fmtStr);
                        Else
                            Print #ff, pval->strVal;
                        End If
                        
                    Else
                        If pval->isBool Then
                            Print #ff, Iif(pval->numVal <> 0, "true", "false");
                        Elseif pval->isRational Then
                            Print #ff, rFormat_(pval->ratNum, pval->ratDen);
                        Elseif pval->isComplex Then
                            Print #ff, cFormat_(pval->numVal, pval->imagVal);
                        Elseif pval->isNum Then
                            Print #ff, Trim(Str(pval->numVal));
                        Else
                            Print #ff, pval->strVal;
                        End If
                    End If
                End If
                
                If ps->items(i).sep = 2 Then Print #ff, , ;
            Next
            If Not ps->noNewline Then Print #ff, ""
            Return False
        End If
        
        ' B) Salida estándar por consola con resaltado automático por tipo de dato
        'Dim baseFg As Integer = Iif(g_fgColor = 0 Andalso g_bgColor = 0, 7, g_fgColor)
        For i As Integer = 0 To ps->itemCnt - 1
            If ps->items(i).isTab Then
                Dim tv As ValueT Ptr = evaluate(ps->items(i).expr)
                Dim colTarget As Integer = Int(tv->numVal)
                If colTarget < 1 Then colTarget = 1
                Print Tab(colTarget);
                
            Elseif ps->items(i).isSpc Then
                Dim sv As ValueT Ptr = evaluate(ps->items(i).expr)
                Dim nSpc As Integer = Int(sv->numVal)
                If nSpc > 0 Then Print Space(nSpc);
                
            Elseif ps->items(i).isColor Then
                g_fgColor = parseColorVal_(evaluate(ps->items(i).expr))
                If ps->items(i).expr2 <> 0 Then
                    g_bgColor = parseColorVal_(evaluate(ps->items(i).expr2))
                    Color g_fgColor, g_bgColor
                Else
                    Color g_fgColor
                End If
                #Ifdef WASM_WEB
                Dim webFg As Integer = Iif(g_fgColor = 0 Andalso g_bgColor = 0, 7, g_fgColor)
                Print "<<EBS_COL:" & Trim(Str(webFg)) & ">>";
                #EndIf
                
            Elseif ps->items(i).expr <> 0 Then
                Dim pval As ValueT Ptr = evaluate(ps->items(i).expr)
                
                ' Abortar antes de imprimir si la expresión activó un error
                If evalHasError_() Then Return True
                
                ' Evitar desreferenciar un puntero nulo
                If pval = 0 Then
                    Color Iif(g_fgColor = 0, Cint(7), g_fgColor), g_bgColor
                    Print "";
                Elseif Len(fmtStr) > 0 Then
                    ' PRINT USING
                    If pval->isNum Then
                        Print strFormat_(pval->numVal, fmtStr);
                    Else
                        Print pval->strVal;
                    End If
                    
                Else
                    ' Impresión normal coloreada por tipo
                    If pval->isRational Andalso pval->ratDen <> 0 Then
                        Color 13
                        Print rFormat_(pval->ratNum, pval->ratDen);
                        
                    Elseif pval->isComplex Then
                        Color 11
                        Print cFormat_(pval->numVal, pval->imagVal);
                        
                    Elseif pval->isBool Then
                        If pval->numVal <> 0 Then
                            Color 10
                            Print "true";
                        Else
                            Color 12
                            Print "false";
                        End If
                        
                    Elseif pval->isNum Then
                        Color 14
                        Print Trim(Str(pval->numVal));
                        
                    Else
                        Color Iif(g_fgColor = 0, Cint(7), g_fgColor), g_bgColor
                        Print pval->strVal;
                    End If
                End If
                Color g_fgColor, g_bgColor  'Color 7
            End If
            
            ' Aplicar separador: ";" (nada, pegado) o "," (siguiente zona de tabulación)
            If ps->items(i).sep = 2 Then Print , ;
        Next
        
        #Ifdef WASM_WEB
        Dim webFg As Integer = Iif(g_fgColor = 0 Andalso g_bgColor = 0, 7, g_fgColor)
        Print "<<EBS_COL:" & Trim(Str(webFg)) & ">>";
        #EndIf
        
        If Not ps->noNewline Then Print
        
    Case 1 ' INPUT / LINE INPUT (teclado o fichero #n)
        Dim ins As InputStmt Ptr = Cast(InputStmt Ptr, stmt)
        
        ' A) Lectura desde fichero si se especificó canal (#n)
        If ins->fileChanExpr <> 0 Then
            Dim chan As Integer = Int(evaluate(ins->fileChanExpr)->numVal)
            Dim ff As Integer = fileGetHandle_(chan, True, False)
            If ff = 0 Then g_currStmt = 99999999: Return True
            
            If ins->isLineInput Then
                Dim ln As String = ""
                If Not Eof(ff) Then Line Input #ff, ln
                mapPut_(g_vars, ins->vars(0), ln)
                Return False
            End If
            
            For v As Integer = 0 To ins->varCnt - 1
                Dim varName As String = ins->vars(v)
                If Right(varName, 1) = "$" Then
                    Dim sVal As String = ""
                    If Not Eof(ff) Then Input #ff, sVal
                    mapPut_(g_vars, varName, sVal)
                Else
                    Dim nVal As Double = 0
                    If Not Eof(ff) Then Input #ff, nVal
                    mapPut_(g_vars, varName, Trim(Str(nVal)))
                End If
            Next
            Return False
        End If
        
        ' B) Modo automático --batch (sin bloqueo por teclado)
        If g_BatchMode Then
            For v As Integer = 0 To ins->varCnt - 1
                Dim varName As String = ins->vars(v)
                If Right(varName, 1) = "$" Then
                    mapPut_(g_vars, varName, "test")
                Else
                    mapPut_(g_vars, varName, "1")
                End If
            Next
            Return False
        End If
        
        ' C) Lectura interactiva por teclado con validación de comas (LINE INPUT o INPUT clásico)
        Do
            If Len(ins->prompt) > 0 Then Print ins->prompt;
            If ins->showQuestion Then Print "? ";
            
            Dim rawLine As String
            If ins->sameLine Then
                Line Input ; rawLine
            Else
                Line Input rawLine
            End If
            
            ' Si solo pide 1 variable de cadena, guardar la línea entera (incluyendo comas)
            If ins->varCnt = 1 Andalso Right(ins->vars(0), 1) = "$" Then
                mapPut_(g_vars, ins->vars(0), rawLine)
                Exit Do
            End If
            
            ' Separar valores por comas para múltiples variables (ej. 10, "Ana", 25)
            Dim parts(0 To 31) As String
            Dim pCnt As Integer = 0
            Dim cur As String = ""
            Dim inQuotes As Boolean = False
            
            For k As Integer = 1 To Len(rawLine)
                Dim ch As String = Mid(rawLine, k, 1)
                If ch = """" Then
                    inQuotes = Not inQuotes
                Elseif ch = "," And (Not inQuotes) Then
                    If pCnt > 30 Then  ' INPUT solo permite 32 valores
                        Print "?Too many values"
                        g_currStmt = 99999999
                        Return True
                    End If
                    parts(pCnt) = Trim(cur)
                    pCnt += 1
                    cur = ""
                Else
                    cur &= ch
                End If
            Next
            If pCnt > 31 Then  ' INPUT solo permite 32 valores
                Print "?Too many values"
                g_currStmt = 99999999
                Return True
            End If
            parts(pCnt) = Trim(cur)
            pCnt += 1
            
            If pCnt < ins->varCnt Then
                Print "?Redo from start"
            Else
                For v As Integer = 0 To ins->varCnt - 1
                    Dim varName As String = ins->vars(v)
                    If Right(varName, 1) = "$" Then
                        mapPut_(g_vars, varName, parts(v))
                    Else
                        mapPut_(g_vars, varName, Trim(Str(Val(parts(v)))))
                    End If
                Next
                Exit Do
            End If
        Loop
        
        ' BLOQUE 2: ASIGNACIÓN DE VARIABLES, ARRAYS, ESTRUCTURAS Y OPERADORES
    Case 2 ' [LET] destino = valor | destino op= valor
        Dim asmt As AssignStmt Ptr = Cast(AssignStmt Ptr, stmt)
        Dim aname As String = Trim(asmt->nombre)
        If isReservedWord(aname) Then
            Print "Cannot reassign constant or keyword: "; aname
            g_currStmt = 99999999: Return True
        End If
        
        ' A) Copia completa entre instancias de estructuras TYPE: p2 = p1
        Dim destType As String = mapGet_(g_varTypes, Lcase(aname))
        If Len(destType) > 0 Andalso asmt->indexExpr = 0 Then
            Dim rhsBase As ExprTyp Ptr = Cast(ExprTyp Ptr, asmt->expr)
            If rhsBase = 0 Orelse rhsBase->typ <> 2 Then
                Print "Runtime error: Expected variable of type "; destType; " in assignment"
                g_currStmt = 99999999: Return True
            End If
            Dim rhsVar As VarExpr Ptr = Cast(VarExpr Ptr, asmt->expr)
            Dim srcType As String = mapGet_(g_varTypes, Lcase(rhsVar->nombre))
            If srcType <> destType Then
                Print "Runtime error: Type mismatch in struct assignment ("; destType; " vs "; srcType; ")"
                g_currStmt = 99999999: Return True
            End If
            Dim tdIdx As Integer = typeFindDef_(destType)
            For f As Integer = 0 To g_typeDefs(tdIdx).fieldCnt - 1
                Dim fName As String = g_typeDefs(tdIdx).fields(f).fieldName
                mapPut_(g_vars, aname & "." & fName, mapGet_(g_vars, rhsVar->nombre & "." & fName))
            Next
            Return False
        End If
        ' Evaluar lado derecho (una única vez para evitar efectos secundarios)
        Dim aval As ValueT Ptr = evaluate(asmt->expr)
        Dim targetIsStr As Boolean = (Right(aname, 1) = "$") Orelse (mapGet_(g_strVars, Lcase(aname)) = "1")
        
        ' B) Operadores compuestos (+=, -=, *=, /=, =, ^=, &=), leer valor previo
        If Len(asmt->compoundOp) > 0 Then
            If asmt->indexExpr = 0 Then
                Dim rawCur As String = mapGet_(g_vars, aname)
                
                ' 1. Concatenación &= (o += sobre cadena)
                If asmt->compoundOp = "&=" Orelse (asmt->compoundOp = "+=" Andalso targetIsStr) Then
                    If (Not targetIsStr) Or aval->isNum Then
                        Print "Type mismatch in "; asmt->compoundOp; ": "; aname
                        g_currStmt = 99999999: Return True
                    End If
                    mapPut_(g_vars, aname, rawCur & aval->strVal)
                    Return False
                End If
                
                ' 2. Operación compuesta con números complejos
                Dim curRe As Double, curIm As Double
                Dim isCurC As Boolean = cDecode_(rawCur, curRe, curIm)
                If isCurC Or aval->isComplex Then
                    If Not isCurC Then
                        Dim tNum As Longint, tDen As Longint
                        If rDecode_(rawCur, tNum, tDen) Then
                            curRe = Iif(tDen <> 0, Cdbl(tNum) / Cdbl(tDen), 0) : curIm = 0
                        Else
                            curRe = Val(rawCur) : curIm = 0
                        End If
                    End If
                    Dim rhsRe As Double = aval->numVal
                    Dim rhsIm As Double = Iif(aval->isComplex, aval->imagVal, 0)
                    Dim resRe As Double, resIm As Double
                    Select Case asmt->compoundOp
                    Case "+=": cAdd_(curRe, curIm, rhsRe, rhsIm, resRe, resIm)
                    Case "-=": cSub_(curRe, curIm, rhsRe, rhsIm, resRe, resIm)
                    Case "*=": cMul_(curRe, curIm, rhsRe, rhsIm, resRe, resIm)
                    Case "/=": cDiv_(curRe, curIm, rhsRe, rhsIm, resRe, resIm)
                    End Select
                    mapPut_(g_vars, aname, cEncode_(resRe, resIm))
                    Return False
                End If
                
                ' 3. Operación compuesta con números racionales exactos
                Dim curN As Longint, curD As Longint
                Dim isCurR As Boolean = rDecode_(rawCur, curN, curD)
                If isCurR Or aval->isRational Then
                    If Not isCurR Then curN = Clngint(Val(rawCur)) : curD = 1
                    Dim rhsN As Longint = Iif(aval->isRational, aval->ratNum, Clngint(aval->numVal))
                    Dim rhsD As Longint = Iif(aval->isRational, aval->ratDen, 1)
                    Dim resN As Longint, resD As Longint
                    Select Case asmt->compoundOp
                    Case "+=": rAdd_(curN, curD, rhsN, rhsD, resN, resD)
                    Case "-=": rSub_(curN, curD, rhsN, rhsD, resN, resD)
                    Case "*=": rMul_(curN, curD, rhsN, rhsD, resN, resD)
                    Case "/=": rDiv_(curN, curD, rhsN, rhsD, resN, resD)
                    End Select
                    mapPut_(g_vars, aname, rEncode_(resN, resD))
                    Return False
                End If
            End If
            
            ' 4. Operación compuesta estándar sobre escalares o elementos de array
            Dim prevNum As Double = 0
            Dim prevStr As String = ""
            If asmt->indexExpr <> 0 Then
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, aname)
                If arr = 0 Then Print "Array not dimensioned: "; aname: g_currStmt = 99999999: Return True
                Dim idx1 As Integer = Int(evaluate(asmt->indexExpr)->numVal)
                Dim idx2 As Integer = Iif(arr->dims = 2 And asmt->indexExpr2 <> 0, Int(evaluate(asmt->indexExpr2)->numVal), arr->lowerBound2)
                If idx1 < arr->lowerBound Orelse idx1 > arr->upperBound Orelse (arr->dims = 2 Andalso (idx2 < arr->lowerBound2 Orelse idx2 > arr->upperBound2)) Then
                    Print "Subscript out of range: "; aname: g_currStmt = 99999999: Return True
                End If
                Dim rel1 As Integer = idx1 - arr->lowerBound
                Dim rel2 As Integer = idx2 - arr->lowerBound2
                Dim colsCount As Integer = arr->upperBound2 - arr->lowerBound2 + 1
                Dim linearIdx As Integer = Iif(arr->dims = 2, rel1 * colsCount + rel2, rel1)
                If arr->isStr Then prevStr = arr->strData[linearIdx] Else prevNum = arr->numData[linearIdx]
            Else
                If targetIsStr Then prevStr = mapGet_(g_vars, aname) Else prevNum = Val(mapGet_(g_vars, aname))
            End If
            
            ' Calcular nuevo valor según el operador compuesto (+=, -=, *=, /=, \=, ^=)
            If asmt->compoundOp = "&=" Orelse (asmt->compoundOp = "+=" Andalso targetIsStr) Then
                If (Not targetIsStr) Or aval->isNum Then
                    Print "Type mismatch in "; asmt->compoundOp; ": "; aname
                    g_currStmt = 99999999: Return True
                End If
                aval->isNum = False
                aval->strVal = prevStr & aval->strVal
            Else
                If targetIsStr Or (Not aval->isNum) Then
                    Print "Type mismatch in "; asmt->compoundOp; ": "; aname
                    g_currStmt = 99999999: Return True
                End If
                aval->isNum = True
                Select Case asmt->compoundOp
                Case "+=": aval->numVal = prevNum + aval->numVal
                Case "-=": aval->numVal = prevNum - aval->numVal
                Case "*=": aval->numVal = prevNum * aval->numVal
                Case "/=": aval->numVal = Iif(aval->numVal = 0, 0, prevNum / aval->numVal)
                Case "\=": aval->numVal = Iif(Clng(aval->numVal) = 0, 0, Clng(prevNum) \ Clng(aval->numVal))
                Case "^=": aval->numVal = prevNum ^ aval->numVal
                End Select
            End If
        End If
        
        ' C) Almacenamiento final en elemento de array o variable escalar
        If asmt->indexExpr <> 0 Then
            Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, aname)
            If arr = 0 Then
                Print "Subscripted variable not dimensioned: "; aname
                g_currStmt = 99999999: Return True
            End If
            Dim givenDims As Integer = Iif(asmt->indexExpr2 <> 0, 2, 1)
            If givenDims <> arr->dims Then
                Print "Wrong number of dimensions for array: "; aname
                g_currStmt = 99999999: Return True
            End If
            
            Dim idx1 As Integer = Int(evaluate(asmt->indexExpr)->numVal)
            Dim idx2 As Integer = Iif(arr->dims = 2, Int(evaluate(asmt->indexExpr2)->numVal), arr->lowerBound2)
            If idx1 < arr->lowerBound Orelse idx1 > arr->upperBound Orelse (arr->dims = 2 Andalso (idx2 < arr->lowerBound2 Orelse idx2 > arr->upperBound2)) Then
                Print "Subscript out of range: "; aname
                g_currStmt = 99999999: Return True
            End If
            
            Dim rel1 As Integer = idx1 - arr->lowerBound
            Dim rel2 As Integer = idx2 - arr->lowerBound2
            Dim colsCount As Integer = arr->upperBound2 - arr->lowerBound2 + 1
            Dim linearIdx As Integer = Iif(arr->dims = 2, rel1 * colsCount + rel2, rel1)
            If arr->isStr Then
                If aval->isNum Then Print "Type mismatch: "; aname: g_currStmt = 99999999: Return True
                arr->strData[linearIdx] = aval->strVal
            Else
                If Not aval->isNum Then Print "Type mismatch: "; aname: g_currStmt = 99999999: Return True
                arraySetNumElem_(arr, linearIdx, aval->numVal, encodeValueForVars_(aval), (aval->isComplex Or aval->isRational))
            End If
        Else
            If targetIsStr Then
                If aval->isNum Then
                    'Print "Type mismatch: cannot assign number to string variable "; aname
                    'g_currStmt = 99999999: Return True
                    evalError_("Type mismatch: cannot assign number to string variable " & aname)
                    Return True
                End If
                mapPut_(g_vars, aname, aval->strVal)
            Else
                
                ' Línea temporal de depuración
                If Not aval->isNum Then
                    If Left(aval->strVal, 5) = "__FN:" Then
                        mapPut_(g_vars, aname, aval->strVal)
                        Return False
                    End If
                    'Print "Type mismatch: cannot assign string to numeric variable "; aname
                    'g_currStmt = 99999999: Return True
                    evalError_("Type mismatch: cannot assign string to numeric variable " & aname)
                    Return True
                End If
                mapPut_(g_vars, aname, encodeValueForVars_(aval))
            End If
        End If
        
        ' BLOQUE 3: CONTROL DE FLUJO (GOTO, GOSUB, RETURN, IF, SELECT, BUCLES)
    Case 3 ' GOTO etiqueta | linea
        Dim lbl As String = Trim(Cast(GotoStmt Ptr, stmt)->label)
        Dim posTxt As String = mapGet_(g_lbls, lbl)
        If posTxt <> "" Then
            g_currStmt = Val(posTxt)
            Return True
        Else
            Print "Unknown label: "; lbl
        End If
        
    Case 4 ' IF condicion THEN ...
        Dim ifs As IfThenStmt Ptr = Cast(IfThenStmt Ptr, stmt)
        Dim isTrue As Boolean = evalCondition(ifs->condition)
        
        ' A) IF de una línea con sentencia directa (ej. IF X = 1 THEN PRINT "OK")
        If ifs->inlineStmt <> 0 Then
            If isTrue Then
                Return executeSingleStmt(ifs->inlineStmt)
            Elseif ifs->elseStmt <> 0 Then
                Return executeSingleStmt(ifs->elseStmt)
            End If
            Return False
        End If
        
        ' B) IF de una línea con salto a etiqueta (ej. IF X = 1 THEN ETIQUETA)
        If Len(Trim(ifs->label)) > 0 Then
            If isTrue Then
                Dim lbl As String = Trim(ifs->label)
                Dim posTxt As String = mapGet_(g_lbls, lbl)
                If posTxt <> "" Then
                    g_currStmt = Val(posTxt)
                    Return True
                Else
                    Print "Unknown label: "; lbl
                End If
            Elseif ifs->elseStmt <> 0 Then
                Return executeSingleStmt(ifs->elseStmt)
            End If
            Return False
        End If
        
        ' C) Bloque IF multilínea
        If Not isTrue Then
            If ifs->nextBranchPos >= 0 Then
                g_currStmt = ifs->nextBranchPos
                Return True
            End If
        End If
        
    Case 5 ' END
        g_currStmt = 99999999 ' Fuerza salida del bucle
        Return True
        
    Case 6 ' GOSUB etiqueta | linea
        Dim gs As GosubStmt Ptr = Cast(GosubStmt Ptr, stmt)
        gosubTop += 1
        gosubStack(gosubTop) = g_currStmt + 1
        gosubForTop(gosubTop) = forTop
        gosubLoopTop(gosubTop) = loopTop
        
        Dim posTxt As String = mapGet_(g_lbls, Trim(gs->label))
        If posTxt <> "" Then
            g_currStmt = Val(posTxt)
            Return True
        Else
            Print "Unknown label: "; gs->label
        End If
        
    Case 7 ' RETURN [expr] (en FUNCTION devuelve valor; en GOSUB retorna al llamador)
        Dim rts As ReturnStmt Ptr = Cast(ReturnStmt Ptr, stmt)
        If g_callDepth > 0 Then
            Dim curF As Integer = g_callDepth - 1
            Dim pIdx As Integer = g_callStack(curF).procIdx
            If g_procs(pIdx).isFunc Andalso rts->retExpr <> 0 Then
                Dim rv As ValueT Ptr = evaluate(rts->retExpr)
                mapPut_(g_vars, g_procs(pIdx).origName, encodeValueForVars_(rv))
            End If
            ' RETURN también sale de SUB / FUNCTION igual que EXIT SUB / EXIT FUNCTION
            g_callStack(g_callDepth - 1).exitRequested = True
            Return False
        End If
        
        If gosubTop < 0 Then
            Print "RETURN without GOSUB"
            g_currStmt = 99999999: Return True
        End If
        ' Restaurar la profundidad de bucles (por si se hace RETURN desde dentro de un FOR/WHILE/DO)
        forTop = gosubForTop(gosubTop)
        loopTop = gosubLoopTop(gosubTop)
        
        g_currStmt = gosubStack(gosubTop)
        gosubTop -= 1
        Return True
        
    Case 8 ' FOR var = inicio TO fin [STEP paso]
        Dim fs As ForStmt Ptr = Cast(ForStmt Ptr, stmt)
        Dim startVal As ValueT Ptr = evaluate(fs->fromExpr)
        Dim limitVal As ValueT Ptr = evaluate(fs->toExpr)
        
        Dim stepVal As ValueT Ptr = 0
        Dim stepValue As Double = 1  ' STEP es opcional: por defecto usar 1
        If fs->stepExpr <> 0 Then
            stepVal = evaluate(fs->stepExpr)
            stepValue = stepVal->numVal
        End If
        ' Rechazar STEP 0 para no crear un bucle infinito
        If stepValue = 0 Then
            Print "Runtime error: FOR STEP cannot be zero"
            g_currStmt = 99999999
            Return True
        End If
        
        mapPut_(g_vars, Trim(fs->nombre), Trim(Str(startVal->numVal)))
        
        forTop += 1
        forStack(forTop).isForIn = False
        forStack(forTop).nombre = fs->nombre
        forStack(forTop).limit = limitVal->numVal
        forStack(forTop).stepv = stepValue
        forStack(forTop).returnStmt = g_currStmt + 1
        
        loopTop += 1
        loopStack(loopTop).isForType = True
        loopStack(loopTop).endStmt = fs->endPos
        
    Case 9 ' NEXT [var]
        If forTop < 0 Then
            Print "NEXT without FOR"
            g_currStmt = 99999999: Return True
        End If
        
        If forStack(forTop).isForIn Then
            ' Avanzar al siguiente índice del array
            forStack(forTop).currIdx += 1
            If forStack(forTop).currIdx > Int(forStack(forTop).limit) Then
                forTop -= 1
                If loopTop >= 0 Then loopTop -= 1
            Else
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, forStack(forTop).arrName)
                Dim idx As Integer = forStack(forTop).currIdx
                Dim varName As String = Trim(forStack(forTop).nombre)
                If arr <> 0 Then
                    If arr->isStr Then
                        mapPut_(g_vars, varName, arr->strData[idx])
                    Else
                        Dim elemStr As String = Iif(arr->strData <> 0, arr->strData[idx], Trim(Str(arr->numData[idx])))
                        mapPut_(g_vars, varName, elemStr)
                    End If
                End If
                g_currStmt = forStack(forTop).returnStmt
                Return True
            End If
        Else
            ' NEXT clásico
            Dim name_ As String = Trim(forStack(forTop).nombre)
            Dim currentValue As Double = Val(mapGet_(g_vars, name_)) + forStack(forTop).stepv
            mapPut_(g_vars, name_, Trim(Str(currentValue)))
            Dim finished As Boolean = Iif(forStack(forTop).stepv > 0, currentValue > forStack(forTop).limit, currentValue < forStack(forTop).limit)
            If finished Then
                forTop -= 1
                If loopTop >= 0 Then loopTop -= 1
            Else
                g_currStmt = forStack(forTop).returnStmt
                Return True
            End If
        End If
        
    Case 10 ' WHILE condicion
        Dim ws As WhileStmt Ptr = Cast(WhileStmt Ptr, stmt)
        If Not evalCondition(ws->condition) Then
            g_currStmt = ws->wendPos + 1
            Return True
        End If
        ' Registrar WHILE activo en loopStack solo al entrar por primera vez
        If loopTop < 0 Orelse loopStack(loopTop).endStmt <> ws->wendPos Then
            loopTop += 1
            loopStack(loopTop).isForType = False
            loopStack(loopTop).endStmt = ws->wendPos
        End If
    Case 11 ' WEND
        ' Antes de volver al WHILE, comprobar si la condición sigue siendo cierta;
        ' si es falsa, desapilar loopTop y salir
        Dim wPos As Integer = Cast(WendStmt Ptr, stmt)->whilePos
        Dim ws As WhileStmt Ptr = Cast(WhileStmt Ptr, (g_stmts->stmts)[wPos])
        If evalCondition(ws->condition) Then
            g_currStmt = wPos + 1
            Return True
        Else
            If loopTop >= 0 Then loopTop -= 1
        End If
        
    Case 12 ' ELSEIF condicion THEN
        ' Si llegamos aquí ejecutando secuencialmente, es porque el IF/ELSEIF anterior fue TRUE
        Dim eis As ElseIfStmt Ptr = Cast(ElseIfStmt Ptr, stmt)
        ' Pero si saltamos aquí desde un IF/ELSEIF falso, evaluamos la condición:
        ' Para distinguir ambos casos, en el parser saltamos directamente a ELSEIF;
        ' cuando un bloque termina su cuerpo, debe saltar a endIfPos.
        ' Por tanto, si el flujo llega aquí por salto, evaluamos:
        If Not evalCondition(eis->condition) Then
            If eis->nextBranchPos >= 0 Then
                g_currStmt = eis->nextBranchPos
                Return True
            End If
        End If
    Case 13 ' ELSE
        ' Si se llega por salto desde un IF/ELSEIF falso, simplemente continúa ejecutando la siguiente línea
    Case 14 ' END IF
        ' No hace nada, sigue al siguiente statement
        
        ' BLOQUE 4: PANTALLA, SISTEMA, ARRAYS Y COLECCIONES
    Case 61 ' CLEAR (reinicia variables, arrays, diccionarios y ficheros)
        mapDelete_(g_vars)         : g_vars = mapNew_()
        mapDelete_(g_arrayAliases) : g_arrayAliases = mapNew_()
        mapDelete_(g_varTypes)     : g_varTypes = mapNew_()
        mapDelete_(g_strVars)      : g_strVars = mapNew_()
        arrayListDelete_(g_arrays) : g_arrays = arrayListNew_()
        dictListDelete_(g_dicts)   : g_dicts = dictListNew_()
        fileCloseAll_()
        
    Case 62 ' CLS
        ' envuelvo la llamada a Cls comprobando antes si la salida estándar apunta a una consola real (_isatty)
        If Not g_BatchMode Then Cls
        
    Case 17 ' INVERSE
        If Not g_BatchMode Then Color 0, 7
    Case 18 ' NORMAL
        If Not g_BatchMode Then Color 7, 0
        
    Case 19 ' SLEEP / WAIT / PAUSE [milisegundos]
        Dim ss As SleepStmt Ptr = Cast(SleepStmt Ptr, stmt)
        If ss->expr = 0 Then
            If Not g_BatchMode Then Sleep
        Else
            Dim msVal As ValueT Ptr = evaluate(ss->expr)
            If msVal->numVal > 0 Andalso Not g_BatchMode Then
                Sleep Int(msVal->numVal), 1
            End If
        End If
        
    Case 20 ' DIM arr(...) [= { ... }]
        Dim ds As DimStmt Ptr = Cast(DimStmt Ptr, stmt)
        For i As Integer = 0 To ds->declCnt - 1
            Dim arrName As String = ds->decls(i).nombre
            Dim initCount As Integer = ds->decls(i).initCnt
            
            Dim lb1 As Integer = Iif(ds->decls(i).lowExpr <> 0, Int(evaluate(ds->decls(i).lowExpr)->numVal), 0)
            
            ' Caso array 2D
            If ds->decls(i).sizeExpr2 <> 0 Then
                Dim ub1 As Integer = Int(evaluate(ds->decls(i).sizeExpr)->numVal)
                Dim lb2 As Integer = Iif(ds->decls(i).lowExpr2 <> 0, Int(evaluate(ds->decls(i).lowExpr2)->numVal), 0)
                Dim ub2 As Integer = Int(evaluate(ds->decls(i).sizeExpr2)->numVal)
                If Not arrayCreate_(g_arrays, arrName, 2, lb1, ub1, lb2, ub2) Then
                    g_currStmt = 99999999: Return True
                End If
                Continue For
            End If
            
            ' Caso array 1D (tamaño explícito o deducido por {})
            Dim ub1 As Integer
            If ds->decls(i).sizeExpr = 0 Then
                ub1 = initCount - 1   ' Si initCount = 0 -> ub1 = -1 (lista vacía)
            Else
                ub1 = Int(evaluate(ds->decls(i).sizeExpr)->numVal)
                If initCount > ub1 + 1 Then
                    Print "Too many initializer values for array: "; arrName
                    g_currStmt = 99999999: Return True
                End If
            End If
            
            If Not arrayCreate_(g_arrays, arrName, 1, lb1, ub1, 0, 0) Then
                g_currStmt = 99999999: Return True
            End If
            
            ' Rellenar los elementos iniciales si se proporcionaron
            If initCount > 0 Then
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
                For k As Integer = 0 To initCount - 1
                    Dim v As ValueT Ptr = evaluate(ds->decls(i).initExprs(k))
                    If arr->isStr Then
                        If v->isNum Then
                            Print "Type mismatch in DIM initializer for "; arrName
                            g_currStmt = 99999999: Return True
                        End If
                        arr->strData[k] = v->strVal
                    Else
                        If Not v->isNum Then
                            Print "Type mismatch in DIM initializer for "; arrName
                            g_currStmt = 99999999: Return True
                        End If
                        arraySetNumElem_(arr, k, v->numVal, encodeValueForVars_(v), (v->isComplex Or v->isRational))
                    End If
                Next
            End If
        Next
        
    Case 21 ' ERASE
        Dim es As EraseStmt Ptr = Cast(EraseStmt Ptr, stmt)
        For i As Integer = 0 To es->nameCnt - 1
            arrayErase_(g_arrays, es->names(i))
        Next
        
    Case 22 ' SWAP a, b
        Dim sw As SwapStmt Ptr = Cast(SwapStmt Ptr, stmt)
        Dim lName As String = sw->leftName
        Dim rName As String = sw->rightName
        Dim lIsStr As Boolean = (Right(lName, 1) = "$") Orelse (mapGet_(g_strVars, Lcase(lName)) = "1")
        Dim rIsStr As Boolean = (Right(rName, 1) = "$") Orelse (mapGet_(g_strVars, Lcase(rName)) = "1")
        If lIsStr <> rIsStr Then
            Print "Type mismatch in SWAP: "; lName; ", "; rName
            g_currStmt = 99999999: Return True
        End If
        
        ' Comprobar si se están intercambiando dos arrays completos: SWAP arr1, arr2
        Dim lArr As ArrayItemT Ptr = Iif(sw->leftIdxExpr = 0, arrayFind_(g_arrays, lName), 0)
        Dim rArr As ArrayItemT Ptr = Iif(sw->rightIdxExpr = 0, arrayFind_(g_arrays, rName), 0)
        If lArr <> 0 Orelse rArr <> 0 Then
            If lArr = 0 Orelse rArr = 0 Then
                Print "Cannot SWAP whole array with scalar variable"
                g_currStmt = 99999999: Return True
            End If
            ' Intercambiar contenido y dimensiones de ambos arrays
            Swap lArr->upperBound, rArr->upperBound
            Swap lArr->numData, rArr->numData
            Swap lArr->strData, rArr->strData
            Return False
        End If
        
        ' Caso general: intercambio entre variables escalares y/o elementos array(i)
        If lIsStr Then
            Dim valL As String, valR As String
            Dim arrL As ArrayItemT Ptr = 0, arrR As ArrayItemT Ptr = 0
            Dim idxL As Integer = 0, idxR As Integer = 0
            If sw->leftIdxExpr <> 0 Then
                arrL = arrayFind_(g_arrays, lName)
                idxL = Int(evaluate(sw->leftIdxExpr)->numVal)
                If arrL = 0 Or idxL < 0 Or idxL > arrL->upperBound Then
                    Print "Subscript out of range in SWAP: "; lName: g_currStmt = 99999999: Return True
                End If
                valL = arrL->strData[idxL]
            Else
                valL = mapGet_(g_vars, lName)
            End If
            
            If sw->rightIdxExpr <> 0 Then
                arrR = arrayFind_(g_arrays, rName)
                idxR = Int(evaluate(sw->rightIdxExpr)->numVal)
                If arrR = 0 Or idxR < 0 Or idxR > arrR->upperBound Then
                    Print "Subscript out of range in SWAP: "; rName: g_currStmt = 99999999: Return True
                End If
                valR = arrR->strData[idxR]
            Else
                valR = mapGet_(g_vars, rName)
            End If
            
            If arrL <> 0 Then arrL->strData[idxL] = valR Else mapPut_(g_vars, lName, valR)
            If arrR <> 0 Then arrR->strData[idxR] = valL Else mapPut_(g_vars, rName, valL)
        Else
            Dim valL As Double, valR As Double
            Dim arrL As ArrayItemT Ptr = 0, arrR As ArrayItemT Ptr = 0
            Dim idxL As Integer = 0, idxR As Integer = 0
            
            If sw->leftIdxExpr <> 0 Then
                arrL = arrayFind_(g_arrays, lName)
                idxL = Int(evaluate(sw->leftIdxExpr)->numVal)
                If arrL = 0 Or idxL < 0 Or idxL > arrL->upperBound Then
                    Print "Subscript out of range in SWAP: "; lName: g_currStmt = 99999999: Return True
                End If
                valL = arrL->numData[idxL]
            Else
                valL = Val(mapGet_(g_vars, lName))
            End If
            
            If sw->rightIdxExpr <> 0 Then
                arrR = arrayFind_(g_arrays, rName)
                idxR = Int(evaluate(sw->rightIdxExpr)->numVal)
                If arrR = 0 Or idxR < 0 Or idxR > arrR->upperBound Then
                    Print "Subscript out of range in SWAP: "; rName: g_currStmt = 99999999: Return True
                End If
                valR = arrR->numData[idxR]
            Else
                valR = Val(mapGet_(g_vars, rName))
            End If
            
            If arrL <> 0 Then arrL->numData[idxL] = valR Else mapPut_(g_vars, lName, Trim(Str(valR)))
            If arrR <> 0 Then arrR->numData[idxR] = valL Else mapPut_(g_vars, rName, Trim(Str(valL)))
        End If
        
    Case 23 ' FOR item IN array()
        Dim firstRel As Integer = 0   ' índice relativo interno
        Dim fis As ForInStmt Ptr = Cast(ForInStmt Ptr, stmt)
        Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, fis->arrName)
        If arr = 0 Then
            Print "Array not dimensioned in FOR IN: "; fis->arrName
            g_currStmt = 99999999: Return True
        End If
        
        If arr->dims <> 1 Then
            Print "FOR IN only supports 1D arrays: "; fis->arrName
            g_currStmt = 99999999: Return True
        End If
        
        Dim varIsStr As Boolean = (Right(Trim(fis->varName), 1) = "$")
        If varIsStr <> arr->isStr Then
            Print "Type mismatch in FOR IN: "; fis->varName; " and "; fis->arrName
            g_currStmt = 99999999: Return True
        End If
        
        ' Si la lista está vacía (upperBound < 0), saltar directamente después del NEXT
        If arr->upperBound < arr->lowerBound Then g_currStmt = fis->endPos + 1: Return True       
        ' Asignar el primer elemento (offset 0 en strData/numData, que corresponde a lowerBound)
        If arr->isStr Then
            mapPut_(g_vars, Trim(fis->varName), arr->strData[firstRel])
        Else
            Dim firstStr As String = Iif(arr->strData <> 0, _
            arr->strData[firstRel], Trim(Str(arr->numData[firstRel])))
            mapPut_(g_vars, Trim(fis->varName), firstStr)
        End If
        
        forTop += 1
        forStack(forTop).isForIn = True
        forStack(forTop).nombre = fis->varName
        forStack(forTop).arrName = fis->arrName
        forStack(forTop).currIdx = 0
        forStack(forTop).limit = arr->upperBound - arr->lowerBound ' Total de elementos - 1
        forStack(forTop).returnStmt = g_currStmt + 1
        
        loopTop += 1
        loopStack(loopTop).isForType = True
        loopStack(loopTop).endStmt = fis->endPos
        
    Case 24 ' BREAK [n]
        Dim bs As BreakStmt Ptr = Cast(BreakStmt Ptr, stmt)
        Dim levels As Integer = 1
        If bs->levelsExpr <> 0 Then
            levels = Int(evaluate(bs->levelsExpr)->numVal)
        End If
        If levels < 1 Then
            Print "Invalid BREAK level: "; levels
            g_currStmt = 99999999: Return True
        End If
        If levels > loopTop + 1 Then
            Print "BREAK "; levels; " exceeds active loop depth ("; loopTop + 1; ")"
            g_currStmt = 99999999: Return True
        End If
        
        Dim targetEndStmt As Integer = -1
        For k As Integer = 1 To levels
            targetEndStmt = loopStack(loopTop).endStmt
            If loopStack(loopTop).isForType Andalso forTop >= 0 Then forTop -= 1
            loopTop -= 1
        Next
        
        g_currStmt = targetEndStmt + 1
        Return True
        
    Case 25 ' MultiStmt (sentencias encadenadas con ":")
        Dim ms As MultiStmt Ptr = Cast(MultiStmt Ptr, stmt)
        For i As Integer = 0 To ms->stmtCnt - 1
            If ms->stmts(i) <> 0 Then
                ' Si alguna sentencia hace GOTO, GOSUB, RETURN, BREAK o END, detener la secuencia y saltar:
                If executeSingleStmt(ms->stmts(i)) Then Return True 
            End If
        Next
        
    Case 26 ' CONTINUE / CYCLE [n]
        /' Cómo funciona continue/cycle: 
        ' Si estás en el bucle más interno (levels = 1), simplemente salta a 
        ' loopStack(loopTop).endStmt (el NEXT o WEND correspondiente), que se 
        ' encarga automáticamente de incrementar el contador y evaluar la 
        ' siguiente vuelta. Si indicas levels > 1 (ej. continue 2), desapila 
        ' los bucles interiores y salta al NEXT/WEND del bucle exterio
        '/
        Dim cs As ContinueStmt Ptr = Cast(ContinueStmt Ptr, stmt)
        Dim levels As Integer = Iif(cs->levelsExpr <> 0, Int(evaluate(cs->levelsExpr)->numVal), 1)
        If levels < 1 Then Print "Invalid CONTINUE level: "; levels: g_currStmt = 99999999: Return True
        If levels > loopTop + 1 Then 
            Print "CONTINUE "; levels; " exceeds active loop depth ("; loopTop + 1; ")"
            g_currStmt = 99999999: Return True
        End If       
        ' Desapilar los (levels - 1) bucles internos que se abandonan
        For k As Integer = 1 To levels - 1
            If loopStack(loopTop).isForType Andalso forTop >= 0 Then forTop -= 1
            loopTop -= 1
        Next
        ' Saltar directamente al NEXT o WEND del bucle destino
        g_currStmt = loopStack(loopTop).endStmt
        Return True
        
    Case 27 ' ALERT msg$
        Dim als As AlertStmt Ptr = Cast(AlertStmt Ptr, stmt)
        Dim msgVal As ValueT Ptr = evaluate(als->expr)
        Dim msgTxt As String = Iif(msgVal->isNum, Trim(Str(msgVal->numVal)), msgVal->strVal)
        If Not g_BatchMode Then
            Beep
            Print
            Color 7, 4: Print " [!] ALERTA: " & msgTxt & " "
            Color 7, 0: Print " (Pulsa una tecla para continuar...)"
            Sleep
        Else
            Print "[ALERTA] " & msgTxt
        End If
        
    Case 28 ' DO [WHILE/UNTIL cond]
        Dim dStmt As DoStmt Ptr = Cast(DoStmt Ptr, stmt)
        Dim alreadyOnStack As Boolean = (loopTop >= 0 Andalso (Not loopStack(loopTop).isForType) Andalso loopStack(loopTop).endStmt = dStmt->loopPos)
        Dim condOk As Boolean = True
        If dStmt->condType = 1 Then
            condOk = evalCondition(dStmt->condition)
        Elseif dStmt->condType = 2 Then
            condOk = Not evalCondition(dStmt->condition)
        End If
        If Not condOk Then
            If alreadyOnStack Then loopTop -= 1
            'g_currStmt = dStmt->loopPos
            g_currStmt = dStmt->loopPos + 1
            Return True ''
        Else
            If Not alreadyOnStack Then
                loopTop += 1
                loopStack(loopTop).isForType = False
                loopStack(loopTop).endStmt = dStmt->loopPos
            End If
        End If
        
    Case 29 ' LOOP [WHILE/UNTIL cond]
        Dim lStmt As LoopStmt Ptr = Cast(LoopStmt Ptr, stmt)
        'Dim dPos As Integer = lStmt->doPos
        'Dim ds As DoStmt Ptr = Cast(DoStmt Ptr, (g_stmts->stmts)[dPos])
        Dim keepLooping As Boolean = True
        ' 1. Comprobar condición al final (LOOP WHILE / LOOP UNTIL)
        If lStmt->condType = 1 Then 
            keepLooping = evalCondition(lStmt->condition)
        Elseif lStmt->condType = 2 Then 
            keepLooping = Not evalCondition(lStmt->condition)
        End If
        ' 2. Comprobar también condición al inicio si la tenía (DO WHILE / DO UNTIL)
        'If keepLooping Andalso ds->condType = 1 Then keepLooping = evalCondition(ds->condition)
        'If keepLooping Andalso ds->condType = 2 Then keepLooping = Not evalCondition(ds->condition)
        If keepLooping Then
            g_currStmt = lStmt->doPos
            Return True
        Else
            If loopTop >= 0 Then loopTop -= 1
        End If
        
    Case 30 ' REDIM [PRESERVE]
        Dim rs As RedimStmt Ptr = Cast(RedimStmt Ptr, stmt)
        Dim ub1 As Integer = Int(evaluate(rs->sizeExpr1)->numVal)
        Dim dims As Integer = Iif(rs->sizeExpr2 <> 0, 2, 1)
        Dim ub2 As Integer = Iif(dims = 2, Int(evaluate(rs->sizeExpr2)->numVal), 0)
        If Not arrayRedim_(g_arrays, rs->nombre, rs->preserva, dims, ub1, ub2) Then
            g_currStmt = 99999999: Return True
        End If
        
    Case 31 To 35 ' PUSH, POP, INSERT, DELETE, SORT, REVERSE
        Dim ls As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, ls->arrName)
        If arr = 0 Then
            Print "Array not found: "; ls->arrName
            g_currStmt = 99999999: Return True
        End If
        If ls->opMode <> 4 And ls->opMode <> 8 And arr->dims <> 1 Then
            Print "Operation only supports 1D arrays: "; ls->arrName
            g_currStmt = 99999999: Return True
        End If
        
        Select Case ls->opMode
        Case 0 ' PUSH / APPEND
            Dim v As ValueT Ptr = evaluate(ls->arg1Expr)
            If arr->isStr = v->isNum Then Print "Type mismatch in PUSH": g_currStmt = 99999999: Return True
            arrayInsertAt_(arr, arr->upperBound + 1, v->numVal, v->strVal, Iif(v->isComplex Or v->isRational, encodeValueForVars_(v), ""))
            
        Case 1 ' POP [var]
            Dim lastIdx As Integer = arr->upperBound - arr->lowerBound
            If lastIdx < 0 Then
                Print "Cannot POP from empty array: "; ls->arrName
                g_currStmt = 99999999: Return True
            End If
            If Len(ls->targetVar) > 0 Then
                If arr->isStr Then
                    mapPut_(g_vars, ls->targetVar, arr->strData[lastIdx])
                Else
                    Dim elemStr As String = Iif(arr->strData <> 0, arr->strData[lastIdx], Trim(Str(arr->numData[lastIdx])))
                    mapPut_(g_vars, ls->targetVar, elemStr)
                End If
            End If
            arrayDeleteAt_(arr, arr->upperBound)
            
        Case 2 ' INSERT array, idx, val
            Dim idx As Integer = Int(evaluate(ls->arg1Expr)->numVal)
            Dim v As ValueT Ptr = evaluate(ls->arg2Expr)
            If idx < 0 Or idx > arr->upperBound + 1 Then Print "Subscript out of range in INSERT": g_currStmt = 99999999: Return True
            If arr->isStr = v->isNum Then Print "Type mismatch in INSERT": g_currStmt = 99999999: Return True
            arrayInsertAt_(arr, idx, v->numVal, v->strVal, Iif(v->isComplex Or v->isRational, encodeValueForVars_(v), ""))
            
        Case 3 ' DELETE array, idx
            Dim idx As Integer = Int(evaluate(ls->arg1Expr)->numVal)
            If idx < 0 Or idx > arr->upperBound Then Print "Subscript out of range in DELETE": g_currStmt = 99999999: Return True
            arrayDeleteAt_(arr, idx)
            
        Case 4 ' SORT [array[()], inicio, fin [, columna]]
            ' Ordena los elementos de mayor a menor (requiere que los elementos sean comparables y altera su orden original)
            If arr->upperBound < arr->lowerBound Then Exit Select ' Array vacío: no hacer nada
            
            Dim startIdx As Integer = arr->lowerBound
            Dim endIdx As Integer = arr->upperBound
            Dim sortCol As Integer = arr->lowerBound2
            Dim descending As Boolean = False
            
            If ls->hasRange Then
                startIdx = Int(evaluate(ls->arg1Expr)->numVal)
                endIdx = Int(evaluate(ls->arg2Expr)->numVal)
                If ls->arg3Expr <> 0 Then sortCol = Int(evaluate(ls->arg3Expr)->numVal)
                ' Si inicio > fin (ej. sort a(), 50, 1), invertir rango y activar orden descendente
                If startIdx > endIdx Then descending = True: Swap startIdx, endIdx
            End If
            
            ' Validar rangos
            If startIdx < arr->lowerBound Or endIdx > arr->upperBound Then
                Print "Subscript out of range in SORT: "; ls->arrName
                g_currStmt = 99999999: Return True
            End If
            If arr->dims = 2 Andalso (sortCol < arr->lowerBound2 Orelse sortCol > arr->upperBound2) Then
                Print "Column out of range in SORT: "; ls->arrName
                g_currStmt = 99999999: Return True
            End If
            
            Dim cols As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
            Dim relSortCol As Integer = sortCol - arr->lowerBound2
            
            ' Ordenación burbuja sobre el rango [startIdx .. endIdx]
            For i As Integer = startIdx To endIdx - 1
                For j As Integer = startIdx To endIdx - (i - startIdx) - 1
                    Dim relJ As Integer = j - arr->lowerBound
                    Dim idxA As Integer = relJ * cols + relSortCol
                    Dim idxB As Integer = (relJ + 1) * cols + relSortCol
                    Dim mustSwap As Boolean = False
                    If arr->isStr Then
                        If descending Then
                            mustSwap = (arr->strData[idxA] > arr->strData[idxB])
                        Else
                            mustSwap = (arr->strData[idxA] < arr->strData[idxB])
                        End If
                    Else
                        If descending Then
                            mustSwap = (arr->numData[idxA] > arr->numData[idxB])
                        Else
                            mustSwap = (arr->numData[idxA] < arr->numData[idxB])
                        End If
                    End If
                    ' Intercambiar elemento (1D) o fila completa (2D)
                    If mustSwap Then
                        For c As Integer = 0 To cols - 1
                            Dim cellA As Integer = relJ * cols + c
                            Dim cellB As Integer = (relJ + 1) * cols + c
                            If arr->isStr Then Swap arr->strData[cellA], arr->strData[cellB] Else Swap arr->numData[cellA], arr->numData[cellB]
                        Next
                    End If
                Next
            Next
            
        Case 5 ' REVERSE lista
            '  invierte el orden posicional actual de la lista sin ordenar la lista
            Dim i As Integer = 0, j As Integer = arr->upperBound
            While i < j
                If arr->isStr Then Swap arr->strData[i], arr->strData[j] Else Swap arr->numData[i], arr->numData[j]
                i += 1: j -= 1
            Wend
            
        Case 6 ' UNSHIFT lista, valor (inserta al inicio)
            Dim v As ValueT Ptr = evaluate(ls->arg1Expr)
            If arr->isStr = v->isNum Then Print "Type mismatch in UNSHIFT": g_currStmt = 99999999: Return True
            arrayInsertAt_(arr, arr->lowerBound, v->numVal, v->strVal, Iif(v->isComplex Or v->isRational, encodeValueForVars_(v), ""))
            
        Case 7 ' SHIFT lista [, var] (extrae del inicio)
            Dim cntElems As Integer = arr->upperBound - arr->lowerBound + 1
            If cntElems <= 0 Then
                Print "Cannot SHIFT from empty array: "; ls->arrName
                g_currStmt = 99999999: Return True
            End If
            If Len(ls->targetVar) > 0 Then
                If arr->isStr Then
                    mapPut_(g_vars, ls->targetVar, arr->strData[0])
                Else
                    Dim elemStr As String = Iif(arr->strData <> 0, arr->strData[0], Trim(Str(arr->numData[0])))
                    mapPut_(g_vars, ls->targetVar, elemStr)
                End If
            End If
            arrayDeleteAt_(arr, arr->lowerBound)
            
        Case 8 ' UNIQUE origen(), destino()
            If Not arrayUnique_(g_arrays, ls->arrName, ls->targetVar) Then
                g_currStmt = 99999999: Return True
            End If
            
        Case 9 ' MAP origen(), fn, destino()
            Dim fnVal As ValueT Ptr = evaluate(ls->arg1Expr)
            Dim tot As Integer = arr->upperBound - arr->lowerBound + 1
            If tot <= 0 Then
                arrayCreate_(g_arrays, ls->targetVar, 1, 0, -1)
                Exit Select
            End If
            If Not arrayCreate_(g_arrays, ls->targetVar, 1, 0, tot - 1) Then g_currStmt = 99999999: Return True
            Dim dstArr As ArrayItemT Ptr = arrayFind_(g_arrays, ls->targetVar)
            For k As Integer = 0 To tot - 1
                Dim elemV As ValueT
                elemV.isNum = Not arr->isStr
                If arr->isStr Then
                    elemV.strVal = arr->strData[k]
                Else
                    elemV.numVal = arr->numData[k]
                    If arr->strData <> 0 Then
                        If rDecode_(arr->strData[k], elemV.ratNum, elemV.ratDen) Then elemV.isRational = True
                        If cDecode_(arr->strData[k], elemV.numVal, elemV.imagVal) Then elemV.isComplex = True
                    End If
                End If
                Dim oneArg(0 To 0) As ValueT Ptr = { @elemV }
                Dim outV As ValueT Ptr = evalFuncRef_(fnVal->strVal, @oneArg(0), 1)
                If outV <> 0 Then
                    If dstArr->isStr Then
                        dstArr->strData[k] = Iif(outV->isNum, encodeValueForVars_(outV), outV->strVal)
                    Else
                        arraySetNumElem_(dstArr, k, outV->numVal, encodeValueForVars_(outV), (outV->isComplex Or outV->isRational))
                    End If
                    outV->strVal = ""
                    Deallocate(outV)
                End If
            Next
            
        Case 10 ' FILTER origen(), pred_fn, destino()
            Dim fnVal As ValueT Ptr = evaluate(ls->arg1Expr)
            Dim tot As Integer = arr->upperBound - arr->lowerBound + 1
            arrayCreate_(g_arrays, ls->targetVar, 1, 0, -1)
            Dim dstArr As ArrayItemT Ptr = arrayFind_(g_arrays, ls->targetVar)
            For k As Integer = 0 To tot - 1
                Dim elemV As ValueT
                elemV.isNum = Not arr->isStr
                If arr->isStr Then
                    elemV.strVal = arr->strData[k]
                Else
                    elemV.numVal = arr->numData[k]
                    If arr->strData <> 0 Then
                        If rDecode_(arr->strData[k], elemV.ratNum, elemV.ratDen) Then elemV.isRational = True
                        If cDecode_(arr->strData[k], elemV.numVal, elemV.imagVal) Then elemV.isComplex = True
                    End If
                End If
                Dim oneArg(0 To 0) As ValueT Ptr = { @elemV }
                Dim keepV As ValueT Ptr = evalFuncRef_(fnVal->strVal, @oneArg(0), 1)
                Dim keepIt As Boolean = (keepV <> 0 Andalso keepV->isNum Andalso keepV->numVal <> 0)
                If keepV <> 0 Then
                    keepV->strVal = ""
                    Deallocate(keepV)
                End If
                
                If keepIt Then
                    If dstArr->isStr Then
                        arrayInsertAt_(dstArr, dstArr->upperBound + 1, 0, elemV.strVal)
                    Else
                        arrayInsertAt_(dstArr, dstArr->upperBound + 1, elemV.numVal, "", Iif(elemV.isComplex Or elemV.isRational, encodeValueForVars_(@elemV), ""))
                    End If
                End If
            Next
            
        End Select
        
    Case 36 ' INC / DEC
        Dim ids As IncDecStmt Ptr = Cast(IncDecStmt Ptr, stmt)
        Dim delta As Double = Iif(ids->stepExpr <> 0, evaluate(ids->stepExpr)->numVal, 1)
        If ids->isDec Then delta = -delta
        If ids->idxExpr1 <> 0 Then
            Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, ids->varName)
            If arr = 0 Or arr->isStr Then Print "Invalid array in INC/DEC": g_currStmt = 99999999: Return True
            Dim idx1 As Integer = Int(evaluate(ids->idxExpr1)->numVal)
            Dim idx2 As Integer = Iif(arr->dims = 2 And ids->idxExpr2 <> 0, Int(evaluate(ids->idxExpr2)->numVal), arr->lowerBound2)
            If idx1 < arr->lowerBound Orelse idx1 > arr->upperBound Orelse (arr->dims = 2 Andalso (idx2 < arr->lowerBound2 Orelse idx2 > arr->upperBound2)) Then
                Print "Subscript out of range in INC/DEC: "; ids->varName: g_currStmt = 99999999: Return True
            End If
            Dim rel1 As Integer = idx1 - arr->lowerBound
            Dim rel2 As Integer = idx2 - arr->lowerBound2
            Dim colsCount As Integer = arr->upperBound2 - arr->lowerBound2 + 1
            arr->numData[Iif(arr->dims = 2, rel1 * colsCount + rel2, rel1)] += delta
        Else
            Dim targetIsStr As Boolean = (Right(ids->varName, 1) = "$") Orelse (mapGet_(g_strVars, Lcase(ids->varName)) = "1")
            If targetIsStr Then Print "Type mismatch in INC/DEC": g_currStmt = 99999999: Return True
            Dim curVal As Double = Val(mapGet_(g_vars, ids->varName))
            mapPut_(g_vars, ids->varName, Trim(Str(curVal + delta)))
        End If
        
    Case 37 ' SPLIT texto$, sep$, destino$()
        Dim sps As SplitStmt Ptr = Cast(SplitStmt Ptr, stmt)
        Dim txtVal As ValueT Ptr = evaluate(sps->strExpr)
        Dim sepVal As ValueT Ptr = evaluate(sps->sepExpr)
        If txtVal->isNum Or sepVal->isNum Then
            Print "Type mismatch: SPLIT expects string arguments"
            g_currStmt = 99999999: Return True
        End If
        If Not strSplit_(txtVal->strVal, sepVal->strVal, sps->arrName) Then
            g_currStmt = 99999999: Return True
        End If
        
    Case 38 ' STOP (interrupción de depuración)
        Color 12: Print "Break (STOP) at statement "; g_currStmt
        Color 7
        g_currStmt = 99999999: Return True
        
    Case 39 ' SYSTEM [codigo]
        Dim sysStmt As SleepStmt Ptr = Cast(SleepStmt Ptr, stmt)
        Dim exitCode As Integer = 0
        If sysStmt->expr <> 0 Then exitCode = Int(evaluate(sysStmt->expr)->numVal)
        freeStmtList_(g_stmts)  ' liberar memoria antes de salir
        fileCloseAll_()
        End exitCode
        
    Case 40 ' LOCATE fila, col / AT(fila, col) con base 1
        Dim locStmt As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        Dim rowPos As Integer = Int(evaluate(locStmt->arg1Expr)->numVal)
        Dim colPos As Integer = Int(evaluate(locStmt->arg2Expr)->numVal)
        If rowPos < 1 Then rowPos = 1
        If colPos < 1 Then colPos = 1
        Locate rowPos, colPos
        
    Case 41 ' COLOR fg [, bg]
        Dim colStmt As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        g_fgColor = parseColorVal_(evaluate(colStmt->arg1Expr))
        If colStmt->arg2Expr <> 0 Then
            g_bgColor = parseColorVal_(evaluate(colStmt->arg2Expr))
            Color g_fgColor, g_bgColor
        Else
            Color g_fgColor
        End If
        #Ifdef WASM_WEB
        Dim webFg As Integer = Iif(g_fgColor = 0 Andalso g_bgColor = 0, 7, g_fgColor)
        Print "<<EBS_COL:" & Trim(Str(webFg)) & ">>";
        #EndIf
        
        
    Case 42 ' BEEP / BELL
        #Ifdef WASM_WEB
        Dim jsBeep As String = "if(window.ebsPlayTone) window.ebsPlayTone(800, 180);"
        emscripten_run_script(Strptr(jsBeep))
        #Else
        Beep
        #EndIf
        
    Case 43 ' SOUND freq_hz, dur_ms
        Dim sndStmt As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        soundExecTone_(Int(evaluate(sndStmt->arg1Expr)->numVal), Int(evaluate(sndStmt->arg2Expr)->numVal))
        
    Case 44 ' SELECT CASE expr
        Dim selS As SelectStmt Ptr = Cast(SelectStmt Ptr, stmt)
        Dim tv As ValueT Ptr = evaluate(selS->testExpr)
        selExecTop += 1
        selActiveVal(selExecTop) = *tv
        selMatched(selExecTop) = False
        g_currStmt = selS->firstCasePos
        Return True
        
    Case 45 ' CASE ...
        Dim cs As CaseStmt Ptr = Cast(CaseStmt Ptr, stmt)
        If selExecTop < 0 Then
            Print "CASE without SELECT CASE"
            g_currStmt = 99999999: Return True
        End If
        ' Si ya se ejecutó una rama CASE anterior de este mismo SELECT, saltar al END SELECT
        If selMatched(selExecTop) Then g_currStmt = cs->endSelectPos: Return True
        
        Dim isMatch As Boolean = False
        If cs->isElse Then
            isMatch = True
        Else
            Dim target As ValueT = selActiveVal(selExecTop)
            For k As Integer = 0 To cs->itemCnt - 1
                Dim itmTyp As Integer = cs->items(k).itemTyp
                Dim v1 As ValueT Ptr = evaluate(cs->items(k).expr1)
                If itmTyp = 0 Then
                    ' Valor exacto: CASE 1, 2, 3 o CASE "a", "b"
                    If target.isNum And v1->isNum Then
                        If target.numVal = v1->numVal Then isMatch = True
                    Elseif (Not target.isNum) And (Not v1->isNum) Then
                        If target.strVal = v1->strVal Then isMatch = True
                    End If
                Elseif itmTyp = 1 Then
                    ' Rango inclusivo: CASE 10 TO 20 o CASE "a" TO "m"
                    Dim v2 As ValueT Ptr = evaluate(cs->items(k).expr2)
                    If target.isNum And v1->isNum And v2->isNum Then
                        If target.numVal >= v1->numVal And target.numVal <= v2->numVal Then isMatch = True
                    Elseif (Not target.isNum) And (Not v1->isNum) And (Not v2->isNum) Then
                        If target.strVal >= v1->strVal And target.strVal <= v2->strVal Then isMatch = True
                    End If
                Elseif itmTyp = 2 Then
                    ' Comparación relacional: CASE IS < 0, CASE IS >= 90
                    Dim op As String = cs->items(k).relOp
                    If target.isNum And v1->isNum Then
                        Select Case op
                        Case "="  : isMatch = (target.numVal = v1->numVal)
                        Case "<>" : isMatch = (target.numVal <> v1->numVal)
                        Case "<"  : isMatch = (target.numVal < v1->numVal)
                        Case "<=" : isMatch = (target.numVal <= v1->numVal)
                        Case ">"  : isMatch = (target.numVal > v1->numVal)
                        Case ">=" : isMatch = (target.numVal >= v1->numVal)
                        End Select
                    Elseif (Not target.isNum) And (Not v1->isNum) Then
                        Select Case op
                        Case "="  : isMatch = (target.strVal = v1->strVal)
                        Case "<>" : isMatch = (target.strVal <> v1->strVal)
                        Case "<"  : isMatch = (target.strVal < v1->strVal)
                        Case "<=" : isMatch = (target.strVal <= v1->strVal)
                        Case ">"  : isMatch = (target.strVal > v1->strVal)
                        Case ">=" : isMatch = (target.strVal >= v1->strVal)
                        End Select
                    End If
                End If
                If isMatch Then Exit For
            Next
        End If
        
        If isMatch Then
            selMatched(selExecTop) = True
            ' Continúa ejecutando la siguiente sentencia (dentro de este CASE)
        Else
            g_currStmt = cs->nextCasePos
            Return True
        End If
        
    Case 46 ' END SELECT
        If selExecTop >= 0 Then selExecTop -= 1
        
    Case 47 ' PLAYSOUND archivo[, modo]
        Dim pwStmt As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        Dim sndPath As String = evaluate(pwStmt->arg1Expr)->strVal
        Dim modeStr As String = Iif(pwStmt->arg2Expr <> 0, evaluate(pwStmt->arg2Expr)->strVal, "")
        soundPlayFile_(sndPath, modeStr)
        
    Case 64 ' PLAY cadena_mml$ [, "async" | "sync"]
        Dim plStmt As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        Dim mmlStr As String = evaluate(plStmt->arg1Expr)->strVal
        Dim plMode As String = Iif(plStmt->arg2Expr <> 0, evaluate(plStmt->arg2Expr)->strVal, "")
        soundPlayMml_(mmlStr, plMode)
        
    Case 48 ' MAT PRINT M [, formato$]
        Dim mps As MatPrintStmt Ptr = Cast(MatPrintStmt Ptr, stmt)
        Dim fmtStr As String = Iif(mps->fmtExpr <> 0, evaluate(mps->fmtExpr)->strVal, "")
        mxPrint_(mps->arrName, fmtStr)
        
    Case 49 ' DICT / DSET / DDEL / DCLEAR / DKEYS
        Dim ds As DictStmt Ptr = Cast(DictStmt Ptr, stmt)
        Select Case ds->mode
        Case 0 ' DICT d
            dictCreate_(g_dicts, ds->dictName)
        Case 1 ' DSET d, clave$, valor
            Dim d As DictItemT Ptr = dictFind_(g_dicts, ds->dictName)
            If d = 0 Then
                Print "Dictionary not defined in DSET: "; ds->dictName
                g_currStmt = 99999999: Return True
            End If
            Dim kStr As String = evaluate(ds->keyExpr)->strVal
            Dim vPtr As ValueT Ptr = evaluate(ds->valExpr)
            mapPut_(d->mapPtr, kStr, encodeValueForVars_(vPtr))
        Case 2 ' DDEL d, clave$
            dictDelKey_(g_dicts, ds->dictName, evaluate(ds->keyExpr)->strVal)
        Case 3 ' DCLEAR d
            dictClear_(g_dicts, ds->dictName)
        Case 4 ' DKEYS d, arr$()
            If Not dictKeysToArray_(g_dicts, ds->dictName, ds->arrName) Then
                g_currStmt = 99999999: Return True
            End If
        Case 5 ' DVALS d, arr()  |  DVALS$ d, arr$()
            If Not dictValsToArray_(g_dicts, ds->dictName, ds->arrName) Then
                g_currStmt = 99999999: Return True
            End If
        Case 6 ' DMERGE dst, src
            If Not dictMerge_(g_dicts, ds->dictName, ds->arrName) Then
                g_currStmt = 99999999: Return True
            End If
        End Select
        
    Case 50 ' OPEN archivo$ FOR modo AS #n
        Dim ops As OpenStmt Ptr = Cast(OpenStmt Ptr, stmt)
        Dim pathStr As String = evaluate(ops->pathExpr)->strVal
        Dim chan As Integer = Int(evaluate(ops->chanExpr)->numVal)
        If Not fileOpen_(pathStr, ops->modeStr, chan) Then
            g_currStmt = 99999999: Return True
        End If
        
    Case 51 ' CLOSE [#n ...]
        Dim clsS As CloseStmt Ptr = Cast(CloseStmt Ptr, stmt)
        If clsS->chanCnt = 0 Then
            fileCloseAll_()
        Else
            For i As Integer = 0 To clsS->chanCnt - 1
                If clsS->chanExprs(i) <> 0 Then
                    fileClose_(Int(evaluate(clsS->chanExprs(i))->numVal))
                End If
            Next
        End If
        
    Case 52 ' SEEK / KILL / NAME
        Dim fop As FileOpStmt Ptr = Cast(FileOpStmt Ptr, stmt)
        Select Case fop->mode
        Case 0 ' SEEK #n, pos
            Dim chan As Integer = Int(evaluate(fop->expr1)->numVal)
            Dim posVal As Longint = Clngint(evaluate(fop->expr2)->numVal)
            If Not fileSeek_(chan, posVal) Then g_currStmt = 99999999: Return True
        Case 1 ' KILL archivo$
            Dim pStr As String = evaluate(fop->expr1)->strVal
            If Not fileKill_(pStr) Then g_currStmt = 99999999: Return True
        Case 2 ' NAME viejo$ AS nuevo$
            Dim oldS As String = evaluate(fop->expr1)->strVal
            Dim newS As String = evaluate(fop->expr2)->strVal
            If Not fileRename_(oldS, newS) Then g_currStmt = 99999999: Return True
        End Select
        
    Case 53 ' Mutación directa de subcadenas: LEFT(a,n)=..., MID(a,p[,n])=..., RIGHT(a,n)=...
        Dim sas As SubstrAssignStmt Ptr = Cast(SubstrAssignStmt Ptr, stmt)
        Dim curStr As String = mapGet_(g_vars, sas->varName)
        Dim replStr As String = evaluate(sas->valExpr)->strVal
        Dim p1 As Integer = Int(evaluate(sas->arg1Expr)->numVal)
        
        Select Case sas->funcMode
        Case 1 ' LEFT$
            If p1 > 0 Andalso Len(curStr) > 0 Then
                Dim nChars As Integer = p1
                If nChars > Len(curStr) Then nChars = Len(curStr)
                If nChars > Len(replStr) Then nChars = Len(replStr)
                Mid(curStr, 1, nChars) = Left(replStr, nChars)
                mapPut_(g_vars, sas->varName, curStr)
            End If
        Case 2 ' MID$
            If p1 >= 1 Andalso p1 <= Len(curStr) Andalso Len(replStr) > 0 Then
                If sas->arg2Expr <> 0 Then
                    Dim maxLen As Integer = Int(evaluate(sas->arg2Expr)->numVal)
                    If maxLen > 0 Then Mid(curStr, p1, maxLen) = replStr
                Else
                    Mid(curStr, p1) = replStr
                End If
                mapPut_(g_vars, sas->varName, curStr)
            End If
        Case 3 ' RIGHT$
            If p1 > 0 Andalso Len(curStr) > 0 Then
                Dim nChars As Integer = p1
                If nChars > Len(curStr) Then nChars = Len(curStr)
                If nChars > Len(replStr) Then nChars = Len(replStr)
                Mid(curStr, Len(curStr) - nChars + 1, nChars) = Left(replStr, nChars)
                mapPut_(g_vars, sas->varName, curStr)
            End If
        End Select
        
        ' BLOQUE 5: DATOS ESTÁTICOS (DATA/READ/RESTORE), TYPE Y SUB/FUNCTION
    Case 54 ' READ var1, var2, arr(i)...
        Dim rs As ReadStmt Ptr = Cast(ReadStmt Ptr, stmt)
        For i As Integer = 0 To rs->varCnt - 1
            If g_dataPtr >= g_dataCnt Then
                Print "Runtime error: Out of DATA"
                g_currStmt = 99999999: Return True
            End If
            
            Dim dItem As DataItemT = g_dataItems(g_dataPtr)
            g_dataPtr += 1
            
            ' Codificar el valor según su tipo en el mismo formato que usa g_vars
            Dim encodedVal As String = ""
            If dItem.isBool Then
                encodedVal = Iif(dItem.numVal <> 0, "true", "false")
            Elseif dItem.isRational Then
                encodedVal = rEncode_(dItem.ratNum, dItem.ratDen)
            Elseif dItem.isComplex Then
                encodedVal = cEncode_(dItem.numVal, dItem.imagVal)
            Elseif dItem.isNum Then
                encodedVal = Trim(Str(dItem.numVal))
            Else
                encodedVal = dItem.strVal
            End If
            
            If rs->idx1Exprs(i) <> 0 Then
                ' Asignar a elemento de array 1D o 2D mediante arrayFind_
                Dim arrItem As ArrayItemT Ptr = arrayFind_(g_arrays, rs->vars(i))
                If arrItem = 0 Then
                    Print "Runtime error: Undefined array in READ: "; rs->vars(i)
                    g_currStmt = 99999999: Return True
                End If
                
                Dim i1 As Integer = Int(evaluate(rs->idx1Exprs(i))->numVal)
                Dim flatIdx As Integer = -1
                
                If rs->idx2Exprs(i) <> 0 Then
                    If arrItem->dims < 2 Then
                        Print "Runtime error: Array is not 2D in READ: "; rs->vars(i)
                        g_currStmt = 99999999: Return True
                    End If
                    Dim i2 As Integer = Int(evaluate(rs->idx2Exprs(i))->numVal)
                    If i1 < arrItem->lowerBound Or i1 > arrItem->upperBound Or i2 < arrItem->lowerBound2 Or i2 > arrItem->upperBound2 Then
                        Print "Runtime error: Subscript out of range in READ: "; rs->vars(i)
                        g_currStmt = 99999999: Return True
                    End If
                    Dim cols As Integer = arrItem->upperBound2 - arrItem->lowerBound2 + 1
                    flatIdx = (i1 - arrItem->lowerBound) * cols + (i2 - arrItem->lowerBound2)
                Else
                    If i1 < arrItem->lowerBound Or i1 > arrItem->upperBound Then
                        Print "Runtime error: Subscript out of range in READ: "; rs->vars(i)
                        g_currStmt = 99999999: Return True
                    End If
                    flatIdx = i1 - arrItem->lowerBound
                End If
                
                If arrItem->isStr Then
                    arrItem->strData[flatIdx] = encodedVal
                Else
                    arrItem->numData[flatIdx] = dItem.numVal
                    If arrItem->strData <> 0 Then arrItem->strData[flatIdx] = encodedVal
                End If
            Else
                mapPut_(g_vars, rs->vars(i), encodedVal)
            End If
        Next
        
    Case 55 ' RESTORE [etiqueta | linea]
        Dim rts As RestoreStmt Ptr = Cast(RestoreStmt Ptr, stmt)
        If Len(rts->targetLabel) = 0 Then
            g_dataPtr = 0
        Else
            Dim idxStr As String = mapGet_(g_dataLabels, rts->targetLabel)
            If Len(idxStr) > 0 Then
                g_dataPtr = Val(idxStr)
            Else
                Print "Runtime error: Undefined DATA label in RESTORE: "; rts->targetLabel
                g_currStmt = 99999999: Return True
            End If
        End If
        
    Case 56 ' NOP / DATA / Definición de TYPE o SUB/FUNCTION (procesados en parseo)
        
    Case 57 ' DIM var AS TipoPrimitivo | UserType | DIM arr(...) AS UserType
        Dim dts As DimTypeStmt Ptr = Cast(DimTypeStmt Ptr, stmt)
        If Left(dts->typeName, 7) = "__prim_" Then
            Dim pType As String = Mid(dts->typeName, 8)
            If dts->isArray Then
                Dim lb1 As Integer = Iif(dts->lbExpr <> 0, Int(evaluate(dts->lbExpr)->numVal), 0)
                Dim ub1 As Integer = Iif(dts->ubExpr <> 0, Int(evaluate(dts->ubExpr)->numVal), -1)
                Dim dims As Integer = Iif(dts->ubExpr2 <> 0, 2, 1)
                Dim lb2 As Integer = Iif(dts->lbExpr2 <> 0, Int(evaluate(dts->lbExpr2)->numVal), 0)
                Dim ub2 As Integer = Iif(dts->ubExpr2 <> 0, Int(evaluate(dts->ubExpr2)->numVal), 0)
                arrayCreate_(g_arrays, dts->varName, dims, lb1, ub1, lb2, ub2)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, dts->varName)
                Dim defCode As String = Iif(pType = "complex", cEncode_(0, 0), rEncode_(0, 1))
                If arr <> 0 Andalso ub1 >= lb1 Then
                    Dim d1 As Integer = ub1 - lb1 + 1
                    Dim d2 As Integer = Iif(dims = 2, ub2 - lb2 + 1, 1)
                    For k As Integer = 0 To d1 * d2 - 1
                        arraySetNumElem_(arr, k, 0, defCode, True)
                    Next
                End If
                Return False
            End If
            
            If pType = "string" Then
                mapPut_(g_strVars, Lcase(dts->varName), "1")
                mapPut_(g_vars, dts->varName, "")
            Else
                mapPut_(g_vars, dts->varName, "0")
            End If
            Return False
        End If
        
        Dim tdIdx As Integer = typeFindDef_(dts->typeName)
        If tdIdx < 0 Then
            Print "Runtime error: Unknown TYPE: "; dts->typeName
            g_currStmt = 99999999: Return True
        End If
        mapPut_(g_varTypes, Lcase(dts->varName), dts->typeName)
        
        If dts->isArray Then
            Dim lb As Integer = Iif(dts->lbExpr <> 0, Int(evaluate(dts->lbExpr)->numVal), 0)
            Dim ub As Integer = Int(evaluate(dts->ubExpr)->numVal)
            For f As Integer = 0 To g_typeDefs(tdIdx).fieldCnt - 1
                Dim fFullName As String = dts->varName & "." & g_typeDefs(tdIdx).fields(f).fieldName
                arrayCreate_(g_arrays, fFullName, 1, lb, ub)
            Next
        Else
            For f As Integer = 0 To g_typeDefs(tdIdx).fieldCnt - 1
                Dim fFullName As String = dts->varName & "." & g_typeDefs(tdIdx).fields(f).fieldName
                mapPut_(g_vars, fFullName, g_typeDefs(tdIdx).fields(f).defaultVal)
            Next
        End If
        
    Case 58 ' CallSubStmt: invocar SUB definida por el usuario con un número variable de argumentos
        ' Evalúa los argumentos, crea copias seguras y las pasa a callUserProc_().
        Dim css As CallSubStmt Ptr = Cast(CallSubStmt Ptr, stmt)
        Dim pIdx As Integer = procFind_(css->procName)
        If pIdx < 0 Then
            Print "Runtime error: Undefined SUB: "; css->procName
            g_currStmt = 99999999
            Return True
        End If
        Dim nArgs As Integer = css->argCnt
        ' Callocate(0) puede devolver 0; reservamos al menos una entrada.
        Dim argSlots As Integer = Iif(nArgs > 0, nArgs, 1)
        ' Búfer dinámico de punteros a ValueT
        Dim evaluatedArgs As ValueT Ptr Ptr = Callocate(argSlots * Sizeof(ValueT Ptr))
        ''If evaluatedArgs = 0 Then evalError_("Out of memory saving variable frame"): Exit Function
        If evaluatedArgs = 0 Then
            Print "Runtime error: Out of memory in SUB call"
            g_currStmt = 99999999
            Return True
        End If
        For a As Integer = 0 To nArgs - 1
            Dim tmpV As ValueT Ptr = evaluate(css->args(a))
            ' New ValueT inicializa correctamente los miembros String.
            Dim copyV As ValueT Ptr = New ValueT
            If tmpV <> 0 Then
                ' Copia completa y segura de la estructura,
                ' incluido strVal As String.
                *copyV = *tmpV
            Else
                copyV->isNum = True
                copyV->numVal = 0
            End If
            evaluatedArgs[a] = copyV
        Next
        ' callUserProc_ devuelve un ValueT creado con Callocate.
        ' Aunque sea una SUB y no usemos el retorno, hay que liberarlo.
        Dim procResult As ValueT Ptr = callUserProc_(pIdx, evaluatedArgs, nArgs)
        If procResult <> 0 Then Deallocate(procResult)
        ' Liberar cada objeto ValueT creado con New
        For a As Integer = 0 To nArgs - 1
            If evaluatedArgs[a] <> 0 Then Delete evaluatedArgs[a]
        Next
        ' Liberar el búfer dinámico de punteros
        Deallocate(evaluatedArgs)
        
    Case 59 ' LocalStmt: declarar variables locales aisladas dentro de SUB/FUNCTION
        Dim lcs As LocalStmt Ptr = Cast(LocalStmt Ptr, stmt)
        If g_callDepth <= 0 Then
            Print "Runtime error: LOCAL can only be used inside SUB or FUNCTION"
            g_currStmt = 99999999: Return True
        End If
        Dim curFrame As Integer = g_callDepth - 1
        For v As Integer = 0 To lcs->varCnt - 1
            Dim vN As String = lcs->vars(v)
            Dim initV As String = Iif(Right(vN, 1) = "$", "", "0")
            frameSaveAndSetVar_(curFrame, vN, initV)
        Next
        
    Case 60 ' ExitProcStmt: EXIT SUB / EXIT FUNCTION
        If g_callDepth <= 0 Then
            Print "Runtime error: EXIT SUB/FUNCTION outside procedure"
            g_currStmt = 99999999: Return True
        End If
        g_callStack(g_callDepth - 1).exitRequested = True
        
    Case 63 ' PUT #n, [pos], dato  |  GET #n, [pos], var
        Dim pgs As PutGetStmt Ptr = Cast(PutGetStmt Ptr, stmt)
        Dim chan As Integer = Int(evaluate(pgs->chanExpr)->numVal)
        Dim posVal As Longint = Iif(pgs->posExpr <> 0, Clngint(evaluate(pgs->posExpr)->numVal), 0)
        If pgs->posExpr <> 0 Andalso posVal < 1 Then
            Print "Illegal file position in PUT/GET (must be >= 1): "; posVal
            g_currStmt = 99999999: Return True
        End If
        
        If pgs->isWholeArr Then
            Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, pgs->targetName)
            If arr = 0 Then
                Print "Array not dimensioned in PUT/GET: "; pgs->targetName
                g_currStmt = 99999999: Return True
            End If
            Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
            Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
            Dim totalElems As Integer = d1 * d2
            For k As Integer = 0 To totalElems - 1
                Dim curP As Longint = Iif(k = 0, posVal, 0)
                If pgs->isGet Then
                    If arr->isStr Then
                        If Not fileGetStr_(chan, curP, arr->strData[k]) Then g_currStmt = 99999999: Return True
                    Else
                        If Not fileGetNum_(chan, curP, arr->numData[k]) Then g_currStmt = 99999999: Return True
                    End If
                Else
                    If arr->isStr Then
                        If Not filePutStr_(chan, curP, arr->strData[k]) Then g_currStmt = 99999999: Return True
                    Else
                        If Not filePutNum_(chan, curP, arr->numData[k]) Then g_currStmt = 99999999: Return True
                    End If
                End If
            Next
        Elseif pgs->isGet Then
            If pgs->idx1Expr <> 0 Then
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, pgs->targetName)
                If arr = 0 Then Print "Array not dimensioned in GET #: "; pgs->targetName: g_currStmt = 99999999: Return True
                Dim i1 As Integer = Int(evaluate(pgs->idx1Expr)->numVal)
                Dim i2 As Integer = Iif(arr->dims = 2 Andalso pgs->idx2Expr <> 0, Int(evaluate(pgs->idx2Expr)->numVal), arr->lowerBound2)
                If i1 < arr->lowerBound Or i1 > arr->upperBound Or (arr->dims = 2 And (i2 < arr->lowerBound2 Or i2 > arr->upperBound2)) Then
                    Print "Subscript out of range in GET #: "; pgs->targetName: g_currStmt = 99999999: Return True
                End If
                Dim cols As Integer = arr->upperBound2 - arr->lowerBound2 + 1
                Dim fIdx As Integer = Iif(arr->dims = 2, (i1 - arr->lowerBound) * cols + (i2 - arr->lowerBound2), i1 - arr->lowerBound)
                If arr->isStr Then
                    If Not fileGetStr_(chan, posVal, arr->strData[fIdx]) Then g_currStmt = 99999999: Return True
                Else
                    If Not fileGetNum_(chan, posVal, arr->numData[fIdx]) Then g_currStmt = 99999999: Return True
                End If
            Else
                Dim targetIsStr As Boolean = (Right(pgs->targetName, 1) = "$") Orelse (mapGet_(g_strVars, Lcase(pgs->targetName)) = "1")
                If targetIsStr Then
                    Dim sBuf As String = mapGet_(g_vars, pgs->targetName)
                    If Not fileGetStr_(chan, posVal, sBuf) Then g_currStmt = 99999999: Return True
                    mapPut_(g_vars, pgs->targetName, sBuf)
                Else
                    Dim dVal As Double = 0
                    If Not fileGetNum_(chan, posVal, dVal) Then g_currStmt = 99999999: Return True
                    mapPut_(g_vars, pgs->targetName, Trim(Str(dVal)))
                End If
            End If
        Else
            Dim vOut As ValueT Ptr = evaluate(pgs->valExpr)
            If vOut->isNum Then
                If Not filePutNum_(chan, posVal, vOut->numVal) Then g_currStmt = 99999999: Return True
            Else
                If Not filePutStr_(chan, posVal, vOut->strVal) Then g_currStmt = 99999999: Return True
            End If
        End If
        
    Case 65 ' SHELL comando$
        Dim shStmt As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        Dim cmdStr As String = evaluate(shStmt->arg1Expr)->strVal
        sysShellExec_(cmdStr)
        
    Case 66 ' ENVIRON "CLAVE=VALOR"
        Dim envStmt As ListOpStmt Ptr = Cast(ListOpStmt Ptr, stmt)
        Dim envPair As String = evaluate(envStmt->arg1Expr)->strVal
        sysEnvironSet_(envPair)
        
        
        
        
    End Select
    
    Return False
End Function

' executeStmts: Bucle principal de ejecución secuencial sobre el AST del programa
Sub executeStmts(sl As StmtListT Ptr)
    g_stmts = sl
    g_currStmt = 0
    forTop = -1: loopTop = -1: gosubTop = -1
    
    While g_currStmt < sl->cnt
        Dim currIdx As Integer = g_currStmt
        Dim stmt As Any Ptr = (sl->stmts)[currIdx]
        If stmt = 0 Then g_currStmt += 1: Continue While
        ' Si la sentencia siguiente es ELSEIF o ELSE y acabamos de terminar el 
        ' cuerpo de un bloque IF/ELSEIF verdadero, debemos saltar hasta END IF:
        Dim jumped As Boolean = executeSingleStmt(stmt)
        ' Un error de ejecución registrado por evalError_ aborta el programa
        If evalHasError_() Then Exit While
        If Not jumped Then
            g_currStmt += 1
            ' Si al avanzar caemos sobre ELSEIF o ELSE tras ejecutar la rama anterior, saltar a END IF
            If g_currStmt >= 0 Andalso g_currStmt < sl->cnt Then
                Dim nextSt As StmtTyp Ptr = Cast(StmtTyp Ptr, (sl->stmts)[g_currStmt])
                If nextSt <> 0 Then
                    If nextSt->typ = 12 And Cast(ElseIfStmt Ptr, nextSt)->endIfPos >= 0 Then
                        g_currStmt = Cast(ElseIfStmt Ptr, nextSt)->endIfPos
                    Elseif nextSt->typ = 13 And Cast(ElseStmt Ptr, nextSt)->endIfPos >= 0 Then
                        g_currStmt = Cast(ElseStmt Ptr, nextSt)->endIfPos
                    End If
                End If
            End If
        End If
    Wend
End Sub

' interpret_: Orquesta el ciclo completo (Tokenizar -> Parsear -> Evaluar DATA
' -> Ejecutar AST -> Liberar memoria y cerrar canales abiertos).
Sub interpret_(source As String)
    g_fgColor = 7 : g_bgColor = 0 : Color 7, 0
    Dim displayFile As String = Trim(Command(1))
    #Ifdef WASM_WEB
    If Len(displayFile) = 0 Then displayFile = "programa.ebs"
    #EndIf
    Randomize Timer
    
    Dim tokens As TokenListT Ptr = tokenize_(source)
    g_vars = mapNew_()
    g_arrayAliases = mapNew_()
    g_lbls = mapNew_()
    g_varTypes = mapNew_()
    g_strVars = mapNew_()
    g_arrays = arrayListNew_()
    g_dicts = dictListNew_()
    fileInitAll_()
    
    Dim stmts As StmtListT Ptr = parser(tokens)
    If g_parseError = 0 Then
        ' Evaluar constantes de bloques DATA una vez listo el entorno de ejecución
        For di As Integer = 0 To g_dataExprCnt - 1
            If g_dataExprs(di) <> 0 Then
                Dim valPtr As ValueT Ptr = evaluate(g_dataExprs(di))
                dataAddValue_(valPtr)
                freeExpr_(g_dataExprs(di))
                g_dataExprs(di) = 0
            End If
        Next
        executeStmts(stmts)
    Else
        ' Liberar expresiones DATA si se abortó por error de sintaxis
        For di As Integer = 0 To g_dataExprCnt - 1
            If g_dataExprs(di) <> 0 Then
                freeExpr_(g_dataExprs(di))
                g_dataExprs(di) = 0
            End If
        Next
        ' No se ejecuta si hubo errores de sintácticos
        setWebColor_(12): Print "Execution aborted due to "; g_parseError; " syntax error(s)."
        setWebColor_(7)
    End If
    
    ' Liberación completa de recursos
    freeStmtList_(stmts)
    freeTokenList_(tokens)
    mapDelete_(g_vars)
    mapDelete_(g_arrayAliases)
    mapDelete_(g_lbls)
    mapDelete_(g_varTypes)
    mapDelete_(g_strVars)
    arrayListDelete_(g_arrays)
    dictListDelete_(g_dicts)
    fileCloseAll_()
End Sub

' main: Punto de entrada CLI / WebAssembly. Procesa flags (--batch), 
' resuelve directivas IMPORT recursivas y lanza el intérprete.
Sub main()
    Dim scriptPath As String = ""
    Dim outputExe As String = ""
    Dim bindMode As Boolean = False
    Dim argc As Integer = 1
    
    Do While Len(Command(argc)) > 0
        Dim As String arg = Trim(Command(argc))
        If Lcase(arg) = "--batch" Or Lcase(arg) = "-b" Then
            g_BatchMode = True
        Elseif Lcase(arg) = "--bind" Then
            bindMode = True
        Elseif Left(arg, 1) <> "-" Then
            If Len(scriptPath) = 0 Then
                scriptPath = arg
            Elseif bindMode Andalso Len(outputExe) = 0 Then
                outputExe = arg
            End If
        End If
        argc += 1
    Loop
    
    ' 1. Comprobar si este ejecutable lleva un programa incrustado (Standalone)
    Dim rawSource As String = LoadEmbeddedCode()
    Dim isEmbedded As Boolean = (Len(rawSource) > 0)
    
    If isEmbedded Then
        ' En modo standalone, Command(1), Command(2)... son directamente los argumentos del usuario
        g_ScriptArgc = 0
        Dim As Integer idx = 1
        Do While Len(Command(idx)) > 0 Andalso g_ScriptArgc < 64
            g_ScriptArgc += 1
            g_ScriptArgv(g_ScriptArgc) = Command(idx)
            idx += 1
        Loop
        
        ' En un ejecutable standalone no mostramos el banner del intérprete por defecto
        g_BatchMode = True
        interpret_(rawSource)
        Exit Sub
    End If
    
    ' 2. Modo --bind: generar un ejecutable standalone a partir de scriptPath
    If bindMode Then
        If Len(scriptPath) = 0 Then
            Color 11: Print "Usage: esBASIC --bind <script.ebs> [output_exe]"
            Exit Sub
        End If
        
        Dim srcToBind As String = readFile_(scriptPath)
        If Len(srcToBind) = 0 Then
            setWebColor_(12): Print "Could not read file: "; scriptPath
            Exit Sub
        End If
        
        ' Usamos tu propia función preprocessIncludes_ para resolver todos los IMPORT
        Dim includedFiles(0 To 127) As String
        includedFiles(0) = Lcase(scriptPath)
        Dim incCount As Integer = 1
        Dim baseDir As String = getDirPath_(scriptPath)
        Dim fullBundledSource As String = preprocessIncludes_(srcToBind, baseDir, includedFiles(), incCount)
        
        ' Si no se indicó nombre de salida, generarlo automáticamente
        If Len(outputExe) = 0 Then
            Dim As Integer dotPos = Instrrev(scriptPath, ".")
            If dotPos > 0 Then outputExe = Left(scriptPath, dotPos - 1) Else outputExe = scriptPath
            #If Defined(__fb_win32__) Or Defined(__fb_dos__)
            outputExe &= ".exe"
            #EndIf
        End If
        
        CreateStandaloneExe(fullBundledSource, outputExe)
        Exit Sub
    End If
    
    ' 3. Flujo normal de ejecución de scripts
    #Ifdef WASM_WEB
    If Len(scriptPath) = 0 Then scriptPath = "programa.ebs"
    #EndIf
    
    If Len(scriptPath) = 0 Then
        Color 11: Print "Usage: esBASIC [--batch] [--bind] <script> [output]"
        Print "Where <script> is a relative path to a .ebs script to run."
        Exit Sub
    End If
    
    rawSource = readFile_(scriptPath)
    If Len(rawSource) = 0 Then
        #Ifndef WASM_WEB
        setWebColor_(12): Print "Could not read file: "; scriptPath
        #EndIf
        Exit Sub
    End If
    
    ' Mostrar banner solo si NO estamos en modo --batch
    If Not g_BatchMode Then
        setWebColor_(11): Print "es>BASIC v" & APP_VERSION
        'Print "Small. Simple. Educational."
        Print "Educative & Scientific BASIC"
        setWebColor_(3): Print !"\nLoading "; Chr(34); scriptPath; Chr(34); !"...\n"
        setWebColor_(7)
    End If
    
    Dim includedFiles(0 To 127) As String
    includedFiles(0) = Lcase(scriptPath)
    Dim incCount As Integer = 1
    Dim baseDir As String = getDirPath_(scriptPath)
    Dim fullSource As String = preprocessIncludes_(rawSource, baseDir, includedFiles(), incCount)
    
    ' Capturar argumentos del usuario que van después del nombre del script .ebs
    g_ScriptArgc = 0
    Dim As Boolean scriptFound = False
    Dim As Integer idx = 1
    Do While Len(Command(idx)) > 0 Andalso g_ScriptArgc < 64
        Dim As String tok = Command(idx)
        If Not scriptFound Then
            ' Ignoramos flags del intérprete (--batch / -b) hasta encontrar el .ebs
            If Lcase(tok) <> "--batch" Andalso Lcase(tok) <> "-b" Andalso Left(tok, 1) <> "-" Then
                scriptFound = True
            End If
        Else
            g_ScriptArgc += 1
            g_ScriptArgv(g_ScriptArgc) = tok
        End If
        idx += 1
    Loop
    
    interpret_(fullSource)
    
    If Not g_BatchMode Then
        If g_parseError = 0 Then setWebColor_(10): Print !"\nExecution complete."
        setWebColor_(7)
    End If
End Sub

main()
'
#Ifndef __EMSCRIPTEN__
If Len(Command(1)) > 0 Andalso Not g_BatchMode Then
    #Ifdef __fb_dos__
    Sleep 150, 1 ' Ignorar el evento de soltar la tecla Enter en DOSBox
    While Inkey() <> "" : Wend
    Dim As Long k = Getkey()
    #Else
    While Inkey() <> "" : Wend
    Sleep
    #EndIf
End If
#EndIf


/' ¿Tengo arrays de arrays? Actualmente no de forma directa (a(i)(j)), pero sí tienes:
1. Arrays multidimensionales 2D (Dim m(filas, cols)): Cubren matrices y tablas rectangulares (m(i, j)).
2. Arrays irregulares (jagged arrays) mediante split / join$ o diccionarios (DICT): Puedes guardar filas serializadas en un array 1D de cadenas (fila$(0) = "10,20,30", fila$(1) = "40,50") o en un diccionario usando claves compuestas (dset d, "0:1", 20), aunque el acceso sintáctico a(i)(j) nativo no existe aún en el parser.
'/
/'
En tu código BASIC (Type con Double): Si colocas los campos As Double al principio de cada Type (VALUET, COMPLEXEXPR, RATIONALEXPR, NUMBEREXPR, FORSTATET, DATAITEMT), o añades Field = 4 (Type VALUET Field = 4), el tamaño será idéntico en todas las arquitecturas (x86, ARM, PowerPC y m68k).
'/
/' Resumen de todo lo conseguido hasta es>BASIC v0.8.1:
'• Núcleo estructurado y clásico: GOTO, GOSUB/RETURN, IF/ELSEIF/ELSE/END IF, 
'  FOR/NEXT, FOR...IN, WHILE/WEND, DO/LOOP, SELECT CASE, BREAK/CONTINUE multinivel,
'  DATA/READ/RESTORE, TYPE ... END TYPE (con copia completa de registros y arrays 
'  de estructuras) y SUB/FUNCTION con ámbito LOCAL y recursividad.
'• Tipos avanzados y matemáticas: Booleanos, enteros/flotantes, racionales exactos
'  (1/3r), complejos (3+4i), matrices y álgebra lineal (LU, QR, INV, SOLVE, DET, 
'  MAT PRINT), listas dinámicas y diccionarios (DICT).
'• Multiplataforma real: Windows (32/64 bits), Linux (x86_64/ARM), 
'  FreeBSD/OpenBSD/NetBSD, Haiku, macOS, MS-DOS/FreeDOS y WebAssembly (WASM)
'  en el navegador.
'/

'1. Manejo estructurado de errores (TRY / CATCH / ON ERROR GOTO)
'2. Serialización nativa JSON (JSONPARSE / JSONSTR$)
'3. Expresiones regulares (REGEX / MATCH) (escritas en FreeBASIC puro sin depender de librerías C externas)
'4. Tortuga gráfica (Turtle Graphics)
'5. Acceso a bases de datos SQLite (DBOPEN, DBEXEC, DBQUERY, DBROW, DBCOL$)
' ampliación futura (como módulos opcionales de SQLite o sockets de red)
'6. Comunicaciones de red (Sockets TCP / UDP)
'7. Motor simbólico básico (DERIV$, SIMPLIFY$, EVALEXPR)
'8. Programación lógica (hechos, reglas y unificación estilo mini-Prolog)

/'

_____                _    _
|  ___| __ __ _ _ __ | | _(_) ___
| |_ | '__/ _` | '_ \| |/ / |/ _ \
|  _|| | | (_| | | | |   <| |  __/
|_|  |_|  \__,_|_| |_|_|\_\_|\___|

Frankie v1.22.4 Interactive REPL
Type 'exit' or Ctrl+D to quit, 'help' for commands.

fk> help

REPL Commands:
Exit / quit       Exit the REPL
Clear             Clear all Defined variables And functions
vars              Show all currently Defined variables
load <file.fk>    Load And Run a .fk file into This session
help              Show This message
help <Function>   Show documentation For a stdlib Or user Function

Tips:
- Expressions echo their result, And `_` holds the last result
- Arrow keys, history search (Ctrl+R), And Line editing are supported
- History Is saved To ~/.frankie_history across sessions
- Multi-Line blocks are recalled As a Single history entry
- Use 'p expr' to debug-print with type info
- All stdlib functions are available (sum, mean, regex, etc.)
- .env Is auto-loaded at startup (Access via env("KEY"))

fk>
'/

' Prepara toda la documentación actualizada de v0.9.3 (changelog.log, README.md, docs/BASIC_MANUAL.TXT, docs/MANUAL_COMPLETO.md, m64k_ppc/esBASIC.guide, esBASIC.readme y HTMLs).
' Actualiza la documentación de index.html, referencia.html, ide.html y app.js

' añadir compilación cruzada para Windows/macOS en el mismo workflow de GitHub Actions

/' Hoja de ruta para es>BASIC v0.10.0
'1. Modo Interactivo (REPL) (~60 líneas | Dificultad: Muy Baja)
'	• Qué hace: Al ejecutar esBASIC sin archivo de entrada, abre un prompt interactivo (es> ) que evalúa expresiones directamente (? 2 + 2 o sin(pi/2)), ejecuta sentencias inmediatas, mantiene el estado de variables/arrays entre líneas e incluye comandos rápidos (LIST, RUN, CLEAR, EXIT).
'	• Agiliza pruebas inmediatas de toda la v0.10.0 sin crear archivos .ebs.
'2.	Programación por Contratos / Aserciones (ASSERT)	Muy Baja
'	• Valida precondiciones e invariantes (ASSERT cond [, msg$]) y simplifica la batería de tests.
'3. Serialización Nativa JSON (JSONPARSE / JSONSTR$) (~140 líneas | Dificultad: Baja)
'	• Qué hace: Convierte cadenas JSON en diccionarios (DICT) mediante un parser recursivo ligero y serializa diccionarios o arrays de vuelta a texto JSON formateado o compacto.
'4. Ampliación de Estructuras de Datos (SET, Colas QUEUE / Pilas STACK) (~150 líneas | Dificultad: Baja)
'	• Qué hace: Añade conjuntos matemáticos sin duplicados (SETADD, SETHAS, SETDEL, SETUNION, SETINTER, SETDIFF) y colas FIFO (QPUSH, QPOP, QPEEK, QLEN), reutilizando tus mapas MapT y arrays dinámicos.
''' Esas 3 funcionan idénticas en todas las arquitecturas.

'5. Manejo Estructurado de Errores (TRY / CATCH / THROW / ERR$) (~200 líneas | Dificultad: Media)
'6. POO ligera (TYPE con métodos / SELF o THIS)	Media
'	• Extiende tus TYPE actuales vinculando SUB/FUNCTION internas y llamadas obj.metodo().
'7. Expresiones Regulares (REGEXMATCH, REGEXFIND$, REGEXREPLACE$) (~300 líneas | Dificultad: Media)

'8. Gráficos 2D Básicos (SCREEN, PSET, LINE, CIRCLE, RECT, SAVEBMP) (~250 líneas | Dificultad: Media)
'	• Primitivas gráficas 2D con algoritmos clásicos (Bresenham para líneas y círculos, relleno sólido, paleta RGB) sobre un lienzo en memoria volcándolo a ventana (fbgfx en escritorio), <canvas> en WebAssembly o archivo .bmp en entornos sin entorno gráfico.
'9. Gráficos de Tortuga (TURTLE, FORWARD, BACK, LEFT, RIGHT, PENUP, PENDOWN) (~100 líneas | Dificultad: Baja sobre el motor 2D)
'	• Módulo educativo estilo Logo montado directamente sobre el lienzo 2D anterior.
'     Una vez tienes Line, implementar gráficos de tortuga (FD, BK, LT, RT, PENUP, PENDOWN) se reduce a mantener tres variables de estado (x, y, angulo) y usar trigonometría básica (Sin/Cos).

''' Requieren abstracciones específicas por sistema operativo (#Ifdef) para no romper los builds cruzados retro.
'10. Comunicaciones de Red (TCPOPEN, TCPSEND, TCPRECV$, UDPOPEN, HTTPGET$) (~300 líneas | Dificultad: Media-Alta)
'	• Sockets TCP/UDP sobre Winsock2 (ws2_32) en Windows y BSD Sockets (sys/socket.h) en Linux/macOS/BSD/Haiku/RPi (con stubs seguros en DOS/WASM/Amiga).
'11. Acceso a Bases de Datos SQL (SQLOPEN, SQLEXEC, SQLQUERY) (~250 líneas | Dificultad: Media-Alta)
'	• Qué hace: Integración con SQLite3 (cargada dinámicamente o enlazada en plataformas soportadas) devolviendo filas directamente como arrays de diccionarios (DICT).
'12. Interoperabilidad FFI (DLLOPEN, DLLCALL, DLLCLOSE) (~250 líneas | Dificultad: Alta)
'	• Carga dinámica de librerías compartidas (LoadLibrary en Win32, dlopen/dlsym en POSIX) para invocar funciones C externas en tiempo de ejecución.
'13. Acceso a Hardware / GPIO y Puertos Serie (SERIALOPEN, GPIOMODE, GPIOWRITE, GPIOREAD) (~200 líneas | Dificultad: Alta / Específica de plataforma)
'	• Control de pines GPIO en Raspberry Pi (/dev/gpiomem o /sys/class/gpio), acceso directo a puertos I/O (Inp/Out) en MS-DOS y comunicación serie (COMx / /dev/ttyUSBx).
'/

' Arrancamos v0.10.0 con el Punto 1: Modo Interactivo (REPL) para que al ejecutar esBASIC sin argumentos tengas consola interactiva inmediata con evaluación directa (? expr), historial de variables y comandos LIST / RUN / CLEAR
' Seguimos con la Programación por Contratos / Aserciones (ASSERT) para validar precondiciones e invariantes (ASSERT cond [, msg$]).
/'
4. Programación por Contratos y Aserciones (Enfoque Educativo)
Dado el carácter educativo y científico del lenguaje, añadir herramientas de verificación formal en tiempo de ejecución aporta mucho valor sin afectar el rendimiento si se pueden desactivar:
• Aserciones nativas (ASSERT): ASSERT x <> 0, "División por cero evitada", que detiene el programa mostrando la línea exacta y el estado de las variables si falla.
• Precondiciones y postcondiciones: Palabras clave REQUIRE (al inicio de una función) y ENSURE (antes de END FUNCTION) para validar rangos matemáticos o dimensiones de matrices automáticamente.

5. Metaprogramación ligera y evaluación dinámica
Al ser un intérprete escrito en FreeBASIC, ya tienes acceso al parser y al evaluador de expresiones en tiempo de ejecución:
• Evaluación de expresiones (EVAL): Una función eval("2 * pi * r") que compile y evalúe una cadena usando el ámbito de variables actual. Esto es sumamente útil en aplicaciones científicas para graficar funciones introducidas por el usuario o resolver ecuaciones simbólicas simples.
• Macros de texto o constantes computadas: Permitir definir alias de expresiones en tiempo de carga antes de ejecutar el programa.

6. Manejo estructurado de errores (TRY / CATCH / DEFER)
El BASIC clásico depende de ON ERROR GOTO, que rompe el flujo estructurado. Puedes modernizarlo manteniendo la simplicidad:
• Bloques TRY ... CATCH err$ ... END TRY: Captura errores en tiempo de ejecución (como matriz singular, archivo no encontrado o desbordamiento) sin abortar el programa.
• Limpieza garantizada (DEFER): Inspirado en Calibre y Go, una sentencia DEFER CLOSE #ch dentro de una subrutina asegura que los archivos o recursos se liberen automáticamente al salir de la función, sin importar por qué EXIT SUB o RETURN salga.
'/

/'
Estamos revisando el intérprete esBASIC en FreeBASIC 1.10.1 win64.

Reglas aplicadas:
- Sustituir And/Or lógicos por Andalso/Orelse para evitar warning 38.
- No usar Iif() con Callocate() ni con acceso a punteros, porque Iif evalúa ambas ramas.
- Comprobar siempre el resultado de Callocate/Reallocate.
- En expansiones, reservar con newCap, no con la capacidad antigua.
- Validar rangos antes de convertir Double a Longint/Integer.

Próximo paso: continuar con el archivo que pegues a continuación.
'/
