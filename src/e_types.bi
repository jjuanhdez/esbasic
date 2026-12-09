' e_types.bi - Definiciones de Tipos, Nodos AST y Estado Global

/'
Índice de identificadores de nodos del AST:

[Expresiones - ExprTyp.typ]
0 : NumberExpr    (Literal numérico Double)
1 : StringExpr    (Literal de cadena)
2 : VarExpr       (Variable escalar, constante predefinida o campo p.x)
3 : OpExpr        (Operador unario Not o binario +, -, *, /, \, Mod, ^, &, rel, lóg)
4 : FuncExpr      (Llamada a función integrada/usuario o acceso a array)
5 : BoolExpr      (Literal booleano true / False)
6 : ComplexExpr   (Literal imaginario/complejo a + bi)
7 : RationalExpr  (Literal racional exacto p/qr)

[Sentencias - StmtTyp.typ]
0 : PrintStmt        1 : InputStmt       2 : AssignStmt      3 : GotoStmt
4 : IfThenStmt       5 : End             6 : GosubStmt       7 : ReturnStmt
8 : ForStmt          9 : NextStmt       10 : WhileStmt      11 : WendStmt
12 : ElseIfStmt     13 : ElseStmt       14 : EndIfStmt      15: 
16 :                17 : Inverse        18 : Normal         19 : SleepStmt
20 : DimStmt        21 : EraseStmt      22 : SwapStmt       23 : ForInStmt
24 : BreakStmt      25 : MultiStmt      26 : ContinueStmt   27 : AlertStmt
28 : DoStmt         29 : LoopStmt       30 : RedimStmt      31 : ListOpStmt
32 :                33 :                34 :                35: 
36 : IncDecStmt     37 : SplitStmt      38 : Stop           39 : SystemStmt
40 : LocateStmt     41 : ColorStmt      42 : Beep           43 : SoundStmt
44 : SelectStmt     45 : CaseStmt       46 : EndSelect      47 : PlaySoundStmt
48 : MatPrintStmt   49 : DictStmt       50 : OpenStmt       51 : CloseStmt
52 : FileOpStmt     53 : SubstrAssignStmt 54 : ReadStmt     55 : RestoreStmt
56 : NopStmt        57 : DimTypeStmt    58 : CallSubStmt    59 : LocalStmt
60 : ExitProcStmt   61 : Clear          62 : Cls            63 : PutGetStmt
64 : PlayStmt       65 : ShellStmt      66 : EnvironStmt
'/

' 1. TOKENS Y TABLA HASH DE CACHÉ (MapT)
Enum TokenType
    'TK_NULL       ' <-- Tipo Nulo (Por defecto para inicializaciones)
    TK_WORD   ' = 0
    TK_NUMBER      ' Similar a Dartmouth BASIC / Commodore 64 (todos los números se evaluaban internamente en coma flotante)
    'TK_INTEGER
    'TK_DOUBLE
    TK_STRING      ' <-- Tipo cadena
    TK_OPERATOR
    TK_LPAREN
    TK_RPAREN
    TK_COMMA
    TK_SEMICOLON
    TK_COLON
    TK_EQUALS
    TK_LINE
    TK_LABEL
    TK_EOF
    TK_LBRACE      ' {
    TK_RBRACE      ' }
    TK_COMPOUND_ASSIGN
    TK_INCDEC
    TK_HASH        ' #
    '    TK_BOOLEAN     ' <-- Tipo booleano
    '    TK_COMPLEX     ' <-- Tipo complejo
    '    TK_RATIONAL    ' <-- Tipo racional (fracciones)
    'TK_DICCIO     ' <-- Tipo diccionario/mapa
    'TK_FUNCREF    ' <-- Tipo de dato para referencias/punteros de función
End Enum

Enum TokenizeSt   
    '    TOKST_DEFAULT
    '    TOKST_WORD
    '    TOKST_NUMBER
    '    TOKST_STRG
    '    TOKST_COMMENT
    ST_NORMAL = 0
    ST_IN_STRING
    ST_IN_COMMENT
    ST_IN_BLOCK_COMMENT
