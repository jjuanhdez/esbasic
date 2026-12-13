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

Private Function strIsNumeric_(s As String) As Boolean
    ' Acepta "123", "-1.5", ".5", "1e3" o "2.5E-4"
    Dim t As String = Trim(s)
    Dim ln As Integer = Len(t)
    If ln = 0 Then Return False
    
    Dim p As Integer = 1
    If Mid(t, 1, 1) = "+" Orelse Mid(t, 1, 1) = "-" Then p = 2
    If p > ln Then Return False
    
    Dim mantDigits As Integer = 0
    Dim expDigits As Integer = 0
    Dim hasDot As Boolean = False
    Dim hasExp As Boolean = False
    
    While p <= ln
        Dim c As String = Mid(t, p, 1)
        
        If c >= "0" Andalso c <= "9" Then
            If hasExp Then
                expDigits += 1
            Else
                mantDigits += 1
            End If
            p += 1
        Elseif c = "." Then
            If hasDot And hasExp Then Return False
            hasDot = True
            p += 1
        Elseif c = "e" Orelse c = "E" Then
            If hasExp Then Return False
            If mantDigits = 0 Then Return False
            hasExp = True
            p += 1
            If p <= ln Then
                If Mid(t, p, 1) = "+" Orelse Mid(t, p, 1) = "-" Then p += 1
            End If
        Else
            Return False
        End If
    Wend
    
    If mantDigits = 0 Then Return False
    If hasExp Andalso expDigits = 0 Then Return False
    
    Return True
End Function

' --- Declaraciones anticipadas ---
Declare Function evalCondition(expr As Any Ptr) As Boolean
'Declare Function evalFuncRef_(fnRefStr As String, argPtrs As ValueT Ptr Ptr, argCnt As Integer) As ValueT Ptr
Declare Function evaluate(expr As Any Ptr) As ValueT Ptr

' evalCondition: Evalúa cualquier expresión en contexto booleano (IF, WHILE, DO).
' Un número distinto de 0 o una cadena no vacía se consideran True.
Function evalCondition(expr As Any Ptr) As Boolean
    Dim cond As ValueT Ptr = evaluate(expr)
    ' Si hubo un error durante la evaluación, no seguir evaluando.
    If g_evalError Then Return False
    ' Protección adicional frente a un resultado nulo.
    If cond = 0 Then
        evalError_("Internal error: evaluate() returned NULL in condition")
        Return False
    End If
    
    If cond->isNum Then
        Return (cond->numVal <> 0)
    Else
        Return (Len(cond->strVal) > 0)
    End If
    
    Return False
End Function

Declare Sub freeExpr_(expr As Any Ptr)
' evalFuncRef_: Invoca una referencia funcional FNnombre, lambda o
' función de usuario sobre un vector de punteros a ValueT.
Function evalFuncRef_(fnRefStr As String, argPtrs As ValueT Ptr Ptr, argCnt As Integer) As ValueT Ptr
    ' Si ya hay un error activo, devolver un resultado neutro sin evaluar.
    If g_evalError Then
        Dim errResult As ValueT Ptr = Callocate(Sizeof(ValueT))
        If errResult <> 0 Then
            errResult->isNum = True
            errResult->numVal = 0
        End If
        Return errResult
    End If
    
    Dim fnName As String = Lcase(Trim(fnRefStr))
    If Len(fnName) = 0 Then
        evalError_("Empty function reference in FN call")
        Dim errResult As ValueT Ptr = Callocate(Sizeof(ValueT))
        If errResult <> 0 Then errResult->isNum = True : errResult->numVal = 0
        Return errResult
    End If
    If Left(fnName, 5) = "__fn:" Then fnName = Mid(fnName, 6)
    
    ' 1. Buscar en funciones de usuario y lambdas registradas (g_procs)
    Dim pIdx As Integer = procFind_(fnName)
    If pIdx >= 0 Then
        Dim ur As ValueT Ptr = callUserProc_(pIdx, argPtrs, argCnt)
        If ur = 0 Then Return 0
        
        Dim hr As ValueT Ptr = Callocate(Sizeof(ValueT))
        If hr = 0 Then Return ur
        
        hr->isNum      = ur->isNum
        hr->isBool     = ur->isBool
        hr->isComplex  = ur->isComplex
        hr->isRational = ur->isRational
        hr->numVal     = ur->numVal
        hr->imagVal    = ur->imagVal
        hr->ratNum     = ur->ratNum
        hr->ratDen     = ur->ratDen
        hr->strVal     = ur->strVal
        Return hr
    End If
    
    ' 2. Si es una función integrada estándar (sin, cos, abs, sqr, cabs, etc.), delegar en evaluate()
    Dim fakeCall As FuncExpr Ptr = Callocate(Sizeof(FuncExpr))
    If fakeCall = 0 Then
        evalError_("Out of memory in function reference call")
        Dim errRes As ValueT Ptr = Callocate(Sizeof(ValueT))
        If errRes <> 0 Then errRes->isNum = True : errRes->numVal = 0
        Return errRes
    End If
    fakeCall->bbase.typ = 4
    fakeCall->nombre = fnName
    ''fakeCall->argCnt = Iif(argCnt > 16, 16, argCnt) 'eliminamos el límite de 16 argumentos
    fakeCall->argCnt = argCnt
    If argCnt > 0 Then
        fakeCall->args = Callocate(argCnt * Sizeof(Any Ptr))
        If fakeCall->args = 0 Then
            fakeCall->nombre = ""
            Deallocate(fakeCall)
            evalError_("Out of memory allocating function arguments")
            Return 0
        End If
        fakeCall->argCap = argCnt
    End If
    
    For k As Integer = 0 To fakeCall->argCnt - 1
        Dim v As ValueT Ptr = argPtrs[k]
        If v = 0 Then
            Dim ne As NumberExpr Ptr = Callocate(Sizeof(NumberExpr))
            If ne = 0 Then evalError_("Out of memory in function reference argument"): Exit For
            ne->bbase.typ = 0: ne->valor = 0
            fakeCall->args[k] = ne
        Elseif v->isRational Then
            Dim re As RationalExpr Ptr = Callocate(Sizeof(RationalExpr))
            If re = 0 Then evalError_("Out of memory in function reference argument"): Exit For
            re->bbase.typ = 7: re->num = v->ratNum: re->den = v->ratDen
            fakeCall->args[k] = re
        Elseif v->isComplex Then
            Dim ce As ComplexExpr Ptr = Callocate(Sizeof(ComplexExpr))
            If ce = 0 Then evalError_("Out of memory in function reference argument"): Exit For
            ce->bbase.typ = 6: ce->re = v->numVal: ce->im = v->imagVal
            fakeCall->args[k] = ce
        Elseif v->isNum Then
            Dim ne As NumberExpr Ptr = Callocate(Sizeof(NumberExpr))
            If ne = 0 Then evalError_("Out of memory in function reference argument"): Exit For
            ne->bbase.typ = 0: ne->valor = v->numVal
            fakeCall->args[k] = ne
        Else
            Dim se As StringExpr Ptr = Callocate(Sizeof(StringExpr))
            If se = 0 Then evalError_("Out of memory in function reference argument"): Exit For
            se->bbase.typ = 1: se->valor = v->strVal
            fakeCall->args[k] = se
        End If
    Next
    
    If g_evalError Then
        For k As Integer = 0 To fakeCall->argCnt - 1
            If fakeCall->args[k] <> 0 Then
                If Cast(ExprTyp Ptr, fakeCall->args[k])->typ = 1 Then
                    Cast(StringExpr Ptr, fakeCall->args[k])->valor = ""
                End If
                Deallocate(fakeCall->args[k])
            End If
        Next
        If fakeCall->args <> 0 Then Deallocate(fakeCall->args)
        fakeCall->nombre = ""
        Deallocate(fakeCall)
        Return 0
    End If
    
    Dim evalRes As ValueT Ptr = evaluate(fakeCall)
    
    Dim heapRes As ValueT Ptr = Callocate(Sizeof(ValueT))
    If heapRes = 0 Then
        For k As Integer = 0 To fakeCall->argCnt - 1
            If fakeCall->args[k] <> 0 Then
                If Cast(ExprTyp Ptr, fakeCall->args[k])->typ = 1 Then
                    Cast(StringExpr Ptr, fakeCall->args[k])->valor = ""
                End If
                Deallocate(fakeCall->args[k])
            End If
        Next
        If fakeCall->args <> 0 Then Deallocate(fakeCall->args)
        fakeCall->nombre = ""
        Deallocate(fakeCall)
        ' Liberar fakeCall y sus argumentos antes de salir
        evalError_("Out of memory copying function result")
        Return 0
    End If
    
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
    Else
        heapRes->isNum = True
        heapRes->numVal = 0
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

' evalFuncRef_ sí resuelve funciones de usuario y lambdas.
Private Function evalDerivFn_(fnRef As String, x As Double) As Double
    Dim arg As ValueT
    arg.isNum = True
    arg.isBool = False
    arg.numVal = x
    arg.strVal = ""
    
    Dim args(0 To 0) As ValueT Ptr
    args(0) = @arg
    
    Dim r As ValueT Ptr = evalFuncRef_(fnRef, @args(0), 1)
    If r = 0 Then Return mathNan_()
    
    If r->isNum Then
        Return r->numVal
    End If
    
    Return mathNan_()
End Function

