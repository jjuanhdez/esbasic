' e_eval.bi (Evaluador de expresiones y funciones integradas)

/'
Módulo responsable de evaluar nodos Expr del AST y devolver un ValueT Ptr:
- Literales numéricos (Double), cadenas, booleanos, racionales y complejos.
- Constantes matemáticas, físicas e IEEE 754 (pi, tau, euler, phi, sqrt2,
ln2, ln10, epsilon, c_light, g_earth, inf, nan, null).
- Operadores aritméticos, relacionales, lógicos, Bit a Bit (64-Bit), de
concatenación y especiales para racionales exactos y números complejos.
- Más de 140 funciones integradas (cadenas, matemáticas, trigonometría,
estadística, combinatoria, polinomios, teoría de números, cálculo numérico,
probabilidad continua/discreta, complejos, racionales, matrices MX*,
vectores, diccionarios, ficheros, sistema y arrays) más invocación de Function 
definidas por el usuario.
'/

#include once "e_types.bi"
#include once "e_lexer.bi"
#include once "e_arrays.bi"
#include once "e_files.bi"
#include once "e_string.bi"
#include once "e_math.bi"
#include once "e_dict.bi"
#include once "e_complx.bi"
#include once "e_matrix.bi"
#include once "e_ration.bi"

' --- Declaraciones anticipadas ---
Declare Function evalCondition(expr As Any Ptr) As Boolean
'Declare Function evalFuncRef_(fnRefStr As String, argPtrs As ValueT Ptr Ptr, argCnt As Integer) As ValueT Ptr
Declare Function evaluate(expr As Any Ptr) As ValueT Ptr

' evalCondition: Evalúa cualquier expresión en contexto booleano (IF, WHILE, DO).
' Un número distinto de 0 o una cadena no vacía se consideran True.
Function evalCondition(expr As Any Ptr) As Boolean
    Dim cond As ValueT Ptr = evaluate(expr)
    If cond->isNum Then Return (cond->numVal <> 0)
    Return (Len(cond->strVal) > 0)
End Function

Declare Sub freeExpr_(expr As Any Ptr)
' Invoca una referencia funcional ("__FN:nombre") sobre un vector de ValueT Ptr
Function evalFuncRef_(fnRefStr As String, argPtrs As ValueT Ptr Ptr, argCnt As Integer) As ValueT Ptr
    Dim fnName As String = Lcase(Trim(fnRefStr))
    If Left(fnName, 5) = "__fn:" Then fnName = Mid(fnName, 6)
    
    ' 1. Buscar en funciones de usuario y lambdas registradas (g_procs)
    Dim pIdx As Integer = procFind_(fnName)
    If pIdx >= 0 Then Return callUserProc_(pIdx, argPtrs, argCnt)
    
    ' 2. Si es una función integrada estándar (sin, cos, abs, sqr, cabs, etc.), delegar en evaluate()
    Dim fakeCall As FuncExpr Ptr = Callocate(Sizeof(FuncExpr))
    fakeCall->bbase.typ = 4
    fakeCall->nombre = fnName
    ''fakeCall->argCnt = Iif(argCnt > 16, 16, argCnt) 'eliminamos el límite de 16 argumentos
    fakeCall->argCnt = argCnt
    If argCnt > 0 Then
        fakeCall->args = Callocate(argCnt * Sizeof(Any Ptr))
        fakeCall->argCap = argCnt
    End If
    
    For k As Integer = 0 To fakeCall->argCnt - 1
        Dim v As ValueT Ptr = argPtrs[k]
        If v = 0 Then
            Dim ne As NumberExpr Ptr = Callocate(Sizeof(NumberExpr))
            ne->bbase.typ = 0: ne->valor = 0
            fakeCall->args[k] = ne
        Elseif v->isRational Then
            Dim re As RationalExpr Ptr = Callocate(Sizeof(RationalExpr))
            re->bbase.typ = 7: re->num = v->ratNum: re->den = v->ratDen
            fakeCall->args[k] = re
        Elseif v->isComplex Then
            Dim ce As ComplexExpr Ptr = Callocate(Sizeof(ComplexExpr))
            ce->bbase.typ = 6: ce->re = v->numVal: ce->im = v->imagVal
            fakeCall->args[k] = ce
        Elseif v->isNum Then
            Dim ne As NumberExpr Ptr = Callocate(Sizeof(NumberExpr))
            ne->bbase.typ = 0: ne->valor = v->numVal
            fakeCall->args[k] = ne
        Else
            Dim se As StringExpr Ptr = Callocate(Sizeof(StringExpr))
            se->bbase.typ = 1: se->valor = v->strVal
            fakeCall->args[k] = se
        End If
    Next
    Dim evalRes As ValueT Ptr = evaluate(fakeCall)
    Dim heapRes As ValueT Ptr = Callocate(Sizeof(ValueT))
    If evalRes <> 0 Then
        heapRes->isNum      = evalRes->isNum
        heapRes->isBool     = evalRes->isBool
        heapRes->isComplex  = evalRes->isComplex
        heapRes->isRational = evalRes->isRational
        heapRes->numVal     = evalRes->numVal
        heapRes->imagVal    = evalRes->imagVal
        heapRes->ratNum     = evalRes->ratNum
        heapRes->ratDen     = evalRes->ratDen
        heapRes->strVal     = evalRes->strVal
    End If
    For k As Integer = 0 To fakeCall->argCnt - 1
        If fakeCall->args[k] <> 0 Then
            If Cast(ExprTyp Ptr, fakeCall->args[k])->typ = 1 Then
                Cast(StringExpr Ptr, fakeCall->args[k])->valor = ""
            End If
            Deallocate(fakeCall->args[k])
        End If
    Next
    fakeCall->nombre = ""
    If fakeCall->args <> 0 Then
        Deallocate(fakeCall->args)
        fakeCall->args = 0
    End If
    Deallocate(fakeCall)
    Return heapRes
End Function

' Helper interno para evaluar f(x) sobre una referencia de función o lambda de es>BASIC
Private Function evalMathCallback1D_(fnRef As String, x As Double) As Double
    Dim argVal As ValueT
    argVal.isNum = 1
    argVal.numVal = x
    Dim argPtr As ValueT Ptr = @argVal
    Dim resPtr As ValueT Ptr = evalFuncRef_(fnRef, @argPtr, 1)
    Dim outVal As Double = mathNan_()
    If resPtr <> 0 Then
        If resPtr->isNum <> 0 Then outVal = resPtr->numVal
        resPtr->strVal = ""
        Deallocate(resPtr)
    End If
    Return outVal
End Function