End Enum

' Define a data structure
Type TokenT
    txt As String
    typ As TokenType
End Type

Type TokenListT
    cnt As Integer
    capacity As Integer
    tokens As TokenT Ptr
End Type

Type MapEntryT
    key As String
    value As String
    inUse As Boolean
End Type

Type MapT
    '    entries As MapEntryT Ptr
    buckets As MapEntryT Ptr
    capacity As Integer
    cnt As Integer
End Type


' 2. VALORES EN TIEMPO DE EJECUCIÓN (ValueT) Y COLECCIONES
Type ValueT
    isNum As Boolean
    isBool As Boolean
    isComplex As Boolean
    isRational As Boolean
    ratNum As Longint     ' Numerador (p)
    ratDen As Longint     ' Denominador (q > 0)
    numVal As Double      ' Parte real (o valor numérico)
    strVal As String
    imagVal As Double     ' Parte imaginaria (0 si es real)
End Type

Type ArrayItemT
    nombre As String
    isStr As Boolean
    dims As Integer           ' 1 o 2 dimensiones
    lowerBound As Integer     ' Límite inferior 1ª dimensión (0 por defecto)
    upperBound As Integer     ' Límite superior 1ª dimensión
    lowerBound2 As Integer    ' Límite inferior 2ª dimensión (0 por defecto)
    upperBound2 As Integer    ' Límite superior 2ª dimensión (0 si es 1D)
    numData As Double Ptr
    strData As String Ptr
End Type

Type ArrayListT
    cnt As Integer
    capacity As Integer
    items As ArrayItemT Ptr
End Type
' diccio
Type DictItemT
    nombre As String
    mapPtr As MapT Ptr
End Type

Type DictListT
    cnt As Integer
    capacity As Integer
    items As DictItemT Ptr
End Type


' 3. NODOS DEL AST DE EXPRESIONES (ExprTyp)
Type ExprTyp
    typ As Integer  ' 0=Number, 1=String, 2=Variable, 3=Operator, 4=FuncCall, 5=Boolean
End Type

Type NumberExpr
    bbase As ExprTyp
    valor As Double
End Type

Type StringExpr
    bbase As ExprTyp
    valor As String
End Type

Type VarExpr
    bbase As ExprTyp
    nombre As String
End Type

Type OpExpr
    bbase As ExprTyp
    oper As String    ' =, +, -, *, /, \, mod, ^, &, <, >, <=, >=, <>, and, or, xor, not
    izda As Any Ptr
    dcha As Any Ptr
End Type

Type FuncExpr
    bbase As ExprTyp
    nombre As String
    ''args(0 To 15) As Any Ptr
    args As Any Ptr Ptr      ' Puntero a un array dinámico de punteros (sin límite)
    argCnt As Integer
    argCap As Integer        ' Capacidad reservada actualmente
End Type

Type BoolExpr
    bbase As ExprTyp
    valor As Boolean
End Type

Type ComplexExpr
    bbase As ExprTyp      ' typ = 6
    re As Double
    im As Double
End Type

Type RationalExpr
    bbase As ExprTyp      ' typ = 7
    num As Longint
    den As Longint
End Type


' 4. NODOS DEL AST DE SENTENCIAS (StmtTyp)
Type StmtTyp
    typ As Integer
    ' 0=Print, 1=Input, 2=Assign, 3=Goto, 4=IfThen, 5=End, 6=GoSub, 7=Return
    ' 8=For, 9=Next, 10=While, 11=Wend, 12=ElseIf, 13=Else, 14=EndIf
    ' 15=Cls, 16=Clear, 17=Inverse, 18=Normal, 19=Sleep, 20=Dim
    ' 21=Erase, 22=Swap, 23=ForIn, 24=Break, 25=MultiStmt
    ' 26=Continue, 27=Alert, 28=Do, 29=Loop
    ' 30=Redim, 31=Push/Append, 32=Pop, 33=Insert, 34=Delete
    ' 35=Sort/Reverse, 36=IncDec, 37=Split, 38=Stop, 39=System
    ' 40=Locate/At, 41=Color, 42=Beep, 43=Sound, 44=SelectCase
    ' 45=CaseBranch, 46=EndSelect, 47=PlaySound, 48=MatPrint, 49=DictStmt