' evalMathCallback1D: Evalúa f(x) para funciones usadas en cálculo numérico.
' Se utiliza en TRAPZ, DERIV, ROOT y SIMPSON.
' Devuelve NaN si f(x) no produce un número o si ocurre un error.
Private Function evalMathCallback1D(fnRef As String, x As Double) As Double
    Dim argVal As ValueT
    
    argVal.isNum      = True
    argVal.isBool     = False
    argVal.isComplex  = False
    argVal.isRational = False
    argVal.numVal     = x
    argVal.imagVal    = 0.0
    argVal.ratNum     = 1
    argVal.ratDen     = 1
    argVal.strVal     = ""
    
    Dim argPtr As ValueT Ptr = @argVal
    ' Invocar la función, lambda o referencia FN indicada
    Dim resPtr As ValueT Ptr = evalFuncRef_(fnRef, @argPtr, 1)
    
    ' Si la función callback produjo un error, no continuar la integración
    If evalHasError_() Then
        '''If resPtr <> 0 Then resPtr->strVal = "" : Deallocate(resPtr)
        Return mathNan_()
    End If
    'If g_evalError Then
    '    ' Propagar el error sin intentar usar un resultado inválido.
    '    If resPtr <> 0 Then Deallocate(resPtr)
    '    Return outVal
    'End If
    Dim outVal As Double = mathNan_
    
    If resPtr <> 0 Then
        If resPtr->isNum Then
            outVal = resPtr->numVal
        Else
            evalError_("Callback function did not return a number: " & fnRef)
        End If
        'resPtr->strVal = ""
        'Deallocate(resPtr)
    Else
        evalError_("Callback function returned NULL: " & fnRef)
    End If
    
    Return outVal
End Function

Private Function dictArgName_(v As ValueT Ptr, expr As Any Ptr) As String
    If expr <> 0 Andalso Cast(ExprTyp Ptr, expr)->typ = 2 Then
        Return Trim(Cast(VarExpr Ptr, expr)->nombre)
    End If
    If v <> 0 Then Return v->strVal
    Return ""
End Function

' evaluate: Evaluador principal del AST de expresiones.
' Utiliza un pool circular de 4093 slots ValueT para evitar fragmentación
' de memoria en subexpresiones anidadas y recursividad profunda.
Function evaluate(expr As Any Ptr) As ValueT Ptr
    Static pool(0 To 4095) As ValueT
    Static idx As Integer: idx = (idx + 1) And 4095
    
    Dim result As ValueT Ptr = @pool(idx)   
    ' Reinicio completo del slot reutilizado
    result->isNum = False
    result->isBool = False
    result->isComplex = False
    result->isRational = False
    result->ratNum = 0
    result->ratDen = 1
    result->numVal = 0.0
    result->strVal = ""
    result->imagVal = 0.0
    
    ' Si ya hay un error activo, devolver inmediatamente un valor neutro.
    ' Esto evita evaluar más subexpresiones después de un fallo.
    If g_evalError Then
        result->isNum = True
        result->isBool = False
        result->isComplex = False
        result->isRational = False
        result->ratNum = 0
        result->ratDen = 1
        result->numVal = 0
        result->strVal = ""
        result->imagVal = 0.0
        Return result
    End If
    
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
        result->isNum = True
        result->isBool = True
        result->numVal = Iif(Cast(BoolExpr Ptr, expr)->valor, -1.0, 0.0)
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
        If re->den = 0 Then
            evalError_("Division by zero in rational literal")
            Return result
        End If
        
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
        
        'result->isNum = False
        'result->isBool = False
        'result->isComplex = False
        'result->isRational = False
        'result->strVal = ""
        'result->imagVal = 0.0
        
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
            '    result->isNum = True : result->numVal = -1.0 : Return result
            'Case "false"
            '    result->isNum = True : result->numVal = 0.0 : Return result
            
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
            /'
        Case "hplanck"
            result->isNum = True
            result->numVal = 6.62607015e-34
            Return result
            
        Case "kboltz"
            result->isNum = True
            result->numVal = 1.380649e-23
            Return result
            
        Case "hfaraday"
            result->isNum = True
            result->numVal = 96485.33212
            Return result
            
        Case "navogadro"
            result->isNum = True
            result->numVal = 6.02214076e23
            Return result
            
        Case "rgas"
            result->isNum = True
            result->numVal = 8.31446261815324
            Return result
            '/
            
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
            result->isNum = False  ' True
            'result->numVal = 0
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
        
        ' Referencia funcional FN...
        If Left(storedStr, 5) = "__FN:" Then
            result->isNum = False
            result->strVal = storedStr
            Return result
        End If
        
        '' Si el identificador corresponde a un array existente (o a un alias activo),
        '' devolver su nombre para poder pasarlo por referencia a SUB o FUNCTION
        ' Array o alias de array: devolver su nombre
        If arrayFind_(g_arrays, varName) <> 0 Then
            result->isNum = False
            result->strVal = varName
            Return result
        End If       
        
        ' Instancia de TYPE: devolver su nombre
        Dim structType As String = mapGet_(g_varTypes, Lcase(varName))
        If Len(structType) > 0 Then
            result->isNum = False
            result->isBool = False
            result->isComplex = False
            result->isRational = False
            result->strVal = varName
            result->numVal = 0.0
            result->imagVal = 0.0
            Return result
        End If
        
        '' 3. Variable normal almacenada en g_vars
        Dim varValue As String = mapGet_(g_vars, varName)
        Dim isStrVar As Boolean = (Right(varName, 1) = "$") Orelse (g_strVars <> 0 Andalso mapGet_(g_strVars, Lcase(varName)) = "1")
        
        If isStrVar Then
            result->isNum = False
            result->strVal = mapGet_(g_vars, varName)
            '    Return result
            'End If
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
                result->numVal = Iif(Lcase(varValue) = "true", -1.0, 0.0)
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
            result->numVal = Iif(Not bRight, -1.0, 0.0)
            Return result
        End If
        ' Operador unario bit a bit BNOT (complemento a 1 en 64 bits)
        If opStr = "bnot" Then
            Dim rightVal As ValueT Ptr = evaluate(op->dcha)
            If Not rightVal->isNum Then
                evalError_("Type mismatch: BNOT requires a numeric operand")
                Return result
            End If
            
            result->isNum = True
            result->numVal = Cdbl(Not Clngint(Fix(rightVal->numVal)))
            Return result
        End If
        
        Dim leftVal As ValueT Ptr = evaluate(op->izda)
        Dim rightVal As ValueT Ptr = evaluate(op->dcha)
        
        ' Operadores binarios a nivel de bits (64-bit Longint)
        If opStr = "shl" Orelse opStr = "shr" Orelse opStr = "band" Orelse opStr = "bor" Orelse opStr = "bxor" Then
            If (Not leftVal->isNum) Orelse (Not rightVal->isNum) Then
                evalError_("Type mismatch: bitwise operators require numeric operands")
                Return result
            End If
            Dim aInt As Longint = Clngint(Fix(leftVal->numVal))
            Dim bInt As Longint = Clngint(Fix(rightVal->numVal))
            
            result->isNum = True
            
            Select Case opStr
            Case "shl"
                If bInt < 0 Orelse bInt >= 64 Then result->numVal = 0 Else result->numVal = Cdbl(aInt Shl bInt)
            Case "shr"
                If bInt < 0 Orelse bInt >= 64 Then result->numVal = 0 Else result->numVal = Cdbl(Culngint(aInt) Shr bInt)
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
            Dim p1 As Longint, q1 As Longint
            Dim p2 As Longint, q2 As Longint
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
                result->numVal = Iif(p1 = p2 Andalso q1 = q2, -1.0, 0.0)
                'result->numVal = Iif(Cdbl(p1) * Cdbl(q2) = Cdbl(p2) * Cdbl(q1), -1.0, 0.0)
                Return result
            Case "<>"
                result->isNum = True: result->isBool = True
                result->numVal = Iif(p1 <> p2 Orelse q1 <> q2, -1.0, 0.0)
                Return result
            Case "<"
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Cdbl(p1) * Cdbl(q2) < Cdbl(p2) * Cdbl(q1), -1.0, 0.0)
                Return result
            Case ">"
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Cdbl(p1) * Cdbl(q2) > Cdbl(p2) * Cdbl(q1), -1.0, 0.0)
                Return result
            Case "<="
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Cdbl(p1) * Cdbl(q2) <= Cdbl(p2) * Cdbl(q1), -1.0, 0.0)
                Return result
            Case ">="
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Cdbl(p1) * Cdbl(q2) >= Cdbl(p2) * Cdbl(q1), -1.0, 0.0)
                Return result
            End Select
        End If
        ' ---> FIN DEL BLOQUE RACIONAL <---
        
        ' ---> BLOQUE DE OPERACIONES COMPLEJAS <---
        ' B) Aritmética y comparaciones entre números complejos (a + bi)
        If leftVal->isComplex Orelse rightVal->isComplex Then
            Dim r1 As Double = leftVal->numVal,  i1 As Double = leftVal->imagVal
            Dim r2 As Double = rightVal->numVal, i2 As Double = rightVal->imagVal
            Select Case opStr
            Case "+"
                result->isNum = True: result->isComplex = True
                result->numVal = r1 + r2: result->imagVal = i1 + i2
                Return result
            Case "-"
                result->isNum = True: result->isComplex = True
                result->numVal = r1 - r2: result->imagVal = i1 - i2
                Return result
            Case "*"
                result->isNum = True: result->isComplex = True
                cMul_(r1, i1, r2, i2, result->numVal, result->imagVal)
                Return result
            Case "/"
                result->isNum = True: result->isComplex = True
                cDiv_(r1, i1, r2, i2, result->numVal, result->imagVal)
                Return result
            Case "^"
                result->isNum = True: result->isComplex = True
                cPow_(r1, i1, r2, i2, result->numVal, result->imagVal)
                Return result
            Case "="
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Abs(r1 - r2) < 1e-12 Andalso Abs(i1 - i2) < 1e-12, -1.0, 0.0)
                Return result
            Case "<>"
                result->isNum = True: result->isBool = True
                result->numVal = Iif(Abs(r1 - r2) >= 1e-12 Orelse Abs(i1 - i2) >= 1e-12, -1.0, 0.0)
                Return result
            End Select
        End If
        ' ---> FIN DEL BLOQUE COMPLEJO <---
        
        If leftVal->isComplex Orelse rightVal->isComplex Then
            evalError_("Type mismatch: operator '" & opStr & "' not supported for complex numbers")
            Return result
        End If
        
        ' C) Operadores estándar sobre números reales y cadenas
        Dim needsNumeric As Boolean = _
        (opStr = "-" Orelse opStr = "*" Orelse opStr = "^" Orelse _
        opStr = "\" Orelse opStr = "mod" Orelse _
        opStr = "<" Orelse opStr = ">" Orelse opStr = "<=" Orelse opStr = ">=")
        
        If needsNumeric Then
            If (Not leftVal->isNum) Orelse (Not rightVal->isNum) Then
                evalError_("Type mismatch: numeric operands required for '" & opStr & "'")
                Return result
            End If
        End If
        
        Select Case opStr
        
        Case "&"
            If leftVal->isNum Or rightVal->isNum Then
                evalError_("Type mismatch: '&' operator requires string operands")
                Return result
            End If
            result->isNum = False
            result->strVal = leftVal->strVal & rightVal->strVal
        Case "+"
            If leftVal->isNum And rightVal->isNum Then
                result->isNum = True: result->isBool = False
                result->numVal = leftVal->numVal + rightVal->numVal
            Elseif (Not leftVal->isNum) And (Not rightVal->isNum) Then
                result->isNum = False
                result->strVal = leftVal->strVal & rightVal->strVal
            Else
                evalError_("Type mismatch: cannot mix number and string with '+'")
                Return result
            End If
        Case "-"
            result->isNum = True: result->isBool = False
            result->numVal = leftVal->numVal - rightVal->numVal
        Case "*"
            result->isNum = True: result->isBool = False
            result->numVal = leftVal->numVal * rightVal->numVal
        Case "/"
            result->isNum = True: result->isBool = False
            result->isComplex = False: result->isRational = False
            If rightVal->numVal = 0 Then
                If leftVal->numVal = 0 Then
                    ' 0 / 0 -> NaN
                    result->numVal = mathNan_()
                Elseif leftVal->numVal > 0 Then
                    ' n / 0 -> +Inf
                    result->numVal = mathInf_()
                Else
                    ' n / 0 -> -Inf
                    result->numVal = -mathInf_()
                End If
            Else
                result->numVal = leftVal->numVal / rightVal->numVal
            End If
        Case "^"
            result->isNum = True
            result->numVal = leftVal->numVal ^ rightVal->numVal            
        Case "\"
            Dim den As Longint = Clngint(Fix(rightVal->numVal))
            If den = 0 Then
                evalError_("Division by zero in integer division (\)")
                result->numVal = 0
            Else
                result->isNum = True
                result->numVal = Cdbl(Clngint(Fix(leftVal->numVal)) \ den)
            End If
            
        Case "mod"
            Dim den As Longint = Clngint(Fix(rightVal->numVal))
            If den = 0 Then
                evalError_("Division by zero in MOD")
                result->numVal = 0
            Else
                result->isNum = True
                result->numVal = Cdbl(Clngint(Fix(leftVal->numVal)) Mod den)
            End If
        Case "<"
            result->isNum = True: result->isBool = True
            result->numVal = Iif(leftVal->numVal < rightVal->numVal, -1.0, 0.0)
        Case ">"
            result->isNum = True: result->isBool = True
            result->numVal = Iif(leftVal->numVal > rightVal->numVal, -1.0, 0.0)
        Case "<="
            result->isNum = True: result->isBool = True
            result->numVal = Iif(leftVal->numVal <= rightVal->numVal, -1.0, 0.0)
        Case ">="
            result->isNum = True: result->isBool = True
            result->numVal = Iif(leftVal->numVal >= rightVal->numVal, -1.0, 0.0)
        Case "="
            result->isNum = True: result->isBool = True
            If leftVal->isBool Orelse rightVal->isBool Then
                result->numVal = Iif((leftVal->numVal <> 0) = (rightVal->numVal <> 0), -1.0, 0.0)
            Elseif leftVal->isNum And rightVal->isNum Then
                result->numVal = Iif(leftVal->numVal = rightVal->numVal, -1.0, 0.0)
            Else
                result->numVal = Iif(leftVal->strVal = rightVal->strVal, -1.0, 0.0)
            End If
            'If leftVal->isNum And rightVal->isNum Then
            '    result->numVal = Iif(leftVal->numVal = rightVal->numVal, -1.0, 0.0)
            'Else
            '    result->numVal = Iif(leftVal->strVal = rightVal->strVal, -1.0, 0.0)
            'End If
        Case "<>"
            result->isNum = True: result->isBool = True
            'If leftVal->isNum And rightVal->isNum Then
            '    result->numVal = Iif(leftVal->numVal <> rightVal->numVal, -1.0, 0.0)
            'Else
            '    result->numVal = Iif(leftVal->strVal <> rightVal->strVal, -1.0, 0.0)
            'End If
            If leftVal->isBool Orelse rightVal->isBool Then
                result->numVal = Iif((leftVal->numVal <> 0) <> (rightVal->numVal <> 0), -1.0, 0.0)
            Elseif leftVal->isNum And rightVal->isNum Then
                result->numVal = Iif(leftVal->numVal <> rightVal->numVal, -1.0, 0.0)
            Else
                result->numVal = Iif(leftVal->strVal <> rightVal->strVal, -1.0, 0.0)
            End If
        Case "and"
            Dim bLeft  As Boolean = Iif(leftVal->isNum, leftVal->numVal <> 0, Len(Trim(leftVal->strVal)) > 0)
            Dim bRight As Boolean = Iif(rightVal->isNum, rightVal->numVal <> 0, Len(Trim(rightVal->strVal)) > 0)
            result->isNum = True: result->isBool = True
            result->numVal = Iif(bLeft Andalso bRight, -1.0, 0.0)
        Case "or"
            Dim bLeft  As Boolean = Iif(leftVal->isNum, leftVal->numVal <> 0, Len(Trim(leftVal->strVal)) > 0)
            Dim bRight As Boolean = Iif(rightVal->isNum, rightVal->numVal <> 0, Len(Trim(rightVal->strVal)) > 0)
            result->isNum = True: result->isBool = True
            result->numVal = Iif(bLeft Orelse bRight, -1.0, 0.0)
        Case "xor"
            Dim bLeft  As Boolean = Iif(leftVal->isNum, leftVal->numVal <> 0, Len(Trim(leftVal->strVal)) > 0)
            Dim bRight As Boolean = Iif(rightVal->isNum, rightVal->numVal <> 0, Len(Trim(rightVal->strVal)) > 0)
            result->isNum = True: result->isBool = True
            result->numVal = Iif(bLeft Xor bRight, -1.0, 0.0)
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
            result->isNum = True : result->isBool = False
            If a0 = 0 Then
                evalError_("LEN requires one argument")
            Elseif a0->isNum Then
                evalError_("Type mismatch: LEN requires a string")
            Else
                result->numVal = Len(a0->strVal)
            End If
        Case "left$"
            result->isNum = False
            If a0 = 0 Orelse a1 = 0 Then
                evalError_("LEFT$ requires two arguments")
                Return result
            End If
            If a0->isNum Orelse (Not a1->isNum) Then
                evalError_("Type mismatch: LEFT$(string$, count)")
                Return result
            End If
            result->strVal = strLeft_(a0->strVal, Int(a1->numVal))
        Case "right$"
            result->isNum = False
            If a0 = 0 Orelse a1 = 0 Then
                evalError_("RIGHT$ requires two arguments")
                Return result
            End If
            If a0->isNum Orelse (Not a1->isNum) Then
                evalError_("Type mismatch: RIGHT$(string$, count)")
                Return result
            End If
            result->strVal = strRight_(a0->strVal, Int(a1->numVal))
        Case "mid$"
            result->isNum = False
            If a0 = 0 Orelse a1 = 0 Then
                evalError_("MID$ requires at least two arguments")
                Return result
            End If
            If a0->isNum Orelse (Not a1->isNum) Then
                evalError_("Type mismatch: MID$(string$, start [, length])")
                Return result
            End If
            Dim lengthVal As Integer = -1
            If a2 <> 0 Then
                If Not a2->isNum Then
                    evalError_("MID$ length must be numeric")
                    Return result
                End If
                lengthVal = Int(a2->numVal)
            End If
            result->strVal = strMid_(a0->strVal, Int(a1->numVal), lengthVal)
            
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
            If a0 = 0 Orelse a1 = 0 Then evalError_("WORD$ requires a string and an index"): Return result
            If a0->isNum Orelse (Not a1->isNum) Then evalError_("Type mismatch: WORD$(string$, index [, separator$])"): Return result
            Dim sep As String = " "
            If a2 <> 0 Then
                If a2->isNum Then evalError_("WORD$ separator must be a string"): Return result
                If Len(a2->strVal) > 0 Then sep = a2->strVal
            End If
            result->strVal = strWord_(a0->strVal, Int(a1->numVal), sep)
        Case "join$"  ' Une elementos de un array en una cadena: JOIN$(array [, sep$])
            result->isNum = False
            If fe->argCnt < 1 Orelse a0 = 0 Then evalError_("JOIN$ requires an array and an optional separator"): Return result
            Dim arrName As String
            If Cast(ExprTyp Ptr, fe->args[0])->typ = 2 Then
                arrName = Trim(Cast(VarExpr Ptr, fe->args[0])->nombre)
            Else
                If a0->isNum Then evalError_("JOIN$ requires an array name or a string"): 
                arrName = Trim(a0->strVal)
            End If
            If Len(arrName) = 0 Then evalError_("JOIN$ received an empty array name"): Return result
            If arrayFind_(g_arrays, arrName) = 0 Then evalError_("JOIN$: array not found: " & arrName): Return result
            Dim sep As String = ""
            If a1 <> 0 Then
                If a1->isNum Then evalError_("JOIN$ separator must be a string"): Return result
                sep = a1->strVal
            End If
            result->strVal = strJoin_(arrName, sep)
            
        Case "format$"
            ' Formateo de valores como cadena: FORMAT$(valor, plantilla$)
            ' Usa los mismos especificadores que PRINT USING, pero devuelve un String
            result->isNum = False
            If a0 <> 0 Andalso a1 <> 0 Then
                result->strVal = Iif(a0->isNum, strFormat_(a0->numVal, a1->strVal), a0->strVal)
            End If
            ' Búsqueda y manipulación avanzada de cadenas
        Case "instr"
            ' Admite instr(cadena$, sub$) e instr(inicio, cadena$, sub$)
            result->isNum = True
            If fe->argCnt >= 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim startP As Integer = Int(a0->numVal)
                result->numVal = Iif(startP >= 1, Instr(startP, a1->strVal, a2->strVal), 0)
            Elseif a0 <> 0 Andalso a1 <> 0 Then
                result->numVal = Instr(a0->strVal, a1->strVal)
            End If    
        Case "rinstr", "instrrev"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim stPos As Integer = Iif(a2 <> 0, Int(a2->numVal), 0)
                result->numVal = strRinstr_(a0->strVal, a1->strVal, stPos)
            End If
        Case "ucase$"
            result->isNum = False
            If a0 = 0 Then
                evalError_("UCASE$ requires one argument")
            Elseif a0->isNum Then
                evalError_("Type mismatch: UCASE$ requires a string")
            Else
                result->strVal = Ucase(a0->strVal)
            End If
        Case "lcase$"
            result->isNum = False
            If a0 = 0 Then
                evalError_("LCASE$ requires one argument")
            Elseif a0->isNum Then
                evalError_("Type mismatch: LCASE$ requires a string")
            Else
                result->strVal = Lcase(a0->strVal)
            End If
        Case "trim$"
            result->isNum = False
            If a0 = 0 Then
                evalError_("TRIM$ requires one argument")
            Elseif a0->isNum Then
                evalError_("Type mismatch: TRIM$ requires a string")
            Else
                result->strVal = Trim(a0->strVal)
            End If
        Case "ltrim$"
            result->isNum = False
            If a0 = 0 Then
                evalError_("LTRIM$ requires one argument")
            Elseif a0->isNum Then
                evalError_("Type mismatch: LTRIM$ requires a string")
            Else
                result->strVal = Ltrim(a0->strVal)
            End If
        Case "rtrim$"
            result->isNum = False
            If a0 = 0 Then
                evalError_("RTRIM$ requires one argument")
            Elseif a0->isNum Then
                evalError_("Type mismatch: RTRIM$ requires a string")
            Else
                result->strVal = Rtrim(a0->strVal)
            End If
            
        Case "chr$"
            result->isNum = False
            If a0 <> 0 Then
                Dim code As Integer = Int(a0->numVal)
                If code < 0 Or code > 255 Then
                    evalError_("Illegal function call in CHR$ (0..255)")
                Else
                    result->strVal = Chr(code)
                End If
            End If
        Case "asc"
            result->isNum = True
            If a0 <> 0 Then
                If Len(a0->strVal) = 0 Then
                    evalError_("Illegal function call in ASC (empty string)")
                Else
                    result->numVal = Asc(a0->strVal)
                End If
            End If
        Case "val", "cnum"
            result->isNum = True
            If a0 <> 0 Then
                result->numVal = Iif(a0->isNum, a0->numVal, Val(a0->strVal))
            End If
        Case "str$"
            result->isNum = False
            ' En BASIC clásico, Str$ deja un espacio delante si el número es >= 0
            If a0 = 0 Then
                evalError_("STR$ requires one argument")
            Elseif Not a0->isNum Then
                result->strVal = a0->strVal
            Else
                result->strVal = Str(a0->numVal)
            End If                
        Case "string$"  ' STRING(n, patron)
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
            If a0 = 0 Orelse (Not a0->isNum) Then evalError_("BIN$ requires a numeric argument"): Return result
            If mathIsNan_(a0->numVal) Orelse mathIsInf_(a0->numVal) Then evalError_("BIN$ cannot convert NaN or Inf"): Return result
            If Abs(a0->numVal) > 9.2e18 Then evalError_("BIN$ argument out of range"): Return result
            Dim n As Longint = Clngint(Fix(a0->numVal))
            If a1 <> 0 Then
                If Not a1->isNum Then evalError_("BIN$ width must be numeric"): Return result
                Dim digits As Integer = Int(a1->numVal)
                If digits > 64 Then evalError_("BIN$ width must be between 1 and 64"): Return result
                result->strVal = Iif(digits > 0, Bin(n, digits), Bin(n))
            Else
                result->strVal = Bin(n)
            End If
        Case "hex$", "hex"
            result->isNum = False
            If a0 = 0 Orelse (Not a0->isNum) Then
                evalError_("HEX$ requires a numeric argument")
                Return result
            End If
            If mathIsNan_(a0->numVal) Orelse mathIsInf_(a0->numVal) Then
                evalError_("HEX$ cannot convert NaN or Inf")
                Return result
            End If
            If Abs(a0->numVal) > 9.2e18 Then
                evalError_("HEX$ argument out of range")
                Return result
            End If
            Dim n As Longint = Clngint(Fix(a0->numVal))
            If a1 <> 0 Then
                If Not a1->isNum Then
                    evalError_("HEX$ width must be numeric")
                    Return result
                End If
                Dim digits As Integer = Int(a1->numVal)
                If digits > 16 Then
                    evalError_("HEX$ width must be between 1 and 16")
                    Return result
                End If
                If digits > 0 Then
                    result->strVal = Hex(n, digits)
                Else
                    result->strVal = Hex(n)
                End If
            Else
                result->strVal = Hex(n)
            End If
        Case "oct$", "oct"
            result->isNum = False
            If a0 = 0 Orelse (Not a0->isNum) Then
                evalError_("OCT$ requires a numeric argument")
                Return result
            End If
            If mathIsNan_(a0->numVal) Orelse mathIsInf_(a0->numVal) Then
                evalError_("OCT$ cannot convert NaN or Inf")
                Return result
            End If
            If Abs(a0->numVal) > 9.2e18 Then
                evalError_("OCT$ argument out of range")
                Return result
            End If
            Dim n As Longint = Clngint(Fix(a0->numVal))
            If a1 <> 0 Then
                If Not a1->isNum Then
                    evalError_("OCT$ width must be numeric")
                    Return result
                End If
                Dim digits As Integer = Int(a1->numVal)
                If digits > 22 Then
                    evalError_("OCT$ width must be between 1 and 22")
                    Return result
                End If
                If digits > 0 Then
                    result->strVal = Oct(n, digits)
                Else
                    result->strVal = Oct(n)
                End If
            Else
                result->strVal = Oct(n)
            End If
        Case "base$"
            result->isNum = False
            If a0 = 0 Orelse a1 = 0 Then
                evalError_("BASE$ requires a number and a base")
                Return result
            End If
            If (Not a0->isNum) Orelse (Not a1->isNum) Then
                evalError_("Type mismatch: BASE$(number, base [, minDigits])")
                Return result
            End If
            If mathIsNan_(a0->numVal) Orelse mathIsInf_(a0->numVal) Then
                evalError_("BASE$ cannot convert NaN or Inf")
                Return result
            End If
            Dim baseVal As Integer = Int(a1->numVal)
            If baseVal < 2 Orelse baseVal > 36 Then
                evalError_("BASE$ base must be between 2 and 36")
                Return result
            End If
            Dim minDigits As Integer = 0
            If a2 <> 0 Then
                If Not a2->isNum Then
                    evalError_("BASE$ minDigits must be numeric")
                    Return result
                End If
                
                minDigits = Int(a2->numVal)
                If minDigits < 0 Then minDigits = 0
            End If
            result->strVal = strToBase_(a0->numVal, baseVal, minDigits)
            
            ' --- C) Matemáticas, trigonometría, hiperbólicas e IEEE 754 ---
        Case "rnd"
            If a0 <> 0 Andalso a0->numVal < 0 Then Randomize a0->numVal
            result->isNum = True: result->numVal = Rnd()
        Case "abs"
            result->isNum = True: result->isBool = False
            result->isRational = False: result->isComplex = False
            If a0 = 0 Then evalError_("ABS requires one argument"): Return result
            If a0->isComplex Then
                Dim re As Double = a0->numVal
                Dim im As Double = a0->imagVal
                result->numVal = Sqr(re * re + im * im)
            Elseif a0->isRational Then
                Dim rn As Longint = a0->ratNum
                Dim rd As Longint = a0->ratDen
                If rd < 0 Then rn = -rn : rd = -rd
                result->numVal = Abs(Cdbl(rn) / Cdbl(rd))
            Else
                result->numVal = Abs(a0->numVal)
            End If
        Case "sgn"
            result->isNum = True
            If a0 <> 0 Then result->numVal = mathSgn_(a0->numVal)
        Case "sqr", "sqrt"
            result->isNum = True
            ' Familia Microsoft BASIC (Dartmouth BASIC, GW-BASIC, QBasic, Visual
            ' Basic, FreeBASIC, Commodore 64): SQR(x) => raíz cuadrada (Square Root).
            ' Otros dialectos y lenguajes educativos (BBC BASIC, Ti-BASIC, 
            ' Liberty BASIC / Just BASIC, Python, C): SQRT(x) => raíz cuadrada, 
            ' y algunos dialectos matemáticos usan SQR(x) para elevar al cuadrado (x^2).
            If a0 <> 0 Then result->numVal = mathSqrt_(a0->numVal)
        Case "int", "floor"
            result->isNum = True
            ' int(3.7) = 3 y floor(3.7) = 3
            ' int(-3.7) = -4 y floor(-3.7) = -4
            If a0 <> 0 Then result->numVal = mathFloor_(a0->numVal)
        Case "ceil"  ' menor entero mayor o igual a x a x
            ' ceil(3.7) = 4 y ceil(-3.7) = -3
            result->isNum = True
            If a0 <> 0 Then result->numVal = mathCeil_(a0->numVal)
        Case "fix"
            ' Trunca hacia cero (diferencia con floor/int: fix(-3.9) = -3, floor(-3.9) = -4)
            ' fix(3.7) = 3 y fix(-3.7) = -3
            result->isNum = True
            If a0 <> 0 Then result->numVal = mathFix_(a0->numVal)
        Case "frac"
            ' Parte fraccionaria con signo (frac(3.75) = 0.75, frac(-3.75) = -0.75)
            result->isNum = True
            If a0 <> 0 Then result->numVal = mathFrac_(a0->numVal)
        Case "remainder"
            ' Resto de división en punto flotante (a - b * Int(a / b))
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Then result->numVal = mathRemainder_(a0->numVal, a1->numVal)
        Case "round"
            ' Redondeo al entero más cercano o a N decimales: round(3.14159, 2) -> 3.14
            If a0 <> 0 Then
                Dim decs As Integer = Iif(a1 <> 0, Int(a1->numVal), 0)
                result->isNum = True
                result->numVal = mathRound_(a0->numVal, decs)
            End If
        Case "min", "max"
            ' min(a, b, c, ...) / max(a, b, c, ...) hasta 8 argumentos
            If fe->argCnt = 0 Then
                evalError_(Ucase(fn) & " requires at least one argument")
                Return result
            End If
            Dim bestVal As Double = 0
            Dim haveBest As Boolean = False
            
            If fe->argCnt = 1 Andalso a0 <> 0 Andalso (a0->isNum = 0) Then
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, a0->strVal)
                If arr = 0 Then
                    evalError_(Ucase(fn) & ": array not found: " & a0->strVal)
                    Return result
                End If
                If arr->isStr <> 0 Then
                    evalError_(Ucase(fn) & ": string arrays are not supported")
                    Return result
                End If
                
                Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                Dim totalElems As Integer = d1 * d2
                
                If totalElems <= 0 Then
                    evalError_(Ucase(fn) & ": empty array")
                    Return result
                End If
                
                bestVal = arr->numData[0]
                haveBest = True
                
                For k As Integer = 1 To totalElems - 1
                    If fn = "min" Then
                        If arr->numData[k] < bestVal Then bestVal = arr->numData[k]
                    Else
                        If arr->numData[k] > bestVal Then bestVal = arr->numData[k]
                    End If
                Next
                
            Else
                If a0 = 0 Orelse (a0->isNum = 0) Then
                    evalError_(Ucase(fn) & " requires numeric arguments")
                    Return result
                End If
                
                bestVal = a0->numVal
                haveBest = True
                
                For k As Integer = 1 To fe->argCnt - 1
                    Dim v As ValueT Ptr = evaluate(fe->args[k])
                    If v = 0 Orelse (Not v->isNum) Then
                        evalError_(Ucase(fn) & " requires numeric arguments")
                        Return result
                    End If
                    
                    If fn = "min" Then
                        If v->numVal < bestVal Then bestVal = v->numVal
                    Else
                        If v->numVal > bestVal Then bestVal = v->numVal
                    End If
                Next
            End If
            
            If Not haveBest Then
                evalError_(Ucase(fn) & ": no valid values")
                Return result
            End If
            
            result->isNum = True
            result->numVal = bestVal
            
            ' Funciones trigonométricas (en radianes), exponencial y logarítmicas
        Case "sin"  : result->isNum = True: If a0 <> 0 Then result->numVal = mathSin_(a0->numVal)
        Case "cos"  : result->isNum = True: If a0 <> 0 Then result->numVal = mathCos_(a0->numVal)
        Case "tan"  : result->isNum = True: If a0 <> 0 Then result->numVal = mathTan_(a0->numVal)
        Case "asin" : result->isNum = True: If a0 <> 0 Then result->numVal = mathAsin_(a0->numVal)
        Case "acos" : result->isNum = True: If a0 <> 0 Then result->numVal = mathAcos_(a0->numVal)
        Case "atn", "atan" : result->isNum = True: If a0 <> 0 Then result->numVal = mathAtan_(a0->numVal)
        Case "atan2" : result->isNum = True: If a0 <> 0 Andalso a1 <> 0 Then result->numVal = mathAtan2_(a0->numVal, a1->numVal)
        Case "exp"  ' Exponencial e^x
            result->isNum = True
            If a0 <> 0 Then result->numVal = mathExp_(a0->numVal)
        Case "log10"  ' Logaritmo en base 10
            result->isNum = True
            If a0 <> 0 Then result->numVal = mathLog10_(a0->numVal)
        Case "log", "ln"  ' Logaritmo natural (base e) log(x) o en base arbitraria log(x, base)
            result->isNum = True
            If a0 <> 0 Then
                If a1 <> 0 Then
                    result->numVal = mathLog_(a0->numVal, a1->numVal, True)
                Else
                    result->numVal = mathLog_(a0->numVal)
                End If
            End If
            ' Funciones hiperbólicas
        Case "sinh" : result->isNum = True: If a0 <> 0 Then result->numVal = (Exp(a0->numVal) - Exp(-a0->numVal)) / 2.0
        Case "cosh" : result->isNum = True: If a0 <> 0 Then result->numVal = (Exp(a0->numVal) + Exp(-a0->numVal)) / 2.0
        Case "tanh" : result->isNum = True: If a0 <> 0 Then result->numVal = mathTanh_(a0->numVal)
        ' en IEEE 754 nan = nan siempre devuelve 0 (False), resulta muy útil añadir las funciones de comprobación isnan(x) e isinf(x)
        'Case "isnan" : If a0 <> 0 Then result->numVal = mathIsNan_(a0->numVal)
        Case "isnan"
            result->isNum = True: result->isBool = True
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathIsNan_(a0->numVal)
            Else
                result->numVal = 0
            End If
        Case "isinf" 
            result->isNum = True: result->isBool = True
            If a0 <> 0 Then result->numVal = mathIsInf_(a0->numVal)
            
            ' --- D) Fecha/hora con paréntesis vacíos ---
        Case "date$" : result->isNum = False: result->strVal = Date()
        Case "time$" : result->isNum = False: result->strVal = Time()
        Case "timer" : result->isNum = True : result->numVal = Timer()
        
        ' --- E) Arrays, listas, estadísticas y operador ternario IIF ---    
        Case "ubound", "lbound"
            result->isNum = True
            If fe->argCnt < 1 Orelse a0 = 0 Then
                evalError_(Ucase(fn) & " requires an array")
                result->numVal = mathNan_()
                Return result
            End If
            Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
            Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
            If arr = 0 Then
                evalError_(Ucase(fn) & ": array not found: " & arrN)
                result->numVal = mathNan_()
                Return result
            End If
            Dim dimNum As Integer = 1
            If a1 <> 0 Then
                If Not a1->isNum Then
                    evalError_(Ucase(fn) & " dimension must be numeric")
                    result->numVal = mathNan_()
                    Return result
                End If
                dimNum = Int(a1->numVal)
            End If
            If dimNum = 1 Then
                result->numVal = Iif(fn = "ubound", arr->upperBound, arr->lowerBound)
            Elseif dimNum = 2 Andalso arr->dims = 2 Then
                result->numVal = Iif(fn = "ubound", arr->upperBound2, arr->lowerBound2)
            Else
                evalError_("Invalid dimension in " & Ucase(fn) & ": " & dimNum)
                result->numVal = mathNan_()
            End If
            
        Case "sum", "avg"
            ' Suma o media aritmética (Average) de una lista de valores o de los elementos de un array/matriz
            If fe->argCnt = 0 Then
                evalError_(Ucase(fn) & " requires at least one argument")
                result->isNum = True
                result->numVal = mathNan_()
                Return result
            End If
            
            Dim totalSum As Double = 0
            Dim totalElems As Integer = 0
            If fe->argCnt = 1 Andalso a0 <> 0 And (a0->isNum = 0) Then
                ' Suma de todos los elementos de un array (1D o 2D)
                ' Media aritmética de todos los elementos de un array (1D o 2D)
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                
                If arr = 0 Then
                    evalError_(Ucase(fn) & ": array not found: " & arrN)
                    result->isNum = True
                    result->numVal = mathNan_()
                    Return result
                End If
                
                If arr->isStr <> 0 Then
                    evalError_(Ucase(fn) & ": string arrays are not supported")
                    result->isNum = True
                    result->numVal = mathNan_()
                    Return result
                End If
                
                Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                totalElems = d1 * d2
                
                If totalElems <= 0 Then
                    evalError_(Ucase(fn) & ": empty array")
                    result->isNum = True
                    result->numVal = mathNan_()
                    Return result
                End If
                
                For k As Integer = 0 To totalElems - 1
                    totalSum += arr->numData[k]
                Next
            Else
                ' Suma de una lista de argumentos: sum(10, 20, 30)
                ' Media de una lista de argumentos: avg(10, 20, 30)
                For k As Integer = 0 To fe->argCnt - 1
                    Dim v As ValueT Ptr
                    
                    If k = 0 Then
                        v = a0
                    Elseif k = 1 Then
                        v = a1
                    Elseif k = 2 Then
                        v = a2
                    Else
                        v = evaluate(fe->args[k])
                    End If
                    
                    If v = 0 Orelse (Not v->isNum) Then
                        evalError_(Ucase(fn) & " requires numeric arguments")
                        result->isNum = True
                        result->numVal = mathNan_()
                        Return result
                    End If
                    
                    totalSum += v->numVal
                Next
                
                totalElems = fe->argCnt
            End If
            
            result->isNum = True
            'result->numVal = Iif(fn = "avg", Iif(totalElems > 0, totalSum / totalElems, 0), totalSum)
            If fn = "avg" Then
                result->numVal = totalSum / Cdbl(totalElems)
            Else
                result->numVal = totalSum
            End If
            
        Case "iif"
            If fe->argCnt >= 3 Then
                Dim condVal As Boolean = evalCondition(fe->args[0])
                Dim chosenVal As ValueT Ptr = evaluate(Iif(condVal, fe->args[1], fe->args[2]))
                If chosenVal = 0 Then evalError_("IIF: invalid branch"): Return result
                *result = *chosenVal
                '
                result->isNum = chosenVal->isNum
                result->isBool = chosenVal->isBool
                result->isComplex = chosenVal->isComplex
                result->isRational = chosenVal->isRational
                result->numVal = chosenVal->numVal
                result->imagVal = chosenVal->imagVal
                result->ratNum = chosenVal->ratNum
                result->ratDen = chosenVal->ratDen
                result->strVal = chosenVal->strVal
            Else
                evalError_("IIF requires 3 arguments: iif(condition, true_part, false_part)")
            End If
            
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
                        'dataPtr[k] = evaluate(fe->args[k])->numVal
                        Dim v As ValueT Ptr = evaluate(fe->args[k])
                        If v <> 0 Then dataPtr[k] = v->numVal
                    Next
                End If
            End If
            
            result->isNum = True
            
            Select Case fn
            Case "mean"   : result->numVal = mathMean_(dataPtr, totalElems)
            Case "median" : result->numVal = mathMedian_(dataPtr, totalElems)
            Case "stdev"  : result->numVal = mathStdev_(dataPtr, totalElems)
            Case "var"    : result->numVal = mathVar_(dataPtr, totalElems)
            Case "mode"   : result->numVal = mathMode_(dataPtr, totalElems)
            End Select
            
            If isTempAlloc Andalso dataPtr <> 0 Then Deallocate(dataPtr)
        Case "fact"
            result->isNum = True
            If a0 = 0 Orelse (a0->isNum = 0) Then
                evalError_("FACT requires a numeric argument")
                result->numVal = mathNan_()
            Else
                result->numVal = mathFact_(a0->numVal)
            End If
        Case "perm"
            result->isNum = True
            If a0 = 0 Orelse a1 = 0 Orelse (a0->isNum = 0) Orelse (a1->isNum = 0) Then
                evalError_("PERM requires two numeric arguments")
                result->numVal = mathNan_()
            Else
                result->numVal = mathPerm_(a0->numVal, a1->numVal)
            End If
        Case "comb"
            result->isNum = True
            If a0 = 0 Orelse a1 = 0 Orelse (a0->isNum = 0) Orelse (a1->isNum = 0) Then
                evalError_("COMB requires two numeric arguments")
                result->numVal = mathNan_()
            Else
                result->numVal = mathComb_(a0->numVal, a1->numVal)
            End If
            
        Case "gamma"
            result->isNum = True
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathGamma_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "lgamma"
            result->isNum = True
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathLGamma_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
            
        Case "polyval"  ' POLYVAL(x, coeficientes) o POLYVAL(x, c0, c1, c2, ...)
            result->isNum = True: result->numVal = mathNan_()
            If fe->argCnt < 2 Orelse a0 = 0 Orelse a1 = 0 Then
                evalError_("POLYVAL requires x and at least one coefficient")
                Return result
            End If
            If Not a0->isNum Then
                evalError_("POLYVAL x must be numeric")
                Return result
            End If
            Dim xVal As Double = a0->numVal
            ' Forma de array: POLYVAL(x, coefs())
            If fe->argCnt = 2 Andalso (a1->isNum = 0) Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr = 0 Then
                    evalError_("POLYVAL: array not found: " & arrN)
                    Return result
                End If
                If arr->isStr <> 0 Then
                    evalError_("POLYVAL: string arrays are not supported")
                    Return result
                End If
                Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                Dim totalCoefs As Integer = d1 * d2
                If totalCoefs <= 0 Then
                    evalError_("POLYVAL: empty coefficient array")
                    Return result
                End If
                result->numVal = mathPolyval_(xVal, arr->numData, totalCoefs)
                Return result
            End If
            ' Forma de lista: POLYVAL(x, c0, c1, c2, ...)
            Dim nCoefs As Integer = fe->argCnt - 1
            If Not a1->isNum Then
                evalError_("POLYVAL coefficients must be numeric")
                Return result
            End If
            If fe->argCnt >= 3 Andalso a2 <> 0 Andalso (a2->isNum = 0) Then
                evalError_("POLYVAL coefficients must be numeric")
                Return result
            End If
            For k As Integer = 3 To fe->argCnt - 1
                Dim v As ValueT Ptr = evaluate(fe->args[k])
                If v = 0 Orelse (Not v->isNum) Then
                    evalError_("POLYVAL coefficients must be numeric")
                    Return result
                End If
            Next
            Dim coefPtr As Double Ptr = Callocate(nCoefs * Sizeof(Double))
            If coefPtr = 0 Then
                evalError_("Out of memory in POLYVAL")
                Return result
            End If
            coefPtr[0] = a1->numVal
            If fe->argCnt >= 3 Andalso a2 <> 0 Then coefPtr[1] = a2->numVal
            For k As Integer = 3 To fe->argCnt - 1
                Dim v As ValueT Ptr = evaluate(fe->args[k])
                coefPtr[k - 1] = v->numVal
            Next
            result->numVal = mathPolyval_(xVal, coefPtr, nCoefs)
            Deallocate(coefPtr)
            
            ' Percentiles, Cuartiles y Regresion Lineal
        Case "percentile", "quartile"
            ' Sintaxis: PERCENTILE(p, arr()) o PERCENTILE(p, v1, v2, ...)
            ' Sintaxis: QUARTILE(p, array) o QUARTILE(p, v1, v2, ...)
            result->isNum = True: result->numVal = mathNan_()
            If fe->argCnt < 2 Orelse a0 = 0 Orelse a1 = 0 Then
                evalError_(Ucase(fn) & " requires a parameter and data")
                Return result
            End If
            If Not a0->isNum Then
                evalError_(Ucase(fn) & " parameter must be numeric")
                Return result
            End If
            Dim param0 As Double = a0->numVal
            Dim dataPtr As Double Ptr = 0
            Dim totalElems As Integer = 0
            Dim isTempAlloc As Boolean = False
            
            ' Forma de array: PERCENTILE(p, arr()) / QUARTILE(q, arr())
            If fe->argCnt = 2 Andalso (a1->isNum = 0) Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr = 0 Then
                    evalError_(Ucase(fn) & ": array not found: " & arrN)
                    Return result
                End If
                If arr->isStr <> 0 Then
                    evalError_(Ucase(fn) & ": string arrays are not supported")
                    Return result
                End If
                Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
                Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
                totalElems = d1 * d2
                If totalElems <= 0 Then
                    evalError_(Ucase(fn) & ": empty array")
                    Return result
                End If
                dataPtr = arr->numData
                
                ' Forma de lista: PERCENTILE(p, v1, v2, ...) / QUARTILE(q, v1, v2, ...)
            Else
                totalElems = fe->argCnt - 1
                If Not a1->isNum Then
                    evalError_(Ucase(fn) & " data values must be numeric")
                    Return result
                End If
                If fe->argCnt >= 3 Andalso a2 <> 0 Andalso (a2->isNum = 0) Then
                    evalError_(Ucase(fn) & " data values must be numeric")
                    Return result
                End If
                For k As Integer = 3 To fe->argCnt - 1
                    Dim v As ValueT Ptr = evaluate(fe->args[k])
                    If v = 0 Orelse (Not v->isNum) Then
                        evalError_(Ucase(fn) & " data values must be numeric")
                        Return result
                    End If
                Next
                dataPtr = Callocate(totalElems * Sizeof(Double))
                If dataPtr = 0 Then
                    evalError_("Out of memory in " & Ucase(fn))
                    Return result
                End If
                isTempAlloc = True
                dataPtr[0] = a1->numVal
                If fe->argCnt >= 3 Andalso a2 <> 0 Then dataPtr[1] = a2->numVal
                For k As Integer = 3 To fe->argCnt - 1
                    Dim v As ValueT Ptr = evaluate(fe->args[k])
                    dataPtr[k - 1] = v->numVal
                Next
            End If
            If fn = "percentile" Then
                result->numVal = mathPercentile_(param0, dataPtr, totalElems)
            Else
                result->numVal = mathQuartile_(param0, dataPtr, totalElems)
            End If
            If isTempAlloc Andalso dataPtr <> 0 Then Deallocate(dataPtr)
            
        Case "iqr"
            ' Sintaxis: IQR(arr()) o IQR(v1, v2, ...)
            result->isNum = True: result->numVal = mathNan_()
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
                        'dataPtr[k] = evaluate(fe->args[k])->numVal
                        Dim v As ValueT Ptr = evaluate(fe->args[k])
                        If v <> 0 Then dataPtr[k] = v->numVal
                    Next
                End If
            End If
            
            result->numVal = mathIqr_(dataPtr, totalElems)
            If isTempAlloc Andalso dataPtr <> 0 Then Deallocate(dataPtr)
        Case "linreg_m", "linreg_b", "linreg_r"
            ' Sintaxis: LINREG_M(xs(), ys()), LINREG_B(xs(), ys()), LINREG_R(xs(), ys())
            result->isNum = True: result->numVal = mathNan_()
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
            ' Sintaxis:  LINREG_Y(x_pred, xs(), ys())
            result->isNum = True: result->numVal = mathNan_()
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
            ' Sintaxis: GCD(a, b, ...) o GCD(arr())
            ' Sintaxis: LCM(a, b, ...) o LCM(arr())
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
                        'dataPtr[k] = evaluate(fe->args[k])->numVal
                        Dim v As ValueT Ptr = evaluate(fe->args[k])
                        If v <> 0 Then dataPtr[k] = v->numVal
                    Next
                End If
            End If
            
            result->isNum = True
            If fn = "gcd" Then
                result->numVal = mathGcd_(dataPtr, totalElems)
            Else
                result->numVal = mathLcm_(dataPtr, totalElems)
            End If
            
            If isTempAlloc Andalso dataPtr <> 0 Then Deallocate(dataPtr)
        Case "isprime"
            result->isNum = True: result->isBool = True
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = Iif(mathIsPrime_(a0->numVal), -1.0, 0.0)
            Else
                result->numVal = 0.0
            End If
        Case "nextprime"
            result->isNum = True
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathNextPrime_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "modpow"
            result->isNum = True
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                result->numVal = mathModPow_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "totient"
            result->isNum = True
            'If a0 <> 0 Andalso a0->isNum <> 0 Then
            '    result->numVal = mathTotient_(a0->numVal)
            'Else
            '    result->numVal = mathNan_()
            'End If
            result->numVal = Iif(a0 <> 0 Andalso a0->isNum <> 0, mathTotient_(a0->numVal), mathNan_())
        Case "modinv"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathModInv_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "fib"
            result->isNum = True
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathFib_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "primefactors"
            ' Sintaxis: PRIMEFACTORS(n, res())
            result->isNum = True: result->numVal = mathNan_()
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum = 0 Then
                Dim destN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxPrimeFactors_(a0->numVal, destN)
            End If
            
        Case "polyder"
            ' Sintaxis: POLYDER(c(), res())
            result->isNum = True: result->isBool = True
            result->isComplex = False: result->isRational = False
            result->strVal = ""
            result->imagVal = 0.0: result->numVal = 0.0
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Then
                Dim srcN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim dstN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = Iif(mxPolyDer_(srcN, dstN), -1.0, 0.0)
            End If
        Case "polyint"
            ' Sintaxis: POLYINT(c(), k, res())
            result->isNum = True: result->isBool = True
            result->isComplex = False: result->isRational = False
            result->strVal = ""
            result->imagVal = 0.0: result->numVal = 0.0
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum <> 0 Andalso a2->isNum = 0 Then
                Dim srcN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim dstN As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = Iif(mxPolyInt_(srcN, a1->numVal, dstN), -1.0, 0.0)
            End If
            
            ' Cálculo numérico
        Case "trapz"
            ' Modalidad A: TRAPZ(@f, a, b, [n]) -> Integración de función o lambda en [a, b]
            ' Modalidad B: TRAPZ(ys(), dx)    -> Integración discreta con paso uniforme
            ' Modalidad C: TRAPZ(xs(), ys()) -> Integración discreta con nodos X, Y
            result->isNum = True: result->numVal = mathNan_()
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
                        ' Modalidad B: TRAPZ(ys(), dx)
                        result->numVal = mathTrapzUniform_(arr0->numData, cnt0, a1->numVal)
                    Else
                        ' Modalidad C: TRAPZ(xs(), ys())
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
                    ' Modalidad A: TRAPZ(@f, a, b, [n])
                    Dim fnRef As String = a0->strVal
                    Dim limA As Double = a1->numVal
                    Dim limB As Double = a2->numVal
                    Dim nSteps As Integer = 1000
                    If fe->argCnt >= 4 Then
                        Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                        If a3 <> 0 Andalso a3->isNum <> 0 Andalso a3->numVal >= 1 Then nSteps = Int(a3->numVal)
                    End If
                    Dim hStep As Double = (limB - limA) / Cdbl(nSteps)
                    Dim fa As Double = evalMathCallback1D(fnRef, limA)
                    If evalHasError_() Then Return result
                    Dim fb As Double = evalMathCallback1D(fnRef, limB)
                    If evalHasError_() Then Return result
                    If mathIsNan_(fa) = 0 Andalso mathIsNan_(fb) = 0 Then
                        Dim suma As Double = 0.5 * (fa + fb)
                        For k As Integer = 1 To nSteps - 1
                            Dim fk As Double = evalMathCallback1D(fnRef, limA + Cdbl(k) * hStep)
                            If evalHasError_() Then Return result
                            suma += fk
                        Next
                        result->numVal = suma * hStep
                    End If
                End If
            End If
        Case "deriv"
            ' Sintaxis: DERIV(@f, x, [h]) -> Diferencia central de 4º orden
            result->isNum = True: result->numVal = mathNan_()
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum <> 0 Then
                Dim fnRef As String = a0->strVal
                Dim x0 As Double = a1->numVal
                Dim hStep As Double = 1e-5
                If fe->argCnt >= 3 Andalso a2 <> 0 Andalso a2->isNum <> 0 Andalso a2->numVal > 0 Then
                    hStep = a2->numVal
                End If
                Dim f_p2 As Double = evalMathCallback1D(fnRef, x0 + 2.0 * hStep)
                Dim f_p1 As Double = evalMathCallback1D(fnRef, x0 + hStep)
                Dim f_m1 As Double = evalMathCallback1D(fnRef, x0 - hStep)
                Dim f_m2 As Double = evalMathCallback1D(fnRef, x0 - 2.0 * hStep)
                'Dim f_p2 As Double = evalDerivFn_(fnRef, x0 + 2.0 * hStep)
                'Dim f_p1 As Double = evalDerivFn_(fnRef, x0 + hStep)
                'Dim f_m1 As Double = evalDerivFn_(fnRef, x0 - hStep)
                'Dim f_m2 As Double = evalDerivFn_(fnRef, x0 - 2.0 * hStep)
                If mathIsNan_(f_p2) = 0 Andalso mathIsNan_(f_p1) = 0 Andalso mathIsNan_(f_m1) = 0 Andalso mathIsNan_(f_m2) = 0 Then
                    result->numVal = (-f_p2 + 8.0 * f_p1 - 8.0 * f_m1 + f_m2) / (12.0 * hStep)
                End If
            End If
        Case "root"
            ' Sintaxis: ROOT(@f, a, b, [tol]) -> Bisección-Secante híbrido garantizado en [a, b]
            result->isNum = True: result->numVal = mathNan_()
            If fe->argCnt >= 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                Dim fnRef As String = a0->strVal
                Dim lo As Double = a1->numVal
                Dim hi As Double = a2->numVal
                Dim tol As Double = 1e-11
                If fe->argCnt >= 4 Then
                    Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                    If a3 <> 0 Andalso a3->isNum <> 0 Andalso a3->numVal > 0 Then tol = a3->numVal
                End If
                Dim flo As Double = evalMathCallback1D(fnRef, lo)
                Dim fhi As Double = evalMathCallback1D(fnRef, hi)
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
                            fmid = evalMathCallback1D(fnRef, midPt)
                            If mathIsNan_(fmid) <> 0 Then Exit For
                            If Abs(fmid) <= tol Or Abs(hi - lo) * 0.5 <= tol Then
                                result->numVal = midPt
                                Exit For
                            End If
                            If (flo < 0.0 Andalso fmid < 0.0) Orelse (flo > 0.0 Andalso fmid > 0.0) Then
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
            result->isNum = True
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathErf_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "erfc"
            result->isNum = True
            If a0 <> 0 Andalso a0->isNum <> 0 Then
                result->numVal = mathErfc_(a0->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "normpdf", "normcdf", "norminv"
            ' Sintaxis: normpdf(x, [mu], [sigma]), normcdf(x, [mu], [sigma]), norminv(p, [mu], [sigma])
            result->isNum = True: result->numVal = mathNan_()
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
            result->isNum = True: result->isBool = False
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathBeta_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "lbeta"
            result->isNum = True: result->isBool = False
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathLBeta_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "simpson"
            ' Sintaxis: simpson(@f, a, b [, n_subintervalos_par])
            result->isNum = True: result->numVal = mathNan_()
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
                Dim fa As Double = evalMathCallback1D(fnRef, limA)
                If evalHasError_() Then Return result
                Dim fb As Double = evalMathCallback1D(fnRef, limB)
                If evalHasError_() Then Return result
                If mathIsNan_(fa) = 0 Andalso mathIsNan_(fb) = 0 Then
                    Dim suma As Double = fa + fb
                    Dim okSimp As Boolean = True
                    For k As Integer = 1 To nSteps - 1
                        Dim fVal As Double = evalMathCallback1D(fnRef, limA + Cdbl(k) * hStep)
                        ' Detener inmediatamente si el callback activó un error
                        If evalHasError_() Then Return result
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
            
            ' Probabilidad discreta
        Case "binompdf"
            result->isNum = True: result->isBool = False
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                result->numVal = mathBinomPdf_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "binomcdf"
            result->isNum = True: result->isBool = False
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                result->numVal = mathBinomCdf_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "poisspdf"
            result->isNum = True: result->isBool = False
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathPoissPdf_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "poisscdf"
            result->isNum = True: result->isBool = False
            If a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Then
                result->numVal = mathPoissCdf_(a0->numVal, a1->numVal)
            Else
                result->numVal = mathNan_()
            End If
            
            ' Álgebra Vectorial y Proyecciones
        Case "lerp"
            result->isNum = True
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                result->numVal = mathLerp_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
        Case "clamp"
            result->isNum = True
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum <> 0 Andalso a1->isNum <> 0 Andalso a2->isNum <> 0 Then
                result->numVal = mathClamp_(a0->numVal, a1->numVal, a2->numVal)
            Else
                result->numVal = mathNan_()
            End If
            
            
        Case "empty"
            result->isNum = True: result->isBool = True
            If fe->argCnt >= 1 Andalso a0 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                ' 1. Si a0 es el nombre de un array existente, comprobar si upperBound < 0
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrN)
                If arr <> 0 Then
                    result->numVal = Iif(arr->upperBound < arr->lowerBound, -1.0, 0.0)
                Elseif Not a0->isNum Then
                    ' 2. Cadena vacía ""
                    result->numVal = Iif(Len(a0->strVal) = 0, -1.0, 0.0)
                Else
                    ' 3. Número igual a 0
                    result->numVal = Iif(a0->numVal = 0, -1.0, 0.0)
                End If
            Else
                result->numVal = -1.0
            End If
        Case "find"
            result->isNum = True: result->numVal = -1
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
            result->isNum = True: result->isBool = False
            result->numVal = 0
            If fe->argCnt >= 2 Andalso a0 <> 0 Andalso a1 <> 0 Then
                Dim arrN As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = arrayCount_(g_arrays, arrN, (a1->isNum = 0), a1->numVal, a1->strVal)
            End If
            
            ' --- Operaciones a nivel de bits (bitwise) ---
        Case "bitget"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim nVal As Ulongint = Culngint(Clngint(Fix(a0->numVal)))
                Dim bPos As Integer = Int(a1->numVal)
                If bPos >= 0 Andalso bPos < 64 Then
                    result->isNum = True: result->isBool = True
                    result->numVal = Iif(((nVal Shr bPos) And 1ULL) <> 0ULL, -1.0, 0.0)
                End If
            End If
        Case "bitset"
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim nVal As Longint = Clngint(Fix(a0->numVal))
                Dim bPos As Integer = Int(a1->numVal)
                result->isNum = True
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
                result->isNum = True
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
                result->isNum = True
                If bPos >= 0 Andalso bPos < 64 Then
                    result->numVal = Cdbl(nVal Xor (1LL Shl bPos))
                Else
                    result->numVal = Cdbl(nVal)
                End If
            End If
        Case "popcount"
            If a0 <> 0 Then
                Dim nValPop As Ulongint = Culngint(Clngint(Fix(a0->numVal)))
                Dim bitsCnt As Integer = 0
                While nValPop <> 0ULL
                    nValPop = nValPop And (nValPop - 1ULL)
                    bitsCnt += 1
                Wend
                result->numVal = bitsCnt
            End If
            
            
            ' --- F) Ficheros y Teclado ---
        Case "eof"
            result->isNum = True: result->isBool = True
            result->numVal = Iif(a0 <> 0 Andalso fileIsEof_(Int(a0->numVal)), -1, 0)
        Case "lof"
            result->isNum = True: result->isBool = False
            If a0 <> 0 Then result->numVal = fileLof_(Int(a0->numVal))
        Case "tell", "loc", "seek"
            result->isNum = True: result->isBool = False
            If a0 <> 0 Then result->numVal = fileTell_(Int(a0->numVal))
        Case "freefile"
            result->isNum = True: result->isBool = False
            result->numVal = fileFreeChannel_()
        Case "fileexists"
            result->isNum = True: result->isBool = True
            result->isComplex = False: result->isRational = False
            result->numVal = Iif(a0 <> 0 Andalso fileExists_(a0->strVal), -1, 0)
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
            
            ' --- Sistema ---         
        Case "shell"
            result->isNum = True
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
            
            ' --- G) Diccionarios clave-valor ---
        Case "dlen"
            result->isNum = True: result->isBool = False
            If fe->argCnt >= 1 Then
                'Dim dName As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                'result->numVal = dictLen_(g_dicts, dName)
                result->numVal = dictLen_(g_dicts, dictArgName_(a0, fe->args[0]))
            Else
                result->numVal = 0.0
            End If
        Case "dhas", "keyexists"
            result->isNum = True: result->isBool = True
            If fe->argCnt >= 2 Andalso a1 <> 0 Then
                'Dim dName As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                'result->numVal = Iif(dictHasKey_(g_dicts, dName, a1->strVal), -1.0, 0.0)
                result->numVal = Iif(dictHasKey_(g_dicts, dictArgName_(a0, fe->args[0]), a1->strVal), -1.0, 0.0)
            End If
        Case "dget$"
            result->isNum = False
            If fe->argCnt >= 2 Andalso a1 <> 0 Then
                Dim dName As String = dictArgName_(a0, fe->args[0])
                Dim d As DictItemT Ptr = dictFind_(g_dicts, dName)
                
                If d <> 0 Andalso dictHasKey_(g_dicts, dName, a1->strVal) Then
                    Dim rawV As String = mapGet_(d->mapPtr, a1->strVal)
                    Dim rP As Longint, rQ As Longint
                    Dim cRe As Double, cIm As Double
                    If rDecode_(rawV, rP, rQ) Then
                        result->strVal = rFormat_(rP, rQ)
                    Elseif cDecode_(rawV, cRe, cIm) Then
                        result->strVal = cFormat_(cRe, cIm)
                    Else
                        result->strVal = rawV
                    End If
                Elseif a2 <> 0 Then
                    result->strVal = Iif(a2->isNum, Str(a2->numVal), a2->strVal)
                End If
            End If
        Case "dget"
            result->isNum = False: result->isBool = False
            result->isComplex = False: result->isRational = False
            result->numVal = 0: result->imagVal = 0
            result->ratNum = 0: result->ratDen = 1
            result->strVal = ""
            If fe->argCnt >= 2 Andalso a1 <> 0 Then
                Dim dName As String = dictArgName_(a0, fe->args[0])
                Dim d As DictItemT Ptr = dictFind_(g_dicts, dName)
                
                If d <> 0 Andalso dictHasKey_(g_dicts, dName, a1->strVal) Then
                    Dim rawV As String = mapGet_(d->mapPtr, a1->strVal)
                    Dim rP As Longint, rQ As Longint
                    Dim cRe As Double, cIm As Double
                    If rDecode_(rawV, rP, rQ) Then
                        result->isNum = True: result->isRational = True
                        result->ratNum = rP: result->ratDen = rQ
                        result->numVal = Cdbl(rP) / Cdbl(rQ)
                    Elseif cDecode_(rawV, cRe, cIm) Then
                        result->isNum = True: result->isComplex = True
                        result->numVal = cRe: result->imagVal = cIm
                    Elseif Lcase(rawV) = "true" Or Lcase(rawV) = "false" Then
                        result->isNum = True: result->isBool = True
                        result->numVal = Iif(Lcase(rawV) = "true", -1.0, 0.0)
                    Elseif strIsNumeric_(rawV) Then
                        result->isNum = True
                        result->numVal = Val(rawV)
                    Else
                        result->isNum = False
                        result->strVal = rawV
                    End If
                Elseif a2 <> 0 Then
                    '*result = *a2  ' ¡riesgoso!
                    If a2->isNum Then
                        result->isNum = True
                        result->numVal = a2->numVal
                    Else
                        result->isNum = False
                        result->strVal = a2->strVal
                    End If 
                End If
            End If
            
            ' --- H) Álgebra lineal y matrices (MX*) ---
        Case "mxdim"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxDim_(n0, Int(a1->numVal), Int(a2->numVal))
            End If
        Case "mxzeros"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxZeros_(n0, Int(a1->numVal), Int(a2->numVal))
            End If
        Case "mxones"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim r As Integer = Iif(a1 <> 0, Int(a1->numVal), -1)
                Dim c As Integer = Iif(a2 <> 0, Int(a2->numVal), -1)
                result->numVal = mxOnes_(n0, r, c)
            End If
        Case "mxid"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n As Integer = Iif(a1 <> 0, Int(a1->numVal), -1)
                result->numVal = mxId_(n0, n)
            End If
        Case "mxrnd"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim r As Integer = Iif(a1 <> 0, Int(a1->numVal), -1)
                Dim c As Integer = Iif(a2 <> 0, Int(a2->numVal), -1)
                result->numVal = mxRnd_(n0, r, c)
            End If
        Case "mxlinspace"
            result->isNum = True
            If fe->argCnt >= 4 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxLinspace_(n0, a1->numVal, a2->numVal, Int(a3->numVal))
            End If
        Case "mxtrans"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxTrans_(n0, n1)
            End If
        Case "mxprod"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxProd_(n0, n1, n2)
            End If
        Case "mxpow"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxPow_(n0, Int(a1->numVal), n2)
            End If
        Case "mxtrace"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxTrace_(n0)
            End If
        Case "mxdet"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxDet_(n0)
            End If
        Case "mxinv"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxInv_(n0, n1)
            End If
        Case "mxrows"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxRowsCount_(arrayFind_(g_arrays, n0))
            End If
        Case "mxcolumns", "mxcols"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxColsCount_(arrayFind_(g_arrays, n0))
            End If
        Case "mxorder"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, n0)
                Dim r As Integer = mxRowsCount_(arr)
                Dim c As Integer = mxColsCount_(arr)
                result->numVal = Iif(r = c, r, 0)
            End If
        Case "mxsym"
            result->isNum = True: result->isBool = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim tol As Double = Iif(a1 <> 0, a1->numVal, 1e-9)
                result->numVal = mxSym_(n0, tol)
            End If
        Case "mxisum"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxInnerOp_(n0, False)
            End If
        Case "mxiprod"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxInnerOp_(n0, True)
            End If
        Case "mxadd"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxAddSub_(n0, n1, n2, 1)
            End If
        Case "mxsub"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxAddSub_(n0, n1, n2, -1)
            End If
        Case "mxscale"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxScale_(n0, a1->numVal, n2)
            End If
        Case "mxnorm"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxNorm_(n0)
            End If
            
        Case "mxdiag"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxDiag_(n0, n1)
            End If
        Case "mxsolve"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxSolve_(n0, n1, n2)
            End If
        Case "mxcopy"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxCopy_(n0, n1)
            End If
        Case "mxouter"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxOuter_(n0, n1, n2)
            End If
        Case "mxreshape"
            result->isNum = True
            If fe->argCnt >= 4 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim a3 As ValueT Ptr = evaluate(fe->args[3])
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n3 As String = Iif(Cast(ExprTyp Ptr, fe->args[3])->typ = 2, Cast(VarExpr Ptr, fe->args[3])->nombre, a3->strVal)
                result->numVal = mxReshape_(n0, Int(a1->numVal), Int(a2->numVal), n3)
            End If
        Case "mxequal"
            result->isNum = True: result->isBool = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim tol As Double = Iif(a2 <> 0, a2->numVal, 1e-9)
                result->numVal = mxEqual_(n0, n1, tol)
            End If
        Case "mxdot"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxDot_(n0, n1)
            End If
        Case "mxrow"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxRow_(n0, Int(a1->numVal), n2)
            End If
        Case "mxcol"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxCol_(n0, Int(a1->numVal), n2)
            End If
        Case "mxhadamard"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxHadamard_(n0, n1, n2)
            End If
        Case "mxdivel"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxDivEl_(n0, n1, n2)
            End If
        Case "mxpowel"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxPowEl_(n0, a1->numVal, n2)
            End If
        Case "mxmin"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxMin_(n0)
            End If
        Case "mxmax"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxMax_(n0)
            End If
        Case "mxmean"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxMean_(n0)
            End If
        Case "mxrank"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxRank_(n0)
            End If
        Case "mxlu"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxLU_(n0, n1, n2)
            End If
        Case "mxqr"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxQR_(n0, n1, n2)
            End If
        Case "mxvander"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxVander_(n0, Int(a1->numVal), n2)
            End If
        Case "mxcholesky"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = mxCholesky_(n0, n1)
            End If
        Case "mxjacobi"
            result->isNum = True
            If a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim n1 As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim n2 As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = mxJacobi_(n0, n1, n2)
            End If
        Case "mxprint"
            result->isNum = True
            If a0 <> 0 Then
                Dim n0 As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim fmt As String = Iif(a1 <> 0, a1->strVal, "")
                mxPrint_(n0, fmt)
                result->numVal = -1.0
            End If
            
            ' Álgebra vectorial
        Case "dot", "dist", "angle"
            ' Sintaxis: dot(u(), v()), dist(u(), v()), angle(u(), v())
            result->isNum = True: result->numVal = mathNan_()
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Then
                Dim arrNU As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arrNV As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Select Case fn
                Case "dot"   : result->isNum = True: result->numVal = mxDot_(arrNU, arrNV)
                Case "dist"  : result->isNum = True: result->numVal = mxDist_(arrNU, arrNV)
                Case "angle" : result->isNum = True: result->numVal = mxAngle_(arrNU, arrNV)
                End Select
            End If
        Case "norm"
            ' Sintaxis: norm(u())
            result->isNum = True: result->numVal = mathNan_()
            If fe->argCnt = 1 Andalso a0 <> 0 Andalso a0->isNum = 0 Then
                Dim arrNU As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                result->numVal = mxNorm_(arrNU)
            End If
        Case "mxcross", "cross"
            ' Sintaxis: cross(u(), v(), res())
            result->isNum = True: result->isBool = True
            result->isComplex = False: result->isRational = False
            result->strVal = ""
            result->imagVal = 0.0: result->numVal = 0.0
            If fe->argCnt = 3 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a2 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Andalso a2->isNum = 0 Then
                Dim arrNU As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim arrNV As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                Dim destN As String = Iif(Cast(ExprTyp Ptr, fe->args[2])->typ = 2, Cast(VarExpr Ptr, fe->args[2])->nombre, a2->strVal)
                result->numVal = Iif(mxCross_(arrNU, arrNV, destN), -1.0, 0.0)
            End If
        Case "mxnormalize", "normalize"
            ' Sintaxis: normalize(u(), res())
            result->isNum = True: result->isBool = True
            result->isComplex = False: result->isRational = False
            result->strVal = ""
            result->imagVal = 0.0: result->numVal = 0.0
            If fe->argCnt = 2 Andalso a0 <> 0 Andalso a1 <> 0 Andalso a0->isNum = 0 Andalso a1->isNum = 0 Then
                Dim arrNU As String = Iif(Cast(ExprTyp Ptr, fe->args[0])->typ = 2, Cast(VarExpr Ptr, fe->args[0])->nombre, a0->strVal)
                Dim destN As String = Iif(Cast(ExprTyp Ptr, fe->args[1])->typ = 2, Cast(VarExpr Ptr, fe->args[1])->nombre, a1->strVal)
                result->numVal = Iif(mxNormalize_(arrNU, destN), -1.0, 0.0)
            End If
            
            ' --- I) Números racionales exactos ---
        Case "rat"
            result->isNum = True: result->isRational = True
            If a0 <> 0 Then
                If a1 <> 0 Then
                    If a1->numVal > 0.0 Andalso a1->numVal < 1.0 Then
                        ' RAT(x, tol): aproximación racional con tolerancia (estilo Julia rationalize)
                        rFromDouble_(a0->numVal, result->ratNum, result->ratDen, a1->numVal)
                    Else
                        ' RAT(p, q): construcción exacta desde numerador y denominador enteros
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
            result->isNum = True
            If a0 <> 0 Then result->numVal = Iif(a0->isRational, a0->ratNum, Fix(a0->numVal))
        Case "den"
            result->isNum = True
            If a0 <> 0 Then result->numVal = Iif(a0->isRational, a0->ratDen, 1)
        Case "rinv"
            result->isNum = True: result->isRational = True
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
            result->isNum = True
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
            result->isNum = True: result->isRational = True
            If a0 <> 0 Andalso a1 <> 0 Then
                Dim p1 As Longint, q1 As Longint, p2 As Longint, q2 As Longint
                If a0->isRational Then p1 = a0->ratNum : q1 = a0->ratDen Else rFromDouble_(a0->numVal, p1, q1)
                If a1->isRational Then p2 = a1->ratNum : q2 = a1->ratDen Else rFromDouble_(a1->numVal, p2, q2)
                rMod_(p1, q1, p2, q2, result->ratNum, result->ratDen)
                result->numVal = Cdbl(result->ratNum) / Cdbl(result->ratDen)
            End If
            
            ' --- J) Números complejos ---
        Case "complex"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then result->numVal = a0->numVal
            If a1 <> 0 Then result->imagVal = a1->numVal
        Case "real"
            result->isNum = True
            If a0 <> 0 Then result->numVal = a0->numVal
        Case "imag"
            result->isNum = True
            If a0 <> 0 Then Result->numVal = a0->imagVal
        Case "cabs"
            result->isNum = True
            If a0 <> 0 Then result->numVal = cAbs_(a0->numVal, a0->imagVal)
        Case "carg"
            result->isNum = True
            If a0 <> 0 Then result->numVal = Atan2(a0->imagVal, a0->numVal)
        Case "conj"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then result->numVal = a0->numVal: result->imagVal = -a0->imagVal
        Case "rect"  ' RECT(r, phi): forma polar a rectangular
            ' Construye complejo desde forma polar (módulo r, ángulo phi en radianes)
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Andalso a1 <> 0 Then
                result->numVal = a0->numVal * Cos(a1->numVal)
                result->imagVal = a0->numVal * Sin(a1->numVal)
            End If
        Case "cexp"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cExp_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "clog"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cLog_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "clog10"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cLog10_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "csqrt"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cSqrt_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "csin"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cSin_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "ccos"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cCos_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "ctan"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cTan_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "deg", "degrees"
            result->isNum = True: result->isBool = False
            result->numVal = Iif(a0 <> 0 Andalso a0->isNum <> 0, mathDeg_(a0->numVal), mathNan_())
        Case "rad", "radians"
            result->isNum = True: result->isBool = False
            result->numVal = Iif(a0 <> 0 Andalso a0->isNum <> 0, mathRad_(a0->numVal), mathNan_())
        Case "csinh"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cSinh_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "ccosh"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cCosh_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "ctanh"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cTanh_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "casin"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cAsin_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "cacos"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cAcos_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "catan"
            result->isNum = True: result->isComplex = True
            If a0 <> 0 Then cAtan_(a0->numVal, a0->imagVal, result->numVal, result->imagVal)
        Case "cpolar"
            ' Sintaxis: CPOLAR(z [, modo]) -> modo 0 = modulo (defecto), modo 1 = angulo (rad)
            result->isNum = True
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
            If fe->argCnt < 1 Or a0 = 0 Then
                evalError_("CALLFUNC requires a function reference as first argument")
                Exit Select
            End If
            
            If g_evalError Then Exit Select
            If fe->argCnt >= 1 Andalso a0 <> 0 Then
                Dim callArgs(0 To 63) As ValueT Ptr
                Dim nCall As Integer = fe->argCnt - 1
                For k As Integer = 0 To nCall - 1
                    callArgs(k) = evaluate(fe->args[k + 1])
                Next
                Dim rPtr As ValueT Ptr = evalFuncRef_(a0->strVal, @callArgs(0), nCall)
                If g_evalError Then
                    If rPtr <> 0 Then Deallocate(rPtr)
                    Exit Select
                End If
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
            
            
            
            ' --- K) Funciones definidas por el usuario (FUNCTION) y acceso a arrays ---
        Case Else
            ' 1. Comprobar si es una FUNCTION definida por el usuario
            ' Crea un búfer dinámico de punteros y copias seguras de ValueT.
            Dim userProcIdx As Integer = procFind_(fn)
            If userProcIdx >= 0 Andalso g_procs(userProcIdx).isFunc Then
                Dim nArgs As Integer = fe->argCnt
                ' Reservar al menos una entrada: Callocate(0) puede devolver 0.
                Dim argSlots As Integer = Iif(nArgs > 0, nArgs, 1)
                ' Búfer dinámico de punteros a ValueT
                Dim uArgs As ValueT Ptr Ptr = Callocate(argSlots * Sizeof(ValueT Ptr))
                If uArgs = 0 Then
                    evalError_("Runtime error: Out of memory in FUNCTION call")
                    Return result
                End If
                For ua As Integer = 0 To nArgs - 1
                    Dim tmpV As ValueT Ptr = evaluate(fe->args[ua])
                    ' New ValueT inicializa correctamente los miembros String.
                    Dim copyV As ValueT Ptr = New ValueT
                    If tmpV <> 0 Then
                        ' Copia completa y segura, incluido strVal As String.
                        *copyV = *tmpV
                    Else
                        copyV->isNum = True
                        copyV->numVal = 0
                    End If
                    uArgs[ua] = copyV
                Next
                
                ' callUserProc_ devuelve un ValueT creado con Callocate.
                Dim fnRes As ValueT Ptr = callUserProc_(userProcIdx, uArgs, nArgs)
                ' Liberar las copias creadas con New
                For ua As Integer = 0 To nArgs - 1
                    If uArgs[ua] <> 0 Then Delete uArgs[ua]
                Next
                ' Liberar el búfer de punteros creado con Callocate
                Deallocate(uArgs)
                ' Copiar el resultado al ValueT del pool y liberar el retorno
                '''If fnRes <> 0 Then *result = *fnRes: Deallocate(fnRes)
                If fnRes <> 0 Then
                    result->isNum = fnRes->isNum
                    result->isBool = fnRes->isBool
                    result->isComplex = fnRes->isComplex
                    result->isRational = fnRes->isRational
                    result->numVal = fnRes->numVal
                    result->imagVal = fnRes->imagVal
                    result->ratNum = fnRes->ratNum
                    result->ratDen = fnRes->ratDen
                    result->strVal = fnRes->strVal
                    Deallocate(fnRes)
                End If
                Return result
            End If
            
            ' 2. Comprobar si es acceso indexado a un array 1D o 2D
            Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, fn)
            If arr <> 0 Then
                If fe->argCnt <> arr->dims Or a0 = 0 Then
                    evalError_("Wrong number of dimensions for array: " & fn)
                    Return result
                End If
                Dim idx1 As Integer = Int(a0->numVal)
                Dim idx2 As Integer = Iif(arr->dims = 2 And a1 <> 0, Int(a1->numVal), arr->lowerBound2)
                
                If idx1 < arr->lowerBound Or idx1 > arr->upperBound Or (arr->dims = 2 And (idx2 < arr->lowerBound2 Or idx2 > arr->upperBound2)) Then
                    evalError_("Subscript out of range: " & fn)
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
                            result->isNum = True: result->isComplex = True
                        End If
                    End If
                End If
            Else
                evalError_("Unknown function or array: " & fn)
            End If
        End Select
    End Select
    
    Return result
End Function