' evaluate: Evaluador principal del AST de expresiones.
' Utiliza un pool circular de 512 slots ValueT para evitar fragmentación de
' memoria en subexpresiones anidadas y recursividad profunda.
Function evaluate(expr As Any Ptr) As ValueT Ptr
    Static pool(0 To 511) As ValueT
    Static idx As Integer: idx = (idx + 1) And 511
    
    Dim result As ValueT Ptr = @pool(idx)
    result->isNum = True
    result->isBool = False
    result->isComplex = False
    result->isRational = False
    result->ratNum = 0
    result->ratDen = 1
    result->numVal = 0
    result->strVal = ""
    result->imagVal = 0.0
    
    If expr = 0 Then Return result
    
    Dim etyp As ExprTyp Ptr = expr
    Select Case etyp->typ
    
    ' 1. LITERALES PRIMITIVOS (Número, Cadena, Booleano, Complejo, Racional)
    Case 0 ' Number
        result->isNum = True
        result->numVal = Cast(NumberExpr Ptr, expr)->valor
        Return result
        
    Case 1 ' String
        result->isNum = False
        result->strVal = (Cast(StringExpr Ptr, expr)->valor)
        Return result
        
    Case 5 ' Boolean
        Dim bVal As Boolean = Cast(BoolExpr Ptr, expr)->valor
        result->isNum = True
        result->isBool = True
        result->numVal = Iif(bVal, 1, 0)
        Return result
        
    Case 6 ' Complex
        Dim ce As ComplexExpr Ptr = Cast(ComplexExpr Ptr, expr)
        result->isNum = True
        result->isComplex = True
        result->numVal = ce->re
        result->imagVal = ce->im
        Return result
        
    Case 7 ' Rational
        Dim re As RationalExpr Ptr = Cast(RationalExpr Ptr, expr)
        result->isNum = True
        result->isRational = True
        result->ratNum = re->num
        result->ratDen = re->den
        result->numVal = Cdbl(re->num) / Cdbl(re->den)
        Return result
        
        ' 2. CONSTANTES PREDEFINIDAS Y VARIABLES (g_vars / g_varTypes / g_strVars)
    Case 2   ' Variable
        Dim varName As String = Trim(Cast(VarExpr Ptr, expr)->nombre)
        Dim lowName As String = Lcase(varName)
        
        Select Case lowName
        ' 1. Constantes matemáticas predefinidas, lógicas y especiales IEEE 754
        ' (https://es.wikipedia.org/wiki/Anexo:Constantes_matem%C3%A1ticas)
        ' (https://es.wikipedia.org/wiki/IEEE_754-1985)
        Case "pi"
            result->isNum = True
            result->numVal = 3.1415926535897932  ' 4.0 * Atn(1.0)
            Return result
        Case "tau" 
            result->isNum = True
            result->numVal = 6.283185307179586   ' 8 * Atn(1) = 2 * PI
            Return result
        Case "euler"
            result->isNum = True
            result->numVal = 2.71828182845904523536 ' Exp(1)
            Return result
        Case "epsilon"
            result->isNum = True
            result->numVal = 2.220446049250313e-16 ' Épsilon de máquina (Double IEEE 754) -> Exp(1)
            Return result
        Case "inf"
            result->isNum = True
            result->numVal = mathInf_()
            Return result ' +Infinito IEEE 754
        Case "nan"
            result->isNum = True
            result->numVal = mathNan_()
            Return result ' "Not a Number" IEEE 754
        Case "phi"
            result->isNum = True
            result->numVal = 1.61803398874989484820 ' Razón áurea: (1 + Sqr(5)) / 2
            Return result
        Case "sqrt2"
            result->isNum = True
            result->numVal = 1.41421356237309504880 ' Raíz cuadrada de 2: Sqr(2)
            Return result
        Case "ln2"
            result->isNum = True
            result->numVal = 0.69314718055994530942 ' Logaritmo natural de 2: Log(2)
            Return result
        Case "ln10"
            result->isNum = True
            result->numVal = 2.30258509299404568402 ' Logaritmo natural de 10: Log(10)
            Return result
            
            ' Ahora los gestiona TK_BOOLEAN
            'Case "true"
            '    result->isNum = True : result->numVal = 1 : Return result
            'Case "false"
            '    result->isNum = True : result->numVal = 0 : Return result
            
            ' 2. Constantes de física y química predefinidas
            ' (https://periodictablex.com/es/constantes-fisicas/)
            ' (https://es.wikipedia.org/wiki/Constante_f%C3%ADsica)
        Case "c_light"
            result->isNum = True
            result->numVal = 299792458.0  ' Velocidad de la luz en el vacío (m/s)
            Return result
        Case "g_earth"
            result->isNum = True
            result->numVal = 9.80665      ' Aceleración estándar de la gravedad (m/s^2)
            Return result
            ' h_planck (\(6.62607015 \times 10^{-34}\)) ' Constante de Planck
            ' k_boltz (\(1.3806549\times 10^{-23}\))    ' Constante de Boltzmann
            ' h_faraday (\(96485.33212\))               ' Constante de Faraday
            ' n_avog (\(6.02214076 \times 10^{23}\))    ' Constante de Avogadro
            ' r_gas (\(8.31446261815324\))              ' Constante universal de los gases ideales
            
            ' 3. Constantes numéricas de solo lectura:
        Case "black"        : result->isNum = True : result->numVal = 0 : Return result
        Case "blue"         : result->isNum = True : result->numVal = 1 : Return result
        Case "green"        : result->isNum = True : result->numVal = 2 : Return result
        Case "cyan"         : result->isNum = True : result->numVal = 3 : Return result
        Case "red"          : result->isNum = True : result->numVal = 4 : Return result
        Case "magenta"      : result->isNum = True : result->numVal = 5 : Return result
        Case "brown"        : result->isNum = True : result->numVal = 6 : Return result
        Case "white", "gray": result->isNum = True : result->numVal = 7 : Return result
        Case "darkgray"     : result->isNum = True : result->numVal = 8 : Return result
        Case "lightblue"    : result->isNum = True : result->numVal = 9 : Return result
        Case "lightgreen"   : result->isNum = True : result->numVal = 10 : Return result
        Case "lightcyan"    : result->isNum = True : result->numVal = 11 : Return result
        Case "lightred"     : result->isNum = True : result->numVal = 12 : Return result
        Case "lightmagenta" : result->isNum = True : result->numVal = 13 : Return result
        Case "yellow"       : result->isNum = True : result->numVal = 14 : Return result
        Case "brightwhite"  : result->isNum = True : result->numVal = 15 : Return result
        
        Case "null"
            result->isNum = True
            result->numVal = 0
            result->strVal = ""
            Return result
            
            ' 2. Funciones de fecha/hora/azar sin paréntesis estilo BASIC
        Case "date$"
            result->isNum = False
            result->strVal = Date()
            Return result
        Case "time$"
            result->isNum = False
            result->strVal = Time()
            Return result
        Case "timer"
            result->isNum = True
            result->numVal = Timer()
            Return result
        Case "rnd"
            result->isNum = True
            result->numVal = Rnd()
            Return result
            
        Case "argc"
            result->isNum = True
            result->numVal = g_ScriptArgc
            Return result
        Case "command$"  ' (para que funcione sin paréntesis devolviendo todos los argumentos juntos)
            result->isNum = False
            Dim As String allArgs = ""
            For k As Integer = 1 To g_ScriptArgc
                If k > 1 Then allArgs &= " "
                allArgs &= g_ScriptArgv(k)
            Next
            result->strVal = allArgs
            Return result
            
        End Select
        
        Dim storedStr As String = mapGet_(g_vars, varName)
        If Left(storedStr, 5) = "__FN:" Then
            result->isNum = False
            result->strVal = storedStr
            Return result
        End If
        
        ' Si el identificador corresponde a un array existente (o a un alias activo),
        ' devolver su nombre para poder pasarlo por referencia a SUB o FUNCTION
        If arrayFind_(g_arrays, varName) <> 0 Then
            result->isNum = False
            result->strVal = varName
            Return result
        End If       
        
        '' 3. Variable normal almacenada en g_vars
        Dim varValue As String = mapGet_(g_vars, varName)
        Dim isStrVar As Boolean = (Right(varName, 1) = "$") Orelse (g_strVars <> 0 Andalso mapGet_(g_strVars, Lcase(varName)) = "1")
        If isStrVar Then
            result->isNum = False
            result->strVal = mapGet_(g_vars, varName)
        Else
            Dim rP As Longint, rQ As Longint
            Dim cRe As Double, cIm As Double
            If rDecode_(varValue, rP, rQ) Then
                result->isNum = True
                result->isRational = True
                result->ratNum = rP
                result->ratDen = rQ
                result->numVal = Cdbl(rP) / Cdbl(rQ)
            Elseif cDecode_(varValue, cRe, cIm) Then
                result->isNum = True
                result->isComplex = True
                result->numVal = cRe
                result->imagVal = cIm
            Elseif Lcase(varValue) = "true" Or Lcase(varValue) = "false" Then
                result->isNum = True
                result->isBool = True
                result->numVal = Iif(Lcase(varValue) = "true", 1, 0)
            Else
                result->isNum = True
                result->numVal = Iif(Len(varValue) = 0, 0, Val(varValue))
            End If
        End If
        Return result
        
        ' 3. OPERADORES UNARIOS Y BINARIOS (Racionales, Complejos, Reales, Cadenas)
    Case 3 ' Operator
        Dim op As OpExpr Ptr = Cast(OpExpr Ptr, expr)
        Dim opStr As String = Lcase(Trim(op->oper))
        
        ' Operador unario lógico NOT
        If opStr = "not" Then
            Dim rightVal As ValueT Ptr = evaluate(op->dcha)
            Dim bRight As Boolean = Iif(rightVal->isNum, rightVal->numVal <> 0, Len(Trim(rightVal->strVal)) > 0)
            result->isNum = True
            result->isBool = True
            result->numVal = Iif(Not bRight, 1, 0)
            Return result
        End If
        ' Operador unario bit a bit BNOT (complemento a 1 en 64 bits)
        If opStr = "bnot" Then
            Dim rightVal As ValueT Ptr = evaluate(op->dcha)
            result->isNum = True
            result->numVal = Cdbl(Not Clngint(Fix(rightVal->numVal)))
            Return result
        End If
        
        Dim leftVal As ValueT Ptr = evaluate(op->izda)
        Dim rightVal As ValueT Ptr = evaluate(op->dcha)
        
        ' Operadores binarios a nivel de bits (64-bit Longint)
        If opStr = "shl" Or opStr = "shr" Or opStr = "band" Or opStr = "bor" Or opStr = "bxor" Then
            Dim aInt As Longint = Clngint(Fix(leftVal->numVal))
            Dim bInt As Longint = Clngint(Fix(rightVal->numVal))
            result->isNum = True
            Select Case opStr
            Case "shl"
                If bInt < 0 Or bInt >= 64 Then result->numVal = 0 Else result->numVal = Cdbl(aInt Shl bInt)
            Case "shr"
                If bInt < 0 Or bInt >= 64 Then result->numVal = 0 Else result->numVal = Cdbl(Culngint(aInt) Shr bInt)
            Case "band"
                result->numVal = Cdbl(aInt And bInt)
            Case "bor"
                result->numVal = Cdbl(aInt Or bInt)
            Case "bxor"
                result->numVal = Cdbl(aInt Xor bInt)
            End Select
            Return result
        End If
        
        ' ---> BLOQUE DE OPERACIONES RACIONALES <---
        ' A) Aritmética exacta y comparaciones entre números racionales (p/q)
        If (leftVal->isRational Orelse rightVal->isRational) Andalso (Not leftVal->isComplex) Andalso (Not rightVal->isComplex) Then
            Dim p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint
            If leftVal->isRational Then
                p1 = leftVal->ratNum : q1 = leftVal->ratDen
            Else
                rFromDouble_(leftVal->numVal, p1, q1)
            End If
            If rightVal->isRational Then
                p2 = rightVal->ratNum : q2 = rightVal->ratDen
            Else
                rFromDouble_(rightVal->numVal, p2, q2)
            End If
            
            Select Case opStr
            Case "+"
                result->isNum = True: result->isRational = True
                rAdd_(p1, q1, p2, q2, result->ratNum, result->ratDen)
                result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
                Return result
            Case "-"
                result->isNum = True: result->isRational = True
                rSub_(p1, q1, p2, q2, result->ratNum, result->ratDen)
                result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
                Return result
            Case "*"
                result->isNum = True: result->isRational = True
                rMul_(p1, q1, p2, q2, result->ratNum, result->ratDen)
                result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
                Return result
            Case "/"
                result->isNum = True: result->isRational = True
                rDiv_(p1, q1, p2, q2, result->ratNum, result->ratDen)
                result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
                Return result
            Case "^"
                If rightVal->numVal = Fix(rightVal->numVal) Then
                    result->isNum = True: result->isRational = True
                    rPow_(p1, q1, Clngint(rightVal->numVal), result->ratNum, result->ratDen)
                    result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
                    Return result
                End If
            Case "="
                result->isNum = True: result->isBool = True
                result->numVal = Iif(p1 = p2 Andalso q1 = q2, 1, 0)
                Return result
            Case "<>"
                result->isNum = True: result->isBool = True
                result->numVal = Iif(p1 <> p2 Orelse q1 <> q2, 1, 0)
                Return result
            Case "<"
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Cdbl(p1) * Cdbl(q2) < Cdbl(p2) * Cdbl(q1), 1, 0)
                Return result
            Case ">"
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Cdbl(p1) * Cdbl(q2) > Cdbl(p2) * Cdbl(q1), 1, 0)
                Return result
            Case "<="
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Cdbl(p1) * Cdbl(q2) <= Cdbl(p2) * Cdbl(q1), 1, 0)
                Return result
            Case ">="
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Cdbl(p1) * Cdbl(q2) >= Cdbl(p2) * Cdbl(q1), 1, 0)
                Return result
            End Select
        End If
        ' ---> FIN DEL BLOQUE RACIONAL <---
        
        ' ---> BLOQUE DE OPERACIONES COMPLEJAS <---
        ' B) Aritmética y comparaciones entre números complejos (a + bi)
        If leftVal->isComplex Orelse rightVal->isComplex Then
            Dim r1 As Double = leftVal->numVal, i1 As Double = leftVal->imagVal
            Dim r2 As Double = rightVal->numVal, i2 As Double = rightVal->imagVal
            Select Case opStr
            Case "+"
                result->isComplex = True
                result->numVal = r1 + r2: result->imagVal = i1 + i2
                Return result
            Case "-"
                result->isComplex = True
                result->numVal = r1 - r2: result->imagVal = i1 - i2
                Return result
            Case "*"
                result->isComplex = True
                cMul_(r1, i1, r2, i2, result->numVal, result->imagVal)
                Return result
            Case "/"
                result->isComplex = True
                cDiv_(r1, i1, r2, i2, result->numVal, result->imagVal)
                Return result
            Case "^"
                result->isComplex = True
                cPow_(r1, i1, r2, i2, result->numVal, result->imagVal)
                Return result
            Case "="
                result->isBool = True
                result->numVal = Iif(Abs(r1 - r2) < 1e-12 Andalso Abs(i1 - i2) < 1e-12, 1, 0)
                Return result
            Case "<>"
                result->isBool = True
                result->numVal = Iif(Abs(r1 - r2) >= 1e-12 Orelse Abs(i1 - i2) >= 1e-12, 1, 0)
                Return result
            End Select
        End If
        ' ---> FIN DEL BLOQUE COMPLEJO <---
        
        ' C) Operadores estándar sobre números reales y cadenas
        Select Case opStr
        
        Case "&"
            If leftVal->isNum Or rightVal->isNum Then
                Print "Type mismatch: '&' operator requires string operands"
                g_currStmt = 99999999: Return result
            End If
            result->isNum = False
            result->strVal = leftVal->strVal & rightVal->strVal
        Case "+"
            If leftVal->isNum And rightVal->isNum Then
                'result->isNum = True
                result->numVal = leftVal->numVal + rightVal->numVal
            Elseif (Not leftVal->isNum) And (Not rightVal->isNum) Then
                'result->isNum = False
                result->strVal = leftVal->strVal & rightVal->strVal
            Else
                Print "Type mismatch: cannot mix number and string with '+'"
                g_currStmt = 99999999: Return result
            End If
        Case "-"
            result->numVal = leftVal->numVal - rightVal->numVal
        Case "*"
            result->numVal = leftVal->numVal * rightVal->numVal
        Case "/"
            result->numVal = Iif(rightVal->numVal = 0, 0, leftVal->numVal / rightVal->numVal)
        Case "^"
            result->numVal = leftVal->numVal ^ rightVal->numVal            
        Case "\"
            Dim den As Long = Clng(rightVal->numVal)
            If den = 0 Then
                Print "Division by zero in \"
                result->numVal = 0
            Else
                result->numVal = Clng(leftVal->numVal) \ den
            End If
        Case "mod"
            Dim den As Long = Clng(rightVal->numVal)
            If den = 0 Then
                Print "Division by zero in MOD"
                result->numVal = 0
            Else
                result->numVal = Clng(leftVal->numVal) Mod den
            End If
        Case "<"
            result->isBool = True
            result->numVal = Iif(leftVal->numVal < rightVal->numVal, 1, 0)
        Case ">"
            result->isBool = True
            result->numVal = Iif(leftVal->numVal > rightVal->numVal, 1, 0)
        Case "<="
            result->isBool = True
            result->numVal = Iif(leftVal->numVal <= rightVal->numVal, 1, 0)
        Case ">="
            result->isBool = True
            result->numVal = Iif(leftVal->numVal >= rightVal->numVal, 1, 0)
        Case "<>"
            result->isBool = True
            If leftVal->isNum And rightVal->isNum Then
                result->numVal = Iif(leftVal->numVal <> rightVal->numVal, 1, 0)
            Else
                result->numVal = Iif(leftVal->strVal <> rightVal->strVal, 1, 0)
            End If
        Case "="
            result->isBool = True
            If leftVal->isNum And rightVal->isNum Then
                result->numVal = Iif(leftVal->numVal = rightVal->numVal, 1, 0)
            Else
                result->numVal = Iif(leftVal->strVal = rightVal->strVal, 1, 0)
            End If
        Case "and"
            Dim bLeft As Boolean = Iif(leftVal->isNum, leftVal->numVal <> 0, Len(Trim(leftVal->strVal)) > 0)
            Dim bRight As Boolean = Iif(rightVal->isNum, rightVal->numVal <> 0, Len(Trim(rightVal->strVal)) > 0)
            result->isBool = True
            result->numVal = Iif(bLeft Andalso bRight, 1, 0)
        Case "or"
            Dim bLeft As Boolean = Iif(leftVal->isNum, leftVal->numVal <> 0, Len(Trim(leftVal->strVal)) > 0)
            Dim bRight As Boolean = Iif(rightVal->isNum, rightVal->numVal <> 0, Len(Trim(rightVal->strVal)) > 0)
            result->isBool = True
            result->numVal = Iif(bLeft Orelse bRight, 1, 0)
        Case "xor"
            Dim bLeft As Boolean = Iif(leftVal->isNum, leftVal->numVal <> 0, Len(leftVal->strVal) > 0)
            Dim bRight As Boolean = Iif(rightVal->isNum, rightVal->numVal <> 0, Len(rightVal->strVal) > 0)
            result->isBool = True
            result->numVal = Iif(bLeft Xor bRight, 1, 0)
        End Select
        
        ' 4. LLAMADAS A FUNCIONES INTEGRADAS, FUNCIONES DE USUARIO Y ACCESO A ARRAYS
    Case 4 ' FuncExpr
        Dim fe As FuncExpr Ptr = Cast(FuncExpr Ptr, expr)
        Dim fn As String = Lcase(Trim(fe->nombre))
        
        ' Evaluar argumentos disponibles
        Dim As ValueT Ptr a0 = 0, a1 = 0, a2 = 0
        If fe->args <> 0 Then
            If fe->argCnt >= 1 Then a0 = evaluate(fe->args[0])
            If fe->argCnt >= 2 Then a1 = evaluate(fe->args[1])
            If fe->argCnt >= 3 Then a2 = evaluate(fe->args[2])
        End If
        
        Select Case fn
        
        Case "argc"
            result->isNum = True
            result->numVal = g_ScriptArgc
            
        Case "argv$", "command$"
            result->isNum = False
            Dim As Integer argIndex = Iif(a0 <> 0, Int(a0->numVal), 0)
            If argIndex >= 1 Andalso argIndex <= g_ScriptArgc Then
                result->strVal = g_ScriptArgv(argIndex)
            Elseif argIndex = 0 Then
                Dim As String allArgs = ""
                For k As Integer = 1 To g_ScriptArgc
                    If k > 1 Then allArgs &= " "
                    allArgs &= g_ScriptArgv(k)
                Next
                result->strVal = allArgs
            Else
                result->strVal = ""
            End If
            
            ' --- A) Procesamiento de cadenas ---
        Case "len"
            If a0 <> 0 Then result->numVal = Len(a0->strVal)
        Case "left$"
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then result->strVal = strLeft_(a0->strVal, Int(a1->numVal))
        Case "right$"
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then result->strVal = strRight_(a0->strVal, Int(a1->numVal))
        Case "mid$"
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim lengthVal As Integer = Iif(a2 <> 0, Int(a2->numVal), -1)
                result->strVal = strMid_(a0->strVal, Int(a1->numVal), lengthVal)
            End If
            ' Procesamiento avanzado de cadenas: WORD$, REPLACE$, SLICE$
        Case "slice$"  ' slice$(texto$, inicio [, fin]) -> base 1, admite índices negativos desde el final
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then
                ' Adaptación de base 1 de BASIC a índices de strSlice_
                Dim p1 As Integer = Int(a1->numVal)
                Dim startIdx As Integer = Iif(p1 > 0, p1 - 1, p1)
                If a2 <> 0 Then
                    Dim p2 As Integer = Int(a2->numVal)
                    Dim endIdx As Integer = Iif(p2 < 0, Len(a0->strVal) + p2 + 1, p2)
                    result->strVal = strSlice_(a0->strVal, startIdx, endIdx, True)
                Else
                    result->strVal = strSlice_(a0->strVal, startIdx, 0, False)
                End If
            End If
        Case "replace$"  ' replace$(texto$, buscar$, nuevo$)
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                result->strVal = strReplace_(a0->strVal, a1->strVal, a2->strVal)
            End If
        Case "word$", "token$"  ' word$(texto$, n [, separador$]) -> base 1; separador por defecto " "
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim sep As String = Iif(a2 <> 0 Andalso Len(a2->strVal) > 0, a2->strVal, " ")
                result->strVal = strWord_(a0->strVal, Int(a1->numVal), sep)
            End If
        Case "join$"  ' Une elementos de un array en una cadena: JOIN$(array [, sep$])
            result->isNum = False
            If fe->argCnt >= 1 Andalso a0 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim sep As String = Iif(a1 <> 0, a1->strVal, "")
                result->strVal = strJoin_(arrN, sep)
            End If
        Case "format$"
            ' Formateo de valores como cadena: FORMAT$(valor, plantilla$)
            ' Usa los mismos especificadores que PRINT USING, pero devuelve un String
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then
                result->strVal = Iif(a0->isNum, strFormat_(a0->numVal, a1->strVal), a0->strVal)
            End If
            ' Búsqueda y manipulación avanzada de cadenas
        Case "instr"
            ' Soporta instr(cadena$, sub$) y instr(inicio, cadena$, sub$)
            result->isNum = True
            If fe->argCnt >= 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim startP As Integer = Int(a0->numVal)
                result->numVal = Iif(startP >= 1, Instr(startP, a1->strVal, a2->strVal), 0)
            Elseif a0 <> 0 Andalso a1 <> 0 Then
                result->numVal = Instr(a0->strVal, a1->strVal)
            End If    
        Case "rinstr", "instrrev"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim stPos As Integer = Iif(a2 <> 0, Int(a2->numVal), 0)
                result->numVal = strRinstr_(a0->strVal, a1->strVal, stPos)
            End If
        Case "ucase$"
            result->isNum = False
            If a0 <> 0 Then result->strVal = Ucase(a0->strVal)
        Case "lcase$"
            result->isNum = False
            If a0 <> 0 Then result->strVal = Lcase(a0->strVal)
        Case "trim$"
            result->isNum = False
            If a0 <> 0 Then result->strVal = Trim(a0->strVal)
        Case "ltrim$"
            result->isNum = False
            If a0 <> 0 Then result->strVal = Ltrim(a0->strVal)
        Case "rtrim$"
            result->isNum = False
            If a0 <> 0 Then result->strVal = Rtrim(a0->strVal)
        Case "chr$"
            result->isNum = False
            If a0 <> 0 Then
                Dim code As Integer = Int(a0->numVal)
                If code < 0 Or code > 255 Then
                    Print "Illegal function call in CHR$ (0..255)"
                    'result->strVal = ""
                Else
                    result->strVal = Chr(code)
                End If
            End If
        Case "asc"
            If a0 <> 0 Then
                If Len(a0->strVal) = 0 Then
                    Print "Illegal function call in ASC (empty string)"
                    'result->numVal = 0
                Else
                    result->numVal = Asc(a0->strVal)
                End If
            End If
        Case "val", "cnum"
            If a0 <> 0 Then
                result->numVal = Iif(a0->isNum, a0->numVal, Val(a0->strVal))
            End If
        Case "str$"
            result->isNum = False
            ' En BASIC clásico, Str$ deja un espacio delante si el número es >= 0
            If a0 <> 0 Then result->strVal = Str(a0->numVal)                  
        Case "string$"
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim repPattern As String
                If a1->isNum Then
                    Dim asciiCode As Integer = Int(a1->numVal)
                    repPattern = Iif(asciiCode >= 0 And asciiCode <= 255, Chr(asciiCode), "")
                Else
                    repPattern = a1->strVal
                End If
                result->strVal = strRepeat_(Int(a0->numVal), repPattern)
            End If
        Case "space$", "spc$"
            result->isNum = False
            If a0 <> 0 Then
                Dim nSpc As Integer = Int(a0->numVal)
                result->strVal = Iif(nSpc > 0, Space(nSpc), "")
                'Else
                '    result->strVal = ""
            End If
            
            
            ' --- B) Conversión de bases numéricas ---
        Case "bin$", "bin"
            result->isNum = False
            If a0 <> 0 Then
                Dim n As Longint = Clngint(a0->numVal)
                If a1 <> 0 Andalso Int(a1->numVal) > 0 Then
                    result->strVal = Bin(n, Int(a1->numVal))
                Else
                    result->strVal = Bin(n)
                End If
            End If
        Case "hex$", "hex"
            result->isNum = False
            If a0 <> 0 Then
                Dim n As Longint = Clngint(a0->numVal)
                If a1 <> 0 Andalso Int(a1->numVal) > 0 Then
                    result->strVal = Hex(n, Int(a1->numVal))
                Else
                    result->strVal = Hex(n)
                End If
            End If
        Case "oct$", "oct"
            result->isNum = False
            If a0 <> 0 Then
                Dim n As Longint = Clngint(a0->numVal)
                If a1 <> 0 Andalso Int(a1->numVal) > 0 Then
                    result->strVal = Oct(n, Int(a1->numVal))
                Else
                    result->strVal = Oct(n)
                End If
            End If
        Case "base$"
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim minDigits As Integer = Iif(a2 <> 0, Int(a2->numVal), 0)
                result->strVal = strToBase_(a0->numVal, Int(a1->numVal), minDigits)
            End If
            
            ' --- C) Matemáticas, trigonometría, hiperbólicas e IEEE 754 ---
        Case "rnd"
            If a0 <> 0 Andalso a0->numVal < 0 Then Randomize a0->numVal
            result->numVal = Rnd()
        Case "abs"
            If a0 <> 0 Then result->numVal = mathAbs_(a0->numVal)
        Case "sgn"
            If a0 <> 0 Then result->numVal = mathSgn_(a0->numVal)
        Case "sqr", "sqrt"
            ' Familia Microsoft BASIC (Dartmouth BASIC, GW-BASIC, QBasic, Visual
            ' Basic, FreeBASIC, Commodore 64): SQR(x) => raíz cuadrada (Square Root).
            ' Otros dialectos y lenguajes educativos (BBC BASIC, Ti-BASIC, 
            ' Liberty BASIC / Just BASIC, Python, C): SQRT(x) => raíz cuadrada, 
            ' y algunos dialectos matemáticos usan SQR(x) para elevar al cuadrado (x^2).
            If a0 <> 0 Then result->numVal = mathSqrt_(a0->numVal)
        Case "int", "floor"
            ' int(3.7) = 3 y floor(3.7) = 3
            ' int(-3.7) = -4 y floor(-3.7) = -4
            If a0 <> 0 Then result->numVal = mathFloor_(a0->numVal)
        Case "ceil"  ' entero menor o igual a x
            ' ceil(3.7) = 4 y ceil(-3.7) = 0
            If a0 <> 0 Then result->numVal = mathCeil_(a0->numVal)
        Case "fix"
            ' Trunca hacia cero (diferencia con floor/int: fix(-3.9) = -3, floor(-3.9) = -4)
            ' fix(3.7) = 3 y fix(-3.7) = 0
            If a0 <> 0 Then result->numVal = mathFix_(a0->numVal)
        Case "frac"
            ' Parte fraccionaria con signo (frac(3.75) = 0.75, frac(-3.75) = -0.75)
            If a0 <> 0 Then result->numVal = mathFrac_(a0->numVal)
        Case "remainder"
            ' Resto de división en punto flotante (a - b * Int(a / b))
            If a0 <> 0 Andalso a1 <> 0 Then result->numVal = mathRemainder_(a0->numVal, a1->numVal)
        Case "round"
            ' Redondeo al entero más cercano o a N decimales: round(3.14159, 2) -> 3.14
            If a0 <> 0 Then
                Dim decs As Integer = Iif(a1 <> 0, Int(a1->numVal), 0)
                result->numVal = mathRound_(a0->numVal, decs)
            End If
        Case "min", "max"
            ' Soporta min(a, b) y hasta 8 argumentos: min(a, b, c, ...)
            ' Soporta max(a, b) y hasta 8 argumentos: max(a, b, c, ...)
            Dim bestVal As Double = 0
            If fe->argCnt = 1 Andalso a0 <> 0 And (Not a0->isNum) Then
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, a0->strVal)
                If arr <> 0 And arr->isStr = 0 And arr->upperBound >= arr->lowerBound Then
                    Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                    Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                    Dim totalElems As Integer = d1 * d2
                    If totalElems > 0 Then
                        bestVal = arr->numData[0]
                        For k As Integer = 1 To totalElems - 1
                            If fn = "min" Then
                                If arr->numData[k] < bestVal Then bestVal = arr->numData[k]
                            Else
                                If arr->numData[k] > bestVal Then bestVal = arr->numData[k]
                            End If
                        Next
                    End If
                End If
            Elseif fe->argCnt > 0 Then
                bestVal = evaluate(fe->args[0])->numVal
                For k As Integer = 1 To fe->argCnt - 1
                    Dim v As Double = evaluate(fe->args[k])->numVal
                    If fn = "min" Then
                        If v < bestVal Then bestVal = v
                    Else
                        If v > bestVal Then bestVal = v
                    End If
                Next
            End If
            result->numVal = bestVal
            ' Funciones trigonométricas (en radianes), exponencial y logarítmicas
        Case "sin"  : If a0 <> 0 Then result->numVal = mathSin_(a0->numVal)
        Case "cos"  : If a0 <> 0 Then result->numVal = mathCos_(a0->numVal)
        Case "tan"  : If a0 <> 0 Then result->numVal = mathTan_(a0->numVal)
        Case "asin" : If a0 <> 0 Then result->numVal = mathAsin_(a0->numVal)
        Case "acos" : If a0 <> 0 Then result->numVal = mathAcos_(a0->numVal)
        Case "atn", "atan" : If a0 <> 0 Then result->numVal = mathAtan_(a0->numVal)
        Case "atan2" : If a0 <> 0 Andalso a1 <> 0 Then result->numVal = mathAtan2_(a0->numVal, a1->numVal)
        Case "exp"  ' Exponencial e^x
            If a0 <> 0 Then result->numVal = mathExp_(a0->numVal)
        Case "log10"  ' Logaritmo en base 10
            If a0 <> 0 Then result->numVal = mathLog10_(a0->numVal)
        Case "log", "ln"  ' Logaritmo natural (base e) log(x) o en base arbitraria log(x, base)
            If a0 <> 0 Then
                If a1 <> 0 Then
                    result->numVal = mathLog_(a0->numVal, a1->numVal, True)
                Else
                    result->numVal = mathLog_(a0->numVal)
                End If
            End If
            ' Funciones hiperbólicas
        Case "sinh" : If a0 <> 0 Then result->numVal = (Exp(a0->numVal) - Exp(-a0->numVal)) / 2.0
        Case "cosh" : If a0 <> 0 Then result->numVal = (Exp(a0->numVal) + Exp(-a0->numVal)) / 2.0
        Case "tanh" : If a0 <> 0 Then result->numVal = mathTanh_(a0->numVal)
        ' en IEEE 754 nan = nan siempre devuelve 0 (False), resulta muy útil añadir las funciones de comprobación isnan(x) e isinf(x)
        'Case "isnan" : If a0 <> 0 Then result->numVal = mathIsNan_(a0->numVal)
        Case "isnan"
            result->isBool = 1
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathIsNan_(a0->numVal)
            Else
                result->numVal = 0
            End If
        Case "isinf" : If a0 <> 0 Then result->numVal = mathIsInf_(a0->numVal)
        
        ' --- D) Fecha/hora con paréntesis vacíos ---
        Case "date$" : result->isNum = False : result->strVal = Date()
        Case "time$" : result->isNum = False : result->strVal = Time()
        Case "timer" : result->numVal = Timer()
        
        ' --- E) Arrays, listas, estadísticas y operador ternario IIF ---    
        Case "ubound"
            If fe->argCnt >= 1 Andalso a0 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 Then
                    Dim dimNum As Integer = Iif(a1 <> 0, Int(a1->numVal), 1)
                    If dimNum = 1 Then
                        result->numVal = arr->upperBound
                    Elseif dimNum = 2 And arr->dims = 2 Then
                        result->numVal = arr->upperBound2
                    Else
                        Print "Invalid dimension in UBOUND: "; dimNum
                    End If
                Else
                    Print "Array not found in UBOUND: "; arrN
                End If
            End If
            
        Case "lbound"
            If fe->argCnt >= 1 Andalso a0 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 Then
                    Dim dimNum As Integer = Iif(a1 <> 0, Int(a1->numVal), 1)
                    If dimNum = 1 Then
                        result->numVal = arr->lowerBound
                    Elseif dimNum = 2 And arr->dims = 2 Then
                        result->numVal = arr->lowerBound2
                    Else
                        Print "Invalid dimension in LBOUND: "; dimNum
                    End If
                Else
                    Print "Array not found in LBOUND: "; arrN
                End If
            End If
            
        Case "sum", "avg"
            ' suma total de una serie de valores o de todos los elementos de un array/matriz
            ' media aritmética (Average) de una serie de valores o de los elementos de un array/matriz
            Dim totalSum As Double = 0
            Dim totalElems As Integer = 0
            If fe->argCnt = 1 Andalso a0 <> 0 And (Not a0->isNum) Then
                ' Suma de todos los elementos de un array (1D o 2D)
                ' Media aritmética de todos los elementos de un array (1D o 2D)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, a0->strVal)
                If arr <> 0 And arr->isStr = 0 And arr->upperBound >= arr->lowerBound Then
                    Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                    Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                    totalElems = d1 * d2
                    For k As Integer = 0 To totalElems - 1
                        totalSum += arr->numData[k]
                    Next
                End If
            Else
                ' Suma de una lista de argumentos: sum(10, 20, 30)
                ' Media de una lista de argumentos: avg(10, 20, 30)
                totalElems = fe->argCnt
                For k As Integer = 0 To fe->argCnt - 1
                    totalSum += evaluate(fe->args[k])->numVal
                Next
            End If
            result->numVal = Iif(fn = "avg", Iif(totalElems > 0, totalSum / totalElems, 0), totalSum)
            
            ' --- F) Estadística, combinatoria y polinomios --- 
        Case "mean", "median", "stdev", "var", "mode"
            Dim dataPtr As Double Ptr = 0
            Dim totalElems As Integer = 0
            Dim isTempAlloc As Boolean = False
            
            If fe->argCnt = 1 Andalso a0 <> 0 Andalso a0->isNum = 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 Andalso arr->isStr = 0 Andalso arr->upperBound >= arr->lowerBound Then
                    Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                    Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                    totalElems = d1 * d2
                    dataPtr = arr->numData
                End If
            Elseif fe->argCnt > 0 Then
                totalElems = fe->argCnt
                dataPtr = Callocate(totalElems * Sizeof(Double))
                isTempAlloc = True
                If dataPtr <> 0 Then
                    dataPtr[0] = Iif(a0 <> 0, a0->numVal, 0.0)
                    If fe->argCnt >= 2 Andalso a1 <> 0 Then dataPtr[1] = a1->numVal
                    If fe->argCnt >= 3 Andalso a2 <> 0 Then dataPtr[2] = a2->numVal
                    For k As Integer = 3 To fe->argCnt - 1
                        dataPtr[k] = evaluate(fe->args[k])->numVal
                    Next
                End If
            End If
            
            Select Case fn
            Case "mean"   : result->numVal = mathMean_(dataPtr, totalElems)
            Case "median" : result->numVal = mathMedian_(dataPtr, totalElems)
            Case "stdev"  : result->numVal = mathStdev_(dataPtr, totalElems)
            Case "var"    : result->numVal = mathVar_(dataPtr, totalElems)
            Case "mode"   : result->numVal = mathMode_(dataPtr, totalElems)
            End Select
            
            If isTempAlloc Andalso dataPtr <> 0 Then Deallocate(dataPtr)
        Case "fact"
            If a0 <> 0 Then result->numVal = mathFact_(a0->numVal)
        Case "perm"
            If a0 <> 0 Andalso a1 <> 0 Then result->numVal = mathPerm_(a0->numVal, a1->numVal)
        Case "comb"
            If a0 <> 0 Andalso a1 <> 0 Then result->numVal = mathComb_(a0->numVal, a1->numVal)
        Case "gamma"
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathGamma_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "lgamma"
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathLGamma_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "polyval"
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Then
                Dim xVal As Double = a0->numVal
                If fe->argCnt = 2 Andalso a1->isNum = 0 Then
                    Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                    If arr <> 0 Andalso arr->isStr = 0 Andalso arr->upperBound >= arr->lowerBound Then
                        Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                        Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                        result->numVal = mathPolyval_(xVal, arr->numData, d1 * d2)
                    End If
                Else
                    Dim nCoefs As Integer = fe->argCnt - 1
                    Dim coefPtr As Double Ptr = Callocate(nCoefs * Sizeof(Double))
                    If coefPtr <> 0 Then
                        coefPtr[0] = a1->numVal
                        If fe->argCnt >= 3 Andalso a2 <> 0 Then coefPtr[1] = a2->numVal
                        For k As Integer = 3 To fe->argCnt - 1
                            coefPtr[k - 1] = evaluate(fe->args[k])->numVal
                        Next
                        result->numVal = mathPolyval_(xVal, coefPtr, nCoefs)
                        Deallocate(coefPtr)
                    End If
                End If
            End If
            
            ' Percentiles, Cuartiles y Regresion Lineal
        Case "percentile", "quartile"
            ' Sintaxis: percentile(p, arr()) o percentile(p, v1, v2, ...)
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Then
                Dim param0 As Double = a0->numVal
                Dim dataPtr As Double Ptr = 0
                Dim totalElems As Integer = 0
                Dim isTempAlloc As Boolean = False
                
                If fe->argCnt = 2 Andalso a1->isNum = 0 Then
                    Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                    If arr <> 0 Andalso arr->isStr = 0 Andalso arr->upperBound >= arr->lowerBound Then
                        Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                        Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                        totalElems = d1 * d2
                        dataPtr = arr->numData
                    End If
                Else
                    totalElems = fe->argCnt - 1
                    dataPtr = Callocate(totalElems * Sizeof(Double))
                    isTempAlloc = True
                    If dataPtr <> 0 Then
                        dataPtr[0] = a1->numVal
                        If fe->argCnt >= 3 Andalso a2 <> 0 Then dataPtr[1] = a2->numVal
                        For k As Integer = 3 To fe->argCnt - 1
                            dataPtr[k - 1] = evaluate(fe->args[k])->numVal
                        Next
                    End If
                End If
                
                If fn = "percentile" Then
                    result->numVal = mathPercentile_(param0, dataPtr, totalElems)
                Else
                    result->numVal = mathQuartile_(param0, dataPtr, totalElems)
                End If
                
                If isTempAlloc Andalso dataPtr <> 0 Then Deallocate(dataPtr)
            Else
                result->numVal = mathNan_()
            End If
        Case "iqr"
            ' Sintaxis: iqr(arr()) o iqr(v1, v2, ...)
            Dim dataPtr As Double Ptr = 0
            Dim totalElems As Integer = 0
            Dim isTempAlloc As Boolean = False
            
            If fe->argCnt = 1 Andalso a0 <> 0 Andalso a0->isNum = 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 Andalso arr->isStr = 0 Andalso arr->upperBound >= arr->lowerBound Then
                    Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                    Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                    totalElems = d1 * d2
                    dataPtr = arr->numData
                End If
            Elseif fe->argCnt > 0 Then
                totalElems = fe->argCnt
                dataPtr = Callocate(totalElems * Sizeof(Double))
                isTempAlloc = True
                If dataPtr <> 0 Then
                    dataPtr[0] = Iif(a0 <> 0, a0->numVal, 0.0)
                    If fe->argCnt >= 2 Andalso a1 <> 0 Then dataPtr[1] = a1->numVal
                    If fe->argCnt >= 3 Andalso a2 <> 0 Then dataPtr[2] = a2->numVal
                    For k As Integer = 3 To fe->argCnt - 1
                        dataPtr[k] = evaluate(fe->args[k])->numVal
                    Next
                End If
            End If
            
            result->numVal = mathIqr_(dataPtr, totalElems)
            If isTempAlloc Andalso dataPtr <> 0 Then Deallocate(dataPtr)
        Case "linreg_m", "linreg_b", "linreg_r"
            ' Sintaxis: linreg_m(xs(), ys())
            result->numVal = mathNan_()
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Then
                Dim arrNX As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arrNY As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim arrX As ArrayItemT Ptr = arrayFind_(g_arrays, arrNX)
                Dim arrY As ArrayItemT Ptr = arrayFind_(g_arrays, arrNY)
                If arrX <> 0 Andalso arrY <> 0 Andalso arrX->isStr = 0 Andalso arrY->isStr = 0 Then
                    Dim cntX As Integer = (arrX->upperBound - arrX->lowerBound + 1) * Iif(arrX->dims = 2, arrX->upperBound2 - arrX->lowerBound2 + 1, 1)
                    Dim cntY As Integer = (arrY->upperBound - arrY->lowerBound + 1) * Iif(arrY->dims = 2, arrY->upperBound2 - arrY->lowerBound2 + 1, 1)
                    If cntX = cntY Andalso cntX >= 2 Then
                        Select Case fn
                        Case "linreg_m" : result->numVal = mathLinRegM_(arrX->numData, arrY->numData, cntX)
                        Case "linreg_b" : result->numVal = mathLinRegB_(arrX->numData, arrY->numData, cntX)
                        Case "linreg_r" : result->numVal = mathLinRegR_(arrX->numData, arrY->numData, cntX)
                        End Select
                    End If
                End If
            End If
        Case "linreg_y"
            ' Sintaxis: linreg_y(x_pred, xs(), ys())
            result->numVal = mathNan_()
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum = 0 Andalso a2->isNum = 0 Then
                Dim xPred As Double = a0->numVal
                Dim arrNX As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim arrNY As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                Dim arrX As ArrayItemT Ptr = arrayFind_(g_arrays, arrNX)
                Dim arrY As ArrayItemT Ptr = arrayFind_(g_arrays, arrNY)
                If arrX <> 0 Andalso arrY <> 0 Andalso arrX->isStr = 0 Andalso arrY->isStr = 0 Then
                    Dim cntX As Integer = (arrX->upperBound - arrX->lowerBound + 1) * Iif(arrX->dims = 2, arrX->upperBound2 - arrX->lowerBound2 + 1, 1)
                    Dim cntY As Integer = (arrY->upperBound - arrY->lowerBound + 1) * Iif(arrY->dims = 2, arrY->upperBound2 - arrY->lowerBound2 + 1, 1)
                    If cntX = cntY Andalso cntX >= 2 Then
                        result->numVal = mathLinRegY_(xPred, arrX->numData, arrY->numData, cntX)
                    End If
                End If
            End If
            
            ' Teoría de números
        Case "gcd", "lcm"
            ' Sintaxis: gcd(a, b, ...) o gcd(arr())
            Dim dataPtr As Double Ptr = 0
            Dim totalElems As Integer = 0
            Dim isTempAlloc As Boolean = False
            
            If fe->argCnt = 1 Andalso a0 <> 0 Andalso a0->isNum = 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 Andalso arr->isStr = 0 Andalso arr->upperBound >= arr->lowerBound Then
                    Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                    Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                    totalElems = d1 * d2
                    dataPtr = arr->numData
                End If
            Elseif fe->argCnt >= 2 Then
                totalElems = fe->argCnt
                dataPtr = Callocate(totalElems * Sizeof(Double))
                isTempAlloc = True
                If dataPtr <> 0 Then
                    dataPtr[0] = Iif(a0 <> 0, a0->numVal, 0.0)
                    If a1 <> 0 Then dataPtr[1] = a1->numVal
                    If fe->argCnt >= 3 Andalso a2 <> 0 Then dataPtr[2] = a2->numVal
                    For k As Integer = 3 To fe->argCnt - 1
                        dataPtr[k] = evaluate(fe->args[k])->numVal
                    Next
                End If
            End If
            If fn = "gcd" Then
                result->numVal = mathGcd_(dataPtr, totalElems)
            Else
                result->numVal = mathLcm_(dataPtr, totalElems)
            End If
            
            If isTempAlloc Andalso dataPtr <> 0 Then Deallocate(dataPtr)
        Case "isprime"
            result->isBool = 1
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = Iif(mathIsPrime_(a0->numVal), -1.0, 0.0)
            Else
                result->numVal = 0.0
            End If
        Case "nextprime"
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathNextPrime_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "modpow"
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                result->numVal = mathModPow_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "totient"
            'If a0 <> 0 Andalso a0->isNum <> 0 Then
            '    result->numVal = mathTotient_(a0->numVal)
            'Else
            '    result->numVal = mathNan_()
            'End If
            result->numVal = Iif(a0 <> 0 Andalso a0->isNum <> 0, mathTotient_(a0->numVal), mathNan_())
        Case "modinv"
            result->isNum = 1
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathModInv_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "fib"
            result->isNum = 1
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathFib_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "primefactors"
            ' Sintaxis: primefactors(n, res())
            result->isNum = 1
            result->numVal = mathNan_()
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum = 0 Then
                Dim destN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxPrimeFactors_(a0->numVal, destN)
            End If
        Case "polyder"
            ' Sintaxis: polyder(c(), res())
            result->isBool = 1
            result->numVal = 0.0
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Then
                Dim srcN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim dstN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = Iif(mxPolyDer_(srcN, dstN), -1.0, 0.0)
            End If
        Case "polyint"
            ' Sintaxis: polyint(c(), k, res())
            result->isBool = 1
            result->numVal = 0.0
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum <> 0 Andalso a2->isNum = 0 Then
                Dim srcN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim dstN As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = Iif(mxPolyInt_(srcN, a1->numVal, dstN), -1.0, 0.0)
            End If
            
            ' Cálculo numérico
        Case "trapz"
            ' Modalidad A: trapz(@f, a, b, [n]) -> Integración de función o lambda en [a, b]
            ' Modalidad B: trapz(ys(), dx) -> Integración discreta con paso uniforme
            ' Modalidad C: trapz(xs(), ys()) -> Integración discreta con nodos X, Y
            result->numVal = mathNan_()
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Then
                Dim arg0Expr As ExprTyp Ptr = Cast(ExprTyp Ptr, fe->args[0])
                Dim isArr0 As Boolean = False
                Dim arr0 As ArrayItemT Ptr = 0
                If a0->isNum = 0 Then
                    Dim arrN0 As String = Iif(arg0Expr->typ = 2, Cast(VarExpr Ptr, arg0Expr)->nombre, a0->strVal)
                    arr0 = arrayFind_(g_arrays, arrN0)
                    If arr0 <> 0 Andalso arr0->isStr = 0 Then isArr0 = True
                End If
                
                If isArr0 Then
                    Dim cnt0 As Integer = (arr0->upperBound - arr0->lowerBound + 1) * Iif(arr0->dims = 2, arr0->upperBound2 - arr0->lowerBound2 + 1, 1)
                    If a1->isNum <> 0 Then
                        ' Modalidad B: trapz(ys(), dx)
                        result->numVal = mathTrapzUniform_(arr0->numData, cnt0, a1->numVal)
                    Else
                        ' Modalidad C: trapz(xs(), ys())
                        Dim arg1Expr As ExprTyp Ptr = Cast(ExprTyp Ptr, fe->args[1])
                        Dim arrN1 As String = Iif(arg1Expr->typ = 2, Cast(VarExpr Ptr, arg1Expr)->nombre, a1->strVal)
                        Dim arr1 As ArrayItemT Ptr = arrayFind_(g_arrays, arrN1)
                        If arr1 <> 0 Andalso arr1->isStr = 0 Then
                            Dim cnt1 As Integer = (arr1->upperBound - arr1->lowerBound + 1) * Iif(arr1->dims = 2, arr1->upperBound2 - arr1->lowerBound2 + 1, 1)
                            If cnt0 = cnt1 Then
                                result->numVal = mathTrapzXY_(arr0->numData, arr1->numData, cnt0)
                            End If
                        End If
                    End If
                Elseif a0->isNum = 0 Andalso fe->argCnt >= 3 Andalso a1->isNum <> 0 Andalso a2 <> 0 Andalso a2->isNum <> 0 Then
                    ' Modalidad A: trapz(@f, a, b, [n])
                    Dim fnRef As String = a0->strVal
                    Dim limA As Double = a1->numVal
                    Dim limB As Double = a2->numVal
                    Dim nSteps As Integer = 1000
                    If fe->argCnt >= 4 Then
                        Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                        If a3 <> 0 Andalso a3->isNum <> 0 Andalso a3->numVal >= 1 Then nSteps = Int(a3->numVal)
                    End If
                    Dim hStep As Double = (limB - limA) / Cdbl(nSteps)
                    Dim fa As Double = evalMathCallback1D_(fnRef, limA)
                    Dim fb As Double = evalMathCallback1D_(fnRef, limB)
                    If mathIsNan_(fa) = 0 Andalso mathIsNan_(fb) = 0 Then
                        Dim suma As Double = 0.5 * (fa + fb)
                        For k As Integer = 1 To nSteps - 1
                            suma += evalMathCallback1D_(fnRef, limA + Cdbl(k) * hStep)
                        Next
                        result->numVal = suma * hStep
                    End If
                End If
            End If
        Case "deriv"
            ' Sintaxis: deriv(@f, x, [h]) -> Diferencia central de 4o orden
            result->numVal = mathNan_()
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum <> 0 Then
                Dim fnRef As String = a0->strVal
                Dim x0 As Double = a1->numVal
                Dim hStep As Double = 1e-5
                If fe->argCnt >= 3 Andalso a2 <> 0 Andalso a2->isNum <> 0 Andalso a2->numVal > 0 Then
                    hStep = a2->numVal
                End If
                Dim f_p2 As Double = evalMathCallback1D_(fnRef, x0 + 2.0 * hStep)
                Dim f_p1 As Double = evalMathCallback1D_(fnRef, x0 + hStep)
                Dim f_m1 As Double = evalMathCallback1D_(fnRef, x0 - hStep)
                Dim f_m2 As Double = evalMathCallback1D_(fnRef, x0 - 2.0 * hStep)
                If mathIsNan_(f_p2) = 0 Andalso mathIsNan_(f_p1) = 0 Andalso mathIsNan_(f_m1) = 0 Andalso mathIsNan_(f_m2) = 0 Then
                    result->numVal = (-f_p2 + 8.0 * f_p1 - 8.0 * f_m1 + f_m2) / (12.0 * hStep)
                End If
            End If
        Case "root"
            ' Sintaxis: root(@f, a, b, [tol]) -> Bisección-Secante híbrido garantizado en [a, b]
            result->numVal = mathNan_()
            If fe->argCnt >= 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                Dim fnRef As String = a0->strVal
                Dim lo As Double = a1->numVal
                Dim hi As Double = a2->numVal
                Dim tol As Double = 1e-11
                If fe->argCnt >= 4 Then
                    Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                    If a3 <> 0 Andalso a3->isNum <> 0 Andalso a3->numVal > 0 Then tol = a3->numVal
                End If
                Dim flo As Double = evalMathCallback1D_(fnRef, lo)
                Dim fhi As Double = evalMathCallback1D_(fnRef, hi)
                If mathIsNan_(flo) = 0 Andalso mathIsNan_(fhi) = 0 Then
                    If Abs(flo) <= tol Then
                        result->numVal = lo
                    Elseif Abs(fhi) <= tol Then
                        result->numVal = hi
                    Elseif (flo < 0.0 Andalso fhi > 0.0) Or (flo > 0.0 Andalso fhi < 0.0) Then
                        Dim midPt As Double = lo
                        Dim fmid As Double = 0.0
                        For iter As Integer = 1 To 100
                            ' Paso de falsa posición acotado o bisección segura
                            midPt = 0.5 * (lo + hi)
                            fmid = evalMathCallback1D_(fnRef, midPt)
                            If mathIsNan_(fmid) <> 0 Then Exit For
                            If Abs(fmid) <= tol Or Abs(hi - lo) * 0.5 <= tol Then
                                result->numVal = midPt
                                Exit For
                            End If
                            If (flo < 0.0 Andalso fmid < 0.0) Or (flo > 0.0 Andalso fmid > 0.0) Then
                                lo = midPt
                                flo = fmid
                            Else
                                hi = midPt
                                fhi = fmid
                            End If
                            result->numVal = midPt
                        Next
                    End If
                End If
            End If
            
            ' Probabilidad Normal y Función Error  
        Case "erf"
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathErf_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "erfc"
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathErfc_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "normpdf", "normcdf", "norminv"
            ' Sintaxis: normpdf(x, [mu], [sigma]), normcdf(x, [mu], [sigma]), norminv(p, [mu], [sigma])
            result->numVal = mathNan_()
            If fe->argCnt >= 1 Andalso fe->argCnt <= 3 Andalso a0 <> 0 Andalso a0->isNum <> 0 Then
                Dim muVal As Double = 0.0
                Dim sigVal As Double = 1.0
                Dim validParams As Boolean = True
                If fe->argCnt >= 2 Then
                    If a1 <> 0 Andalso a1->isNum <> 0 Then muVal = a1->numVal Else validParams = False
                End If
                If fe->argCnt = 3 Then
                    If a2 <> 0 Andalso a2->isNum <> 0 Then sigVal = a2->numVal Else validParams = False
                End If
                If validParams Then
                    Select Case fn
                    Case "normpdf" : result->numVal = mathNormPdf_(a0->numVal, muVal, sigVal)
                    Case "normcdf" : result->numVal = mathNormCdf_(a0->numVal, muVal, sigVal)
                    Case "norminv" : result->numVal = mathNormInv_(a0->numVal, muVal, sigVal)
                    End Select
                End If
            End If
            
            ' Probabilidad Discreta y Función Beta
        Case "beta"
            result->isNum = 1
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathBeta_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "lbeta"
            result->isNum = 1
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathLBeta_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "simpson"
            ' Sintaxis: simpson(@f, a, b [, n_subintervalos_par])
            result->isNum = 1
            result->numVal = mathNan_()
            If fe->argCnt >= 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                Dim fnRef As String = a0->strVal
                Dim limA As Double = a1->numVal
                Dim limB As Double = a2->numVal
                Dim nSteps As Integer = 1000
                If fe->argCnt >= 4 Then
                    Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                    If a3 <> 0 Andalso a3->isNum <> 0 Andalso a3->numVal >= 2 Then nSteps = Int(a3->numVal)
                End If
                If (nSteps And 1) <> 0 Then nSteps += 1 ' Simpson requiere número par de subintervalos
                
                Dim hStep As Double = (limB - limA) / Cdbl(nSteps)
                Dim fa As Double = evalMathCallback1D_(fnRef, limA)
                Dim fb As Double = evalMathCallback1D_(fnRef, limB)
                If mathIsNan_(fa) = 0 Andalso mathIsNan_(fb) = 0 Then
                    Dim suma As Double = fa + fb
                    Dim okSimp As Boolean = True
                    For k As Integer = 1 To nSteps - 1
                        Dim fVal As Double = evalMathCallback1D_(fnRef, limA + Cdbl(k) * hStep)
                        If mathIsNan_(fVal) <> 0 Then okSimp = False : Exit For
                        If (k And 1) <> 0 Then
                            suma += 4.0 * fVal
                        Else
                            suma += 2.0 * fVal
                        End If
                    Next
                    If okSimp Then result->numVal = (hStep / 3.0) * suma
                End If
            End If
        Case "binompdf"
            result->isNum = 1
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                result->numVal = mathBinomPdf_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "binomcdf"
            result->isNum = 1
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                result->numVal = mathBinomCdf_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "poisspdf"
            result->isNum = 1
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathPoissPdf_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "poisscdf"
            result->isNum = 1
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathPoissCdf_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
            
            ' Álgebra Vectorial y Proyecciones
        Case "lerp"
            result->isNum = 1
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                result->numVal = mathLerp_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "clamp"
            result->isNum = 1
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                result->numVal = mathClamp_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
            
            
        Case "empty"
            result->isBool = True
            If fe->argCnt >= 1 Andalso a0 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                ' 1. Si a0 es el nombre de un array existente, comprobar si upperBound < 0
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 Then
                    result->numVal = Iif(arr->upperBound < arr->lowerBound, 1, 0)
                Elseif Not a0->isNum Then
                    ' 2. Cadena vacía ""
                    result->numVal = Iif(Len(a0->strVal) = 0, 1, 0)
                Else
                    ' 3. Número igual a 0
                    result->numVal = Iif(a0->numVal = 0, 1, 0)
                End If
            Else
                result->numVal = 1
            End If
        Case "find"
            result->numVal = -1
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 And arr->dims = 1 And arr->upperBound >= arr->lowerBound Then
                    For k As Integer = 0 To arr->upperBound - arr->lowerBound
                        If arr->isStr Then
                            If arr->strData <> 0 Andalso arr->strData[k] = a1->strVal Then result->numVal = arr->lowerBound + k : Exit For
                        Else
                            If arr->numData <> 0 Andalso arr->numData[k] = a1->numVal Then result->numVal = arr->lowerBound + k : Exit For
                        End If
                    Next
                End If
            End If
        Case "count"
            result->numVal = 0
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = arrayCount_(g_arrays, arrN, (Not a1->isNum), a1->numVal, a1->strVal)
            End If
            
            ' --- Operaciones a nivel de bits (bitwise) ---
        Case "bitget"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim nVal As Ulongint = Culngint(Clngint(Fix(a0->numVal)))
                Dim bPos As Integer = Int(a1->numVal)
                If bPos >= 0 Andalso bPos < 64 Then
                    result->numVal = Iif(((nVal Shr bPos) And 1ULL) <> 0ULL, 1, 0)
                End If
            End If
            
        Case "bitset"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim nVal As Longint = Clngint(Fix(a0->numVal))
                Dim bPos As Integer = Int(a1->numVal)
                If bPos >= 0 Andalso bPos < 64 Then
                    result->numVal = Cdbl(nVal Or (1LL Shl bPos))
                Else
                    result->numVal = Cdbl(nVal)
                End If
            End If
            
        Case "bitclear"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim nVal As Longint = Clngint(Fix(a0->numVal))
                Dim bPos As Integer = Int(a1->numVal)
                If bPos >= 0 Andalso bPos < 64 Then
                    result->numVal = Cdbl(nVal And (Not (1LL Shl bPos)))
                Else
                    result->numVal = Cdbl(nVal)
                End If
            End If
            
        Case "bittoggle"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim nVal As Longint = Clngint(Fix(a0->numVal))
                Dim bPos As Integer = Int(a1->numVal)
                If bPos >= 0 Andalso bPos < 64 Then
                    result->numVal = Cdbl(nVal Xor (1LL Shl bPos))
                Else
                    result->numVal = Cdbl(nVal)
                End If
            End If
            
        Case "popcount"
            If a0 <> 0 Then
                Dim nVal As Ulongint = Culngint(Clngint(Fix(a0->numVal)))
                Dim bitsCnt As Integer = 0
                While nVal <> 0ULL
                    nVal = nVal And (nVal - 1ULL)
                    bitsCnt += 1
                Wend
                result->numVal = bitsCnt
            End If
            
        Case "iif"
            If fe->argCnt >= 3 Then
                Dim condVal As Boolean = evalCondition(fe->args[0])
                Dim chosenVal As ValueT Ptr = evaluate(Iif(condVal, fe->args[1], fe->args[2]))
                *result = *chosenVal
                'result->isNum = chosenVal->isNum
                'result->isBool = chosenVal->isBool
                'result->numVal = chosenVal->numVal
                'result->strVal = chosenVal->strVal
            Else
                Print "IIF requires 3 arguments: iif(condition, true_part, false_part)"
            End If
            
            ' --- F) Ficheros y Teclado ---
        Case "eof"
            result->isBool = True
            result->numVal = Iif(a0 <> 0 Andalso fileIsEof_(Int(a0->numVal)), 1, 0)
        Case "lof"
            If a0 <> 0 Then result->numVal = fileLof_(Int(a0->numVal))
        Case "tell", "loc", "seek"
            If a0 <> 0 Then result->numVal = fileTell_(Int(a0->numVal))
        Case "freefile"
            result->numVal = fileFreeChannel_()
        Case "fileexists"
            result->isBool = True
            result->numVal = Iif(a0 <> 0 Andalso fileExists_(a0->strVal), 1, 0)
        Case "inkey$", "inkey"
            result->isNum = False
            If g_BatchMode Then
                result->strVal = "enter"
                Exit Select ' (o Exit Function / según la estructura donde esté este Case)
            End If
            Dim rawKey As String = Inkey()
            ' Si se indicó tiempo máximo de espera en segundos: inkey$(0.5)
            If rawKey = "" Andalso a0 <> 0 Andalso a0->numVal > 0 Then
                Dim tEnd As Double = Timer + a0->numVal
                While Timer < tEnd
                    rawKey = Inkey()
                    If rawKey <> "" Then Exit While
                    Sleep 1, 1
                Wend
            End If
            If Len(rawKey) = 0 Then
                result->strVal = ""
            Elseif Len(rawKey) = 2 Andalso (Left(rawKey, 1) = Chr(255) Or Left(rawKey, 1) = Chr(0)) Then
                Select Case Asc(Mid(rawKey, 2, 1))
                Case 72 : result->strVal = "up"
                Case 80 : result->strVal = "down"
                Case 75 : result->strVal = "left"
                Case 77 : result->strVal = "right"
                Case 71 : result->strVal = "home"
                Case 79 : result->strVal = "end"
                Case 73 : result->strVal = "pgup"
                Case 81 : result->strVal = "pgdn"
                Case 83 : result->strVal = "del"
                Case 82 : result->strVal = "ins"
                Case Else : result->strVal = rawKey
                End Select
            Else
                Select Case Asc(rawKey)
                Case 27 : result->strVal = "esc"
                Case 13 : result->strVal = "enter"
                Case 8  : result->strVal = "backspace"
                Case 9  : result->strVal = "tab"
                Case Else : result->strVal = rawKey
                End Select
            End If
            
            ' --- G) Diccionarios clave-valor ---
        Case "dlen"
            If fe->argCnt >= 1 Then
                Dim dName As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = dictLen_(g_dicts, dName)
            End If
        Case "dhas", "keyexists"
            result->isBool = True
            If fe->argCnt >= 2 Andalso a1 <> 0 Then
                Dim dName As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = Iif(dictHasKey_(g_dicts, dName, a1->strVal), 1, 0)
            End If
        Case "dget$"
            result->isNum = False
            If fe->argCnt >= 2 Andalso a1 <> 0 Then
                Dim dName As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim d As DictItemT Ptr = dictFind_(g_dicts, dName)
                If d <> 0 Andalso dictHasKey_(g_dicts, dName, a1->strVal) Then
                    Dim rawV As String = mapGet_(d->mapPtr, a1->strVal)
                    Dim rP As Longint, rQ As Longint, cRe As Double, cIm As Double
                    If rDecode_(rawV, rP, rQ) Then
                        result->strVal = rFormat_(rP, rQ)
                    Elseif cDecode_(rawV, cRe, cIm) Then
                        result->strVal = cFormat_(cRe, cIm)
                    Else
                        result->strVal = rawV
                    End If
                Elseif a2 <> 0 Then
                    result->strVal = a2->strVal
                End If
            End If
        Case "dget"
            If fe->argCnt >= 2 Andalso a1 <> 0 Then
                Dim dName As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim d As DictItemT Ptr = dictFind_(g_dicts, dName)
                If d <> 0 Andalso dictHasKey_(g_dicts, dName, a1->strVal) Then
                    Dim rawV As String = mapGet_(d->mapPtr, a1->strVal)
                    Dim rP As Longint, rQ As Longint, cRe As Double, cIm As Double
                    If rDecode_(rawV, rP, rQ) Then
                        result->isRational = True : result->ratNum = rP : result->ratDen = rQ
                        result->numVal = Cdbl(rP) / Cdbl(rQ)
                    Elseif cDecode_(rawV, cRe, cIm) Then
                        result->isComplex = True : result->numVal = cRe : result->imagVal = cIm
                    Else
                        result->numVal = Val(rawV)
                    End If
                Elseif a2 <> 0 Then
                    result->numVal = a2->numVal
                End If
            End If
            
            ' --- H) Álgebra lineal y matrices (MX*) ---
        Case "mxdim"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxDim_(n0, Int(a1->numVal), Int(a2->numVal))
            End If
        Case "mxzeros"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxZeros_(n0, Int(a1->numVal), Int(a2->numVal))
            End If
        Case "mxones"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim r As Integer = Iif(a1 <> 0, Int(a1->numVal), -1)
                Dim c As Integer = Iif(a2 <> 0, Int(a2->numVal), -1)
                result->numVal = mxOnes_(n0, r, c)
            End If
        Case "mxid"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n As Integer = Iif(a1 <> 0, Int(a1->numVal), -1)
                result->numVal = mxId_(n0, n)
            End If
        Case "mxrnd"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim r As Integer = Iif(a1 <> 0, Int(a1->numVal), -1)
                Dim c As Integer = Iif(a2 <> 0, Int(a2->numVal), -1)
                result->numVal = mxRnd_(n0, r, c)
            End If
        Case "mxlinspace"
            If fe->argCnt >= 4 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxLinspace_(n0, a1->numVal, a2->numVal, Int(a3->numVal))
            End If
        Case "mxtrans"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxTrans_(n0, n1)
            End If
        Case "mxprod"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxProd_(n0, n1, n2)
            End If
        Case "mxpow"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxPow_(n0, Int(a1->numVal), n2)
            End If
        Case "mxtrace"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxTrace_(n0)
            End If
        Case "mxdet"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxDet_(n0)
            End If
        Case "mxinv"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxInv_(n0, n1)
            End If
        Case "mxrows"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxRowsCount_(arrayFind_(g_arrays, n0))
            End If
        Case "mxcolumns", "mxcols"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxColsCount_(arrayFind_(g_arrays, n0))
            End If
        Case "mxorder"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, n0)
                Dim r As Integer = mxRowsCount_(arr)
                Dim c As Integer = mxColsCount_(arr)
                result->numVal = Iif(r = c, r, 0)
            End If
        Case "mxsym"
            result->isBool = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim tol As Double = Iif(a1 <> 0, a1->numVal, 1e-9)
                result->numVal = mxSym_(n0, tol)
            End If
        Case "mxisum"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxInnerOp_(n0, False)
            End If
        Case "mxiprod"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxInnerOp_(n0, True)
            End If
        Case "mxadd"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxAddSub_(n0, n1, n2, 1)
            End If
        Case "mxsub"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxAddSub_(n0, n1, n2, -1)
            End If
        Case "mxscale"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxScale_(n0, a1->numVal, n2)
            End If
        Case "mxnorm"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxNorm_(n0)
            End If
        Case "mxdiag"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxDiag_(n0, n1)
            End If
        Case "mxsolve"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxSolve_(n0, n1, n2)
            End If
        Case "mxcopy"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxCopy_(n0, n1)
            End If
        Case "mxouter"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxOuter_(n0, n1, n2)
            End If
        Case "mxreshape"
            If fe->argCnt >= 4 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n3 As String = Iif(Cast(ExprTyp Ptr, fe->args[3])->typ = 2, Cast(VarExpr Ptr, fe->args[3])->nombre, a3->strVal)
                result->numVal = mxReshape_(n0, Int(a1->numVal), Int(a2->numVal), n3)
            End If
        Case "mxequal"
            result->isBool = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim tol As Double = Iif(a2 <> 0, a2->numVal, 1e-9)
                result->numVal = mxEqual_(n0, n1, tol)
            End If
        Case "mxdot"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxDot_(n0, n1)
            End If
        Case "mxrow"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxRow_(n0, Int(a1->numVal), n2)
            End If
        Case "mxcol"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxCol_(n0, Int(a1->numVal), n2)
            End If
        Case "mxhadamard"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxHadamard_(n0, n1, n2)
            End If
        Case "mxdivel"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxDivEl_(n0, n1, n2)
            End If
        Case "mxpowel"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxPowEl_(n0, a1->numVal, n2)
            End If
        Case "mxmin"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxMin_(n0)
            End If
        Case "mxmax"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxMax_(n0)
            End If
        Case "mxmean"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxMean_(n0)
            End If
        Case "mxrank"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxRank_(n0)
            End If
        Case "mxlu"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxLU_(n0, n1, n2)
            End If
        Case "mxqr"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxQR_(n0, n1, n2)
            End If
        Case "mxvander"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxVander_(n0, Int(a1->numVal), n2)
            End If
        Case "mxcholesky"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxCholesky_(n0, n1)
            End If
        Case "mxjacobi"
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxJacobi_(n0, n1, n2)
            End If
        Case "mxprint"
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim fmt As String = Iif(a1 <> 0, a1->strVal, "")
                mxPrint_(n0, fmt)
                result->numVal = 1
            End If
            
            ' Álgebra vectorial
        Case "dot", "dist", "angle"
            ' Sintaxis: dot(u(), v()), dist(u(), v()), angle(u(), v())
            result->numVal = mathNan_()
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Then
                Dim arrNU As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arrNV As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Select Case fn
                Case "dot"   : result->numVal = mxDot_(arrNU, arrNV)
                Case "dist"  : result->numVal = mxDist_(arrNU, arrNV)
                Case "angle" : result->numVal = mxAngle_(arrNU, arrNV)
                End Select
            End If
        Case "norm"
            ' Sintaxis: norm(u())
            result->numVal = mathNan_()
            If fe->argCnt = 1 Andalso a0 <> 0 Andalso a0->isNum = 0 Then
                Dim arrNU As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxNorm_(arrNU)
            End If
        Case "mxcross", "cross"
            ' Sintaxis: cross(u(), v(), res())
            result->isBool = 1
            result->numVal = 0.0
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Andalso a2->isNum = 0 Then
                Dim arrNU As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arrNV As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim destN As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = Iif(mxCross_(arrNU, arrNV, destN), -1.0, 0.0)
            End If
        Case "mxnormalize", "normalize"
            ' Sintaxis: normalize(u(), res())
            result->isBool = 1
            result->numVal = 0.0
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Then
                Dim arrNU As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim destN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = Iif(mxNormalize_(arrNU, destN), -1.0, 0.0)
            End If
            
            ' --- I) Números racionales exactos ---
        Case "rat"
            result->isRational = True
            If a0 <> 0 Then
                If a1 <> 0 Then
                    If a1->numVal > 0.0 Andalso a1->numVal < 1.0 Then
                        ' rat(x, tol): aproximación racional con tolerancia (estilo Julia rationalize)
                        rFromDouble_(a0->numVal, result->ratNum, result->ratDen, a1->numVal)
                    Else
                        ' rat(p, q): construcción exacta desde numerador y denominador enteros
                        result->ratNum = Clngint(a0->numVal)
                        result->ratDen = Clngint(a1->numVal)
                        rNormalize_(result->ratNum, result->ratDen)
                    End If
                Else
                    If a0->isRational Then
                        result->ratNum = a0->ratNum
                        result->ratDen = a0->ratDen
                    Else
                        rFromDouble_(a0->numVal, result->ratNum, result->ratDen)
                    End If
                End If
                result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
            End If
        Case "num"
            If a0 <> 0 Then result->numVal = Iif(a0->isRational, a0->ratNum, Fix(a0->numVal))
        Case "den"
            If a0 <> 0 Then result->numVal = Iif(a0->isRational, a0->ratDen, 1)
        Case "rinv"
            result->isRational = True
            If a0 <> 0 Then
                If a0->isRational Then
                    result->ratNum = a0->ratDen : result->ratDen = a0->ratNum
                Else
                    rFromDouble_(a0->numVal, result->ratDen, result->ratNum)
                End If
                rNormalize_(result->ratNum, result->ratDen)
                result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
            End If
        Case "rabs"
            If a0 <> 0 Then
                If a0->isRational Then
                    result->isRational = True
                    result->ratNum = Abs(a0->ratNum)
                    result->ratDen = a0->ratDen
                    result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
                Else
                    result->numVal = Abs(a0->numVal)
                End If
            End If
        Case "rmod"
            result->isRational = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint
                If a0->isRational Then p1 = a0->ratNum : q1 = a0->ratDen Else rFromDouble_(a0->numVal, p1, q1)
                If a1->isRational Then p2 = a1->ratNum : q2 = a1->ratDen Else rFromDouble_(a1->numVal, p2, q2)
                rMod_(p1, q1, p2, q2, result->ratNum, result->ratDen)
                result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
            End If
            
            ' --- J) Números complejos ---
        Case "complex"
            result->isComplex = True
            If a0 <> 0 Then result->numVal = a0->numVal
            If a1 <> 0 Then result->imagVal = a1->numVal
        Case "real"
            If a0 <> 0 Then result->numVal = a0->numVal
        Case "imag"
            If a0 <> 0 Then result->numVal = a0->imagVal
        Case "cabs"
            If a0 <> 0 Then result->numVal = cAbs_(a0->numVal, a0->imagVal)
        Case "carg"
            If a0 <> 0 Then result->numVal = Atan2(a0->imagVal, a0->numVal)
        Case "conj"
            result->isComplex = True
            If a0 <> 0 Then result->numVal = a0->numVal: result->imagVal = -a0->imagVal
        Case "rect"  ' Construye complejo desde forma polar (módulo r, ángulo phi en radianes)
            result->isComplex = True
            If a0 <> 0 Andalso a1 <> 0 Then
                result->numVal = a0->numVal * Cos(a1->numVal)
                result->imagVal = a0->numVal * Sin(a1->numVal)
            End If
        Case "cexp"
            result->isComplex = True
            If a0 <> 0 Then cExp_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "clog"
            result->isComplex = True
            If a0 <> 0 Then cLog_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "clog10"
            result->isComplex = True
            If a0 <> 0 Then cLog10_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "csqrt"
            result->isComplex = True
            If a0 <> 0 Then cSqrt_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "csin"
            result->isComplex = True
            If a0 <> 0 Then cSin_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "ccos"
            result->isComplex = True
            If a0 <> 0 Then cCos_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "ctan"
            result->isComplex = True
            If a0 <> 0 Then cTan_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "deg", "degrees"
            result->isNum = 1
            result->numVal = Iif(a0 <> 0 Andalso a0->isNum <> 0, mathDeg_(a0->numVal), mathNan_())
        Case "rad", "radians"
            result->isNum = 1
            result->numVal = Iif(a0 <> 0 Andalso a0->isNum <> 0, mathRad_(a0->numVal), mathNan_())
        Case "csinh"
            result->isComplex = True
            If a0 <> 0 Then cSinh_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "ccosh"
            result->isComplex = True
            If a0 <> 0 Then cCosh_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "ctanh"
            result->isComplex = True
            If a0 <> 0 Then cTanh_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "casin"
            result->isComplex = True
            If a0 <> 0 Then cAsin_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "cacos"
            result->isComplex = True
            If a0 <> 0 Then cAcos_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "catan"
            result->isComplex = True
            If a0 <> 0 Then cAtan_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "cpolar"
            ' Sintaxis: cpolar(z [, modo]) -> modo 0 = modulo (defecto), modo 1 = angulo (rad)
            result->isNum = 1
            If a0 <> 0 Then
                Dim modoPol As Integer = 0
                If fe->argCnt >= 2 Andalso a1 <> 0 Andalso a1->isNum <> 0 Then
                    modoPol = Int(a1->numVal)
                End If
                result->numVal = cPolar_(a0->numVal, a0->imagVal, modoPol)
            Else
                result->numVal = mathNan_()
            End If
            
            '
        Case "callfunc"
            If fe->argCnt >= 1 Andalso a0 <> 0 Then
                Dim callArgs(0 To 63) As ValueT Ptr
                Dim nCall As Integer = fe->argCnt - 1
                For k As Integer = 0 To nCall - 1
                    callArgs(k) = evaluate(fe->args[k + 1])
                Next
                Dim rPtr As ValueT Ptr = evalFuncRef_(a0->strVal, @callArgs(0), nCall)
                If rPtr <> 0 Then
                    result->isNum      = rPtr->isNum
                    result->isBool     = rPtr->isBool
                    result->isComplex  = rPtr->isComplex
                    result->isRational = rPtr->isRational
                    result->numVal     = rPtr->numVal
                    result->imagVal    = rPtr->imagVal
                    result->ratNum     = rPtr->ratNum
                    result->ratDen     = rPtr->ratDen
                    result->strVal     = rPtr->strVal
                    rPtr->strVal       = ""
                    Deallocate(rPtr)
                End If
            End If
            
        Case "reduce"
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 Andalso arr->dims = 1 Andalso arr->upperBound >= arr->lowerBound Then
                    Dim tot As Integer = arr->upperBound - arr->lowerBound + 1
                    Dim acc As ValueT
                    Dim startIdx As Integer = 0
                    If fe->argCnt >= 3 Then
                        Dim initV As ValueT Ptr = evaluate(fe->args[2])
                        acc = *initV
                    Else
                        acc.isNum = Not arr->isStr
                        If arr->isStr Then
                            acc.strVal = arr->strData[0]
                        Else
                            acc.numVal = arr->numData[0]
                            If arr->strData <> 0 Then
                                If rDecode_(arr->strData[0], acc.ratNum, acc.ratDen) Then acc.isRational = True
                                If cDecode_(arr->strData[0], acc.numVal, acc.imagVal) Then acc.isComplex = True
                            End If
                        End If
                        startIdx = 1
                    End If
                    For k As Integer = startIdx To tot - 1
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
                        Dim pairArgs(0 To 1) As ValueT Ptr
                        pairArgs(0) = @acc
                        pairArgs(1) = @elemV
                        Dim stepRes As ValueT Ptr = evalFuncRef_(a1->strVal, @pairArgs(0), 2)
                        If stepRes <> 0 Then
                            acc.isNum       = stepRes->isNum
                            acc.isBool      = stepRes->isBool
                            acc.isComplex   = stepRes->isComplex
                            acc.isRational  = stepRes->isRational
                            acc.numVal      = stepRes->numVal
                            acc.imagVal     = stepRes->imagVal
                            acc.ratNum      = stepRes->ratNum
                            acc.ratDen      = stepRes->ratDen
                            acc.strVal      = stepRes->strVal
                            stepRes->strVal = ""
                            Deallocate(stepRes)
                        End If
                    Next
                    *result = acc
                End If
            End If
            
            ' ---            
        Case "shell"
            result->isNum = 1
            'If a0 <> 0 Then
            '    result->numVal = sysShellExec_(a0->strVal)
            'Else
            '    result->numVal = -1
            'End If
            result->numVal = Iif(a0 <> 0, sysShellExec_(a0->strVal), -1)
        Case "exec$", "exec"
            result->isNum = 0
            'If a0 <> 0 Then
            '    result->strVal = sysExecCapture_(a0->strVal)
            'Else
            '    result->strVal = ""
            'End If
            result->strVal = Iif(a0 <> 0, sysExecCapture_(a0->strVal), "")
        Case "environ$", "environ"
            result->isNum = 0
            'If a0 <> 0 Then
            '    result->strVal = sysEnvironGet_(a0->strVal)
            'Else
            '    result->strVal = ""
            'End If
            result->strVal = Iif(a0 <> 0, sysEnvironGet_(a0->strVal), "")
            
            ' --- K) Funciones definidas por el usuario (FUNCTION) y acceso a arrays ---
        Case Else
            ' 1. Comprobar si es una FUNCTION definida por el usuario
            Dim userProcIdx As Integer = procFind_(fn)
            If userProcIdx >= 0 Andalso g_procs(userProcIdx).isFunc Then
                Dim nArgs As Integer = fe->argCnt
                If nArgs > 64 Then nArgs = 64
                Dim uArgCopies As ValueT Ptr = Callocate(Iif(nArgs > 0, nArgs, 1) * Sizeof(ValueT))
                Dim uArgs(0 To 63) As ValueT Ptr
                For ua As Integer = 0 To nArgs - 1
                    Dim tmpV As ValueT Ptr = evaluate(fe->args[ua])
                    If tmpV <> 0 Then
                        uArgCopies[ua].isNum      = tmpV->isNum
                        uArgCopies[ua].isBool     = tmpV->isBool
                        uArgCopies[ua].isComplex  = tmpV->isComplex
                        uArgCopies[ua].isRational = tmpV->isRational
                        uArgCopies[ua].numVal     = tmpV->numVal
                        uArgCopies[ua].imagVal    = tmpV->imagVal
                        uArgCopies[ua].ratNum     = tmpV->ratNum
                        uArgCopies[ua].ratDen     = tmpV->ratDen
                        uArgCopies[ua].strVal     = tmpV->strVal
                    End If
                    uArgs(ua) = @uArgCopies[ua]
                Next
                Dim fnRes As ValueT Ptr = callUserProc_(userProcIdx, @uArgs(0), nArgs)
                For ua As Integer = 0 To nArgs - 1
                    uArgCopies[ua].strVal = ""
                Next
                Deallocate(uArgCopies)
                If fnRes <> 0 Then
                    *result = *fnRes
                    Deallocate(fnRes)
                End If
                Return result
            End If
            
            ' 2. Comprobar si es acceso indexado a un array 1D o 2D
            Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, fn)
            If arr <> 0 Then
                If fe->argCnt <> arr->dims Or a0 = 0 Then
                    Print "Wrong number of dimensions for array: "; fn
                    Return result
                End If
                Dim idx1 As Integer = Int(a0->numVal)
                Dim idx2 As Integer = Iif(arr->dims = 2 And a1 <> 0, Int(a1->numVal), arr->lowerBound2)
                
                If idx1 < arr->lowerBound Or idx1 > arr->upperBound Or (arr->dims = 2 And (idx2 < arr->lowerBound2 Or idx2 > arr->upperBound2)) Then
                    Print "Subscript out of range: "; fn
                    Return result
                End If
                
                Dim rel1 As Integer = idx1 - arr->lowerBound
                Dim rel2 As Integer = idx2 - arr->lowerBound2
                Dim colsCount As Integer = arr->upperBound2 - arr->lowerBound2 + 1
                Dim linearIdx As Integer = Iif(arr->dims = 2, rel1 * colsCount + rel2, rel1)
                If arr->isStr Then
                    result->isNum = False
                    result->strVal = arr->strData[linearIdx]
                Else
                    result->isNum = True
                    result->numVal = arr->numData[linearIdx]
                    If arr->strData <> 0 Then
                        Dim rawElem As String = arr->strData[linearIdx]
                        If rDecode_(rawElem, result->ratNum, result->ratDen) Then
                            result->isRational = True
                            result->numVal = Iif(result->ratDen <> 0, Cdbl(result->ratNum) / Cdbl(result->ratDen), 0)
                        Elseif cDecode_(rawElem, result->numVal, result->imagVal) Then
                            result->isComplex = True
                        End If
                    End If
                End If
            Else
                Print "Unknown function or array: "; fn
            End If
        End Select
    End Select
    
    Return result
End Function