End Type

Type StmtListT
    cnt As Integer
    capacity As Integer
    stmts As Any Ptr Ptr
End Type

Type ParserT
    tokens As TokenListT Ptr
    posic As Integer
    inProcScope As Integer ' 0 = ámbito global, 1 = dentro de SUB o FUNCTION
End Type

' Un elemento dentro de una lista PRINT (expresión + separador que le sigue)
Type PrintItem
    expr As Any Ptr
    expr2 As Any Ptr    ' Segundo argumento opcional (ej. color de fondo en COLOR(fg, bg))
    isTab As Boolean    ' True si es TAB(n)
    isSpc As Boolean    ' True si es SPC(n) o SPACE(n)
    isColor As Boolean  ' True si es COLOR(fg [, bg])
    sep As Integer      ' 0=ninguno, 1=punto y coma (;), 2=coma (,)
End Type

Type PrintStmt
    bbase As StmtTyp
    items(0 To 63) As PrintItem
    itemCnt As Integer
    noNewline As Boolean     ' True si termina en ; o ,
    usingExpr As Any Ptr     ' Formato opcional para PRINT USING "####"; ...
    fileChanExpr As Any Ptr  ' Expresión de canal #n (0 si es salida por consola)
End Type

Type InputStmt
    bbase As StmtTyp
    prompt As String         ' Texto opcional entre comillas
    vars(0 To 31) As String
    varCnt As Integer
    isLineInput As Boolean   ' True si es LINE INPUT #n, var$
    showQuestion As Boolean  ' True si lleva ";" tras el prompt o no hay prompt; False si lleva ","    
    sameLine As Boolean      ' True si lleva ";" justo después de INPUT
    fileChanExpr As Any Ptr  ' Expresión de canal #n (0 si es entrada por teclado)
End Type

Type AssignStmt
    bbase As StmtTyp
    nombre As String
    indexExpr As Any Ptr      ' 1er índice (<> 0 si es array)
    indexExpr2 As Any Ptr     ' 2º índice (<> 0 si es array 2D)
    compoundOp As String      ' "" para "=", o "+=", "-=", "*=", "/=", "\=", "^=", "&="
    expr As Any Ptr
End Type

Type SubstrAssignStmt
    bbase As StmtTyp      ' typ = 53
    funcMode As Integer   ' 1 = LEFT$, 2 = MID$, 3 = RIGHT$
    varName As String
    arg1Expr As Any Ptr   ' Posición (en MID$) o longitud (en LEFT$/RIGHT$)
    arg2Expr As Any Ptr   ' Longitud opcional en MID$ (0 si no se indica)
    valExpr As Any Ptr    ' Expresión de cadena a asignar (= "...")
End Type

Type GotoStmt
    bbase As StmtTyp
    label As String
End Type

Type IfThenStmt
    bbase As StmtTyp
    condition As Any Ptr
    label As String          ' Para: IF cond THEN ETIQUETA
    inlineStmt As Any Ptr    ' Para: IF cond THEN PRINT "OK" (una línea)
    elseStmt As Any Ptr      ' Para: IF cond THEN stmt1 ELSE stmt2 (una línea)
    nextBranchPos As Integer ' Salto a ELSEIF / ELSE / END IF (bloque multilínea)
    endIfPos As Integer      ' Salto al final del bloque IF
End Type

Type ElseIfStmt
    bbase As StmtTyp
    condition As Any Ptr
    nextBranchPos As Integer
    endIfPos As Integer
End Type

Type ElseStmt
    bbase As StmtTyp
    endIfPos As Integer
End Type

Type EndIfStmt
    bbase As StmtTyp
End Type

Type EndStmt
    bbase As StmtTyp
End Type
' Para GOSUB / RETURN
Type GosubStmt
    bbase As StmtTyp
    label As String
End Type

Type ReturnStmt
    bbase As StmtTyp
    retExpr As Any Ptr
End Type

Type ForStmt
    bbase As StmtTyp
    nombre As String
    fromExpr As Any Ptr
    toExpr   As Any Ptr
    stepExpr As Any Ptr
    endPos   As Integer   ' Posición del NEXT correspondiente (para BREAK)
End Type

Type ForInStmt
    bbase As StmtTyp
    varName As String     ' Variable iteradora (ej. item o nombre$)
    arrName As String     ' Nombre del array a recorrer
    endPos  As Integer    ' Posición del NEXT correspondiente
End Type

Type NextStmt
    bbase As StmtTyp
End Type
' Para WHILE / WEND
Type WhileStmt
    bbase As StmtTyp
    condition As Any Ptr
    wendPos As Integer
End Type

Type WendStmt
    bbase As StmtTyp
    whilePos As Integer
End Type
' Bucles
Type DoStmt
    bbase As StmtTyp
    condType As Integer   ' 0=sin condición (DO), 1=WHILE, 2=UNTIL
    condition As Any Ptr
    loopPos As Integer    ' Posición del LOOP correspondiente
End Type

Type LoopStmt
    bbase As StmtTyp
    condType As Integer   ' 0=sin condición (LOOP), 1=WHILE, 2=UNTIL
    condition As Any Ptr
    doPos As Integer      ' Posición del DO correspondiente
End Type

Type BreakStmt
    bbase As StmtTyp
    levelsExpr As Any Ptr ' Número de bucles a romper (0 = 1 bucle por defecto)
End Type

Type ContinueStmt
    bbase As StmtTyp
    levelsExpr As Any Ptr ' Niveles de bucle a saltar (0 = bucle actual por defecto)
End Type

Type MultiStmt  ' agrupar sentencias separadas por : dentro de una rama THEN o ELSE en una línea
    bbase As StmtTyp
    stmts(0 To 31) As Any Ptr
    stmtCnt As Integer
End Type

Type SleepStmt
    bbase As StmtTyp
    expr As Any Ptr       ' Milisegundos opcionales (si es 0, espera tecla)
End Type

Type AlertStmt
    bbase As StmtTyp
    expr As Any Ptr       ' Expresión o mensaje a mostrar en el aviso
End Type

Type DimDecl
    nombre As String
    lowExpr As Any Ptr    ' <> 0 si lleva "inicio TO fin" en 1ª dim
    sizeExpr As Any Ptr   ' Límite superior 1ª dim (0 si es lista vacía dim a())
    lowExpr2 As Any Ptr   ' <> 0 si lleva "inicio TO fin" en 2ª dim
    sizeExpr2 As Any Ptr  ' Límite superior 2ª dim (<> 0 si es 2D)
    initExprs(0 To 127) As Any Ptr   ' lista de expresiones iniciales
    initCnt As Integer    ' contador de esas expresiones iniciales
End Type

Type DimStmt
    bbase As StmtTyp
    decls(0 To 15) As DimDecl
    declCnt As Integer
End Type

Type SimpleStmt
    bbase As StmtTyp
End Type
' Matrices y arrays
Type RedimStmt
    bbase As StmtTyp
    preserva As Boolean
    nombre As String
    sizeExpr1 As Any Ptr
    sizeExpr2 As Any Ptr
End Type

Type EraseStmt
    bbase As StmtTyp
    names(0 To 15) As String
    nameCnt As Integer
End Type

Type SwapStmt
    bbase As StmtTyp
    leftName As String
    leftIdxExpr As Any Ptr   ' <> 0 si es array(i), 0 si es variable o array completo
    rightName As String
    rightIdxExpr As Any Ptr  ' <> 0 si es array(j), 0 si es variable o array completo
End Type

Type ListOpStmt
    bbase As StmtTyp      ' typ = 64 (31=ListOp, 40=Locate, 41=Color, 43=Sound, 47=PlaySound, 64=Play, 65=Shell, 66=Environ)
    opMode As Integer     ' 0=push/append, 1=pop, 2=insert, 3=delete, 4=sort, 5=reverse
    arrName As String
    targetVar As String   ' variable destino opcional en POP (ej. pop lista, x)
    arg1Expr As Any Ptr   ' valor (push), índice (insert/delete), inicio (sort)
    arg2Expr As Any Ptr   ' valor (insert), fin (sort)
    arg3Expr As Any Ptr   ' columna clave opcional (sort 2D)
    hasRange As Boolean   ' True si lleva ", inicio, fin [, columna]"
End Type

Type IncDecStmt
    bbase As StmtTyp
    varName As String
    idxExpr1 As Any Ptr
    idxExpr2 As Any Ptr
    stepExpr As Any Ptr   ' Incremento opcional (por defecto 1): inc x, 5
    isDec As Boolean      ' False = INC, True = DEC
End Type

Type SplitStmt
    bbase As StmtTyp
    arrName As String     ' Nombre del array destino (debe acabar en $)
    strExpr As Any Ptr    ' Cadena a dividir
    sepExpr As Any Ptr    ' Delimitador
End Type

Type MatPrintStmt
    bbase As StmtTyp      ' typ = 48
    arrName As String
    fmtExpr As Any Ptr    ' Cadena de formato opcional (ej. "0.00" o "###.##")
End Type
' Diccionarios
Type DictStmt
    bbase As StmtTyp      ' typ = 49 (0=DICT crear, 1=DSET, 2=DDEL, 3=DCLEAR, 4=DKEYS)
    mode As Integer
    dictName As String
    arrName As String
    keyExpr As Any Ptr
    valExpr As Any Ptr
End Type
' Para SELECT / CASE
Type CaseItemT
    itemTyp As Integer    ' 0 = valor exacto, 1 = rango (expr1 TO expr2), 2 = relacional (IS op expr1)
    relOp As String       ' "<", "<=", ">", ">=", "=", "<>"
    expr1 As Any Ptr
    expr2 As Any Ptr
End Type

Type CaseStmt
    bbase As StmtTyp      ' typ = 45
    items(0 To 15) As CaseItemT
    itemCnt As Integer
    isElse As Boolean
    nextCasePos As Integer
    endSelectPos As Integer
End Type

Type SelectStmt
    bbase As StmtTyp      ' typ = 44
    testExpr As Any Ptr
    firstCasePos As Integer
    endSelectPos As Integer
End Type
' I/O
Type OpenStmt
    bbase As StmtTyp      ' typ = 50
    pathExpr As Any Ptr
    modeStr As String
    chanExpr As Any Ptr
End Type

Type CloseStmt
    bbase As StmtTyp      ' typ = 51
    chanExprs(0 To 15) As Any Ptr
    chanCnt As Integer    ' 0 = cerrar todos los canales abiertos
End Type

Type FileOpStmt
    bbase As StmtTyp      ' typ = 52 (0=SEEK, 1=KILL, 2=NAME/RENAME)
    mode As Integer
    expr1 As Any Ptr      ' Canal #n (en SEEK) o ruta origen (en KILL/NAME)
    expr2 As Any Ptr      ' Posición (en SEEK) o ruta destino (en NAME)
End Type

Type PutGetStmt
    bbase As StmtTyp      ' typ = 63 (PUT # / GET # binario)
    isGet As Boolean      ' False = PUT #, True = GET #
    chanExpr As Any Ptr   ' Canal #n
    posExpr As Any Ptr    ' Posición opcional en bytes (base 1; 0 si se omite: PUT #1, , var)
    targetName As String  ' Nombre de variable o array (en GET # o PUT # array)
    isWholeArr As Boolean ' True si lleva () vacío (ej. PUT #1, , arr() o GET #1, , arr())
    idx1Expr As Any Ptr   ' Índice 1 opcional (ej. GET #1, , arr(i))
    idx2Expr As Any Ptr   ' Índice 2 opcional (ej. GET #1, , m(i, j))
    valExpr As Any Ptr    ' Expresión a escribir en PUT # (si no es array completo)
End Type


' 5. DATOS ESTÁTICOS (DATA/READ), ESTRUCTURAS (TYPE) Y PROCEDIMIENTOS (SUB/FUNC)
' DATA
Type DataItemT
    isNum As Boolean
    isBool As Boolean
    isComplex As Boolean
    isRational As Boolean
    ratNum As Longint
    ratDen As Longint
    numVal As Double
    imagVal As Double
    strVal As String
End Type

Type ReadStmt
    bbase As StmtTyp      ' typ = 54
    vars(0 To 31) As String
    idx1Exprs(0 To 31) As Any Ptr   ' Soporte para READ a(i)
    idx2Exprs(0 To 31) As Any Ptr   ' Soporte para READ m(i, j)
    varCnt As Integer
End Type

Type RestoreStmt
    bbase As StmtTyp      ' typ = 55
    targetLabel As String ' Vacío si es RESTORE sin argumentos
End Type
' TYPE
Type TypeFieldT
    fieldName As String
    isStr As Boolean
    defaultVal As String
End Type

Type TypeDefT
    typeName As String
    fields(0 To 31) As TypeFieldT
    fieldCnt As Integer
End Type

Type DimTypeStmt
    bbase As StmtTyp      ' typ = 57
    varName As String
    typeName As String
    isArray As Boolean
    lbExpr As Any Ptr
    ubExpr As Any Ptr
    lbExpr2 As Any Ptr
    ubExpr2 As Any Ptr
End Type
' Para SUB / FUNCTION
Type ParamDefT
    paramName As String
    isByRef As Boolean
    isArray As Boolean    ' <-- NUEVO: True si se declaró como param()
End Type

Type ProcDefT
    procName As String    ' En minúsculas
    origName As String    ' Nombre original (para asignación estilo QBasic: funcName = val)
    isFunc As Boolean     ' False = SUB, True = FUNCTION
    params(0 To 15) As ParamDefT
    paramCnt As Integer
    bodyStmts As Any Ptr  ' StmtListT Ptr con las sentencias internas del SUB/FUNCTION
    localLbls As MapT Ptr ' Etiquetas internas propias del procedimiento
End Type
' Nodos AST para invocación de SUB (typ = 58), LOCAL (typ = 59) y EXIT SUB/FUNCTION (typ = 60)
Type CallSubStmt
    bbase As StmtTyp      ' typ = 58
    procName As String
    argCnt As Integer
    args(0 To 15) As Any Ptr
End Type

Type LocalStmt
    bbase As StmtTyp      ' typ = 59
    vars(0 To 31) As String
    varCnt As Integer
End Type

Type ExitProcStmt
    bbase As StmtTyp      ' typ = 60
    isFunc As Boolean
    retExpr As Any Ptr    ' Opcional: soporta RETURN expr dentro de FUNCTION
End Type

Type SavedVarT
    varName As String
    existed As Boolean
    oldVal As String
End Type

Type SavedAliasT          ' <-- NUEVO: guarda alias de arrays sombreados en el marco
    aliasName As String
    existed As Boolean
    oldTarget As String
End Type

Type CallFrameT
    procIdx As Integer
    savedVars As SavedVarT Ptr
    savedCnt As Integer
    savedCap As Integer
    savedAliases As SavedAliasT Ptr  ' <-- NUEVO
    aliasCnt As Integer              ' <-- NUEVO
    aliasCap As Integer              ' <-- NUEVO
    exitRequested As Boolean
End Type


' 6. ESTADO GLOBAL Y PILAS DE EJECUCIÓN DEL INTÉRPRETE
' Pila FOR
Type ForStateT
    isForIn As Boolean
    nombre As String
    arrName As String
    currIdx As Integer
    limit As Double
    stepv As Double
    returnStmt As Integer
End Type

Type LoopFrameT  ' para casos 8, 9, 10, 23 y 24
    isForType As Boolean  ' True si es FOR o FOR IN (usa forStack); False si es WHILE
    endStmt   As Integer  ' Índice del NEXT o WEND donde termina este bucle
End Type


' --- Variables Globales ---
' --- Tablas de datos estáticos (DATA / READ / RESTORE) ---
Dim Shared g_dataExprs() As Any Ptr
Dim Shared g_dataExprCnt As Integer
Dim Shared g_dataExprCap As Integer
Dim Shared g_dataItems() As DataItemT
Dim Shared g_dataCnt As Integer
Dim Shared g_dataCap As Integer
Dim Shared g_dataPtr As Integer
Dim Shared g_dataLabels As MapT Ptr
' --- Tablas de estructuras TYPE y tipos primitivos explícitos ---
Dim Shared g_typeDefs() As TypeDefT
Dim Shared g_typeDefCnt As Integer
Dim Shared g_typeDefCap As Integer
Dim Shared g_varTypes As MapT Ptr      ' Mapea nombre_variable -> nombre_tipo (ej. "p" -> "punto")
Dim Shared g_strVars As MapT Ptr       ' Variables escalares declaradas con DIM x AS STRING (sin $)
Dim Shared g_arrayAliases As MapT Ptr  ' <-- NUEVO: mapea param_array -> nombre_array_real
' --- Tablas y pila de llamadas de SUB y FUNCTION ---
Dim Shared g_procs() As ProcDefT
Dim Shared g_procCnt As Integer
Dim Shared g_procCap As Integer
Dim Shared g_callStack(0 To 255) As CallFrameT
Dim Shared g_callDepth As Integer
' --- Entorno de ejecución principal ---
Dim Shared g_vars As MapT Ptr
Dim Shared g_lbls As MapT Ptr
Dim Shared g_arrays As ArrayListT Ptr
Dim Shared g_dicts As DictListT Ptr
Dim Shared g_stmts As StmtListT Ptr
'Dim Shared g_currStmt As Integer
Dim Shared g_parseError As Integer
' --- Pilas de control de flujo (FOR, WHILE/DO, GOSUB, SELECT CASE) ---
Dim Shared forStack(0 To 255) As ForStateT
Dim Shared forTop As Integer
Dim Shared loopStack(0 To 255) As LoopFrameT
Dim Shared loopTop As Integer
Dim Shared gosubStack(0 To 255) As Integer
Dim Shared gosubForTop(0 To 255) As Integer
Dim Shared gosubLoopTop(0 To 255) As Integer
Dim Shared gosubTop As Integer
Dim Shared selActiveVal(0 To 63) As ValueT
Dim Shared selMatched(0 To 63) As Boolean
Dim Shared selExecTop As Integer = -1
' --- Estado de consola ---
Dim Shared g_fgColor As Integer = 7
Dim Shared g_bgColor As Integer = 0


' 7. UTILIDADES DE CONSOLA (parseColorVal_)
Declare Function parseColorVal_(v As ValueT Ptr) As Integer

#Ifdef __FB_WIN32__
Declare Function WinBeep_ Lib "kernel32" Alias "Beep" (Byval dwFreq As Ulong, Byval dwDuration As Ulong) As Long
Declare Function WinPlaySound_ Lib "winmm" Alias "PlaySoundA" (Byval pszSound As Zstring Ptr, Byval hmod As Any Ptr, Byval fdwSound As Ulong) As Long
Declare Function WinMciSend_ Lib "winmm" Alias "mciSendStringA" (Byval lpszCommand As Zstring Ptr, Byval lpszReturnString As Zstring Ptr, Byval cchReturn As Ulong, Byval hwndCallback As Any Ptr) As Ulong
#EndIf

Function parseColorVal_(v As ValueT Ptr) As Integer
    If v = 0 Then Return 7
    If v->isNum Then Return Int(v->numVal) And 15
    Select Case Lcase(Trim(v->strVal))
    Case "black"         : Return 0
    Case "blue"          : Return 1
    Case "green"         : Return 2
    Case "cyan"          : Return 3
    Case "red"           : Return 4
    Case "magenta"       : Return 5
    Case "brown"         : Return 6
    Case "white", "gray" : Return 7
    Case "darkgray"      : Return 8
    Case "lightblue"     : Return 9
    Case "lightgreen"    : Return 10
    Case "lightcyan"     : Return 11
    Case "lightred"      : Return 12
    Case "lightmagenta"  : Return 13
    Case "yellow"        : Return 14
    Case "brightwhite"   : Return 15
    Case Else            : Return 7
    End Select
End Function
