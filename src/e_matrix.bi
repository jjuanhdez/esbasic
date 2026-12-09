' e_matrix.bi - Álgebra Lineal, Operaciones Matriciales, Vectores y Polinomios

/'
Módulo de cálculo matricial y vectorial sobre arrays numéricos 1D y 2D:
- Constructores y propiedades: mxId, mxOnes, mxZeros, mxRnd, mxDiag, mxLinspace,
mxVander, mxCopy, mxReshape, mxRows, mxCols, mxTrace, mxNorm, mxSum, mxMean,
mxMin, mxMax, mxEqual, mxSym, mxPrint.
- Álgebra lineal avanzada: mxAdd, mxSub, mxScale, mxTrans, mxProd, mxOuter,
mxHadamard, mxDivEl, mxPowEl, mxPow, mxDet, mxInv, mxSolve, mxLU, mxQR,
mxCholesky, mxJacobi, mxRank.
- Álgebra vectorial 1D: dot, norm, dist, angle, cross, normalize.
- Polinomios y teoría de números sobre arrays: polyder, polyint, primefactors.
'/

'' Los lenguajes más influyentes en cálculo matricial son Dartmouth BASIC (MAT),
'' MATLAB / GNU Octave, NumPy (Python), APL / J y Julia.

#include once "e_types.bi"
#include once "e_arrays.bi"
#include once "string.bi"      ' para Format

Private Const MX_EPS As Double = 1e-12

' HELPERS INTERNOS DE VALIDACIÓN, INDEXACIÓN LINEAL Y CREACIÓN DE DESTINO
' Devuelve True si el array existe, es numérico y tiene exactamente reqDims dimensiones
Private Function mxValidNum_(arr As ArrayItemT Ptr, reqDims As Integer = 0) As Boolean
If arr = 0 Orelse arr->isStr Then Return False
If reqDims > 0 Andalso arr->dims <> reqDims Then Return False
Return True
End Function

' Calcula filas y columnas de un array 2D (o vector 1D como columna Nx1)
Private Sub mxShape_(arr As ArrayItemT Ptr, Byref rows As Integer, Byref cols As Integer)
    If arr->dims = 1 Then
        rows = arr->upperBound - arr->lowerBound + 1
        cols = 1
    Else
        rows = arr->upperBound - arr->lowerBound + 1
        cols = arr->upperBound2 - arr->lowerBound2 + 1
    End If
End Sub

' Crea o redimensiona la matriz destino 2D con índices 0..rows-1, 0..cols-1
Private Function mxEnsure2D_(destName As String, rows As Integer, cols As Integer) As ArrayItemT Ptr
    If rows < 1 Or cols < 1 Then Return 0
    If Not arrayCreate_(g_arrays, destName, 2, 0, rows - 1, 0, cols - 1) Then Return 0
    Return arrayFind_(g_arrays, destName)
End Function

' Crea o redimensiona el vector destino 1D con índices 0..n-1
Function mxEnsure1D_(destName As String, n As Integer) As ArrayItemT Ptr
    If n < 1 Then Return 0
    If Not arrayCreate_(g_arrays, destName, 1, 0, n - 1) Then Return 0
    Return arrayFind_(g_arrays, destName)
End Function

' 1. CONSTRUCTORES DE MATRICES ESPECIALES (MXID, MXONES, MXZEROS, MXRND, MXDIAG)
' Matriz identidad de orden n x n
Function mxId_(destName As String, n As Integer) As Double
    If n < 1 Then Print "Invalid matrix size in MXID": Return 0
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, n, n)
    If dst = 0 Then Return 0
    For i As Integer = 0 To n - 1
        dst->numData[i * n + i] = 1.0
    Next
    Return 1
End Function

' Matriz de unos de dimensión rows x cols
Function mxOnes_(destName As String, rows As Integer, cols As Integer) As Double
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, rows, cols)
    If dst = 0 Then Print "Invalid matrix size in MXONES": Return 0
    For i As Integer = 0 To rows * cols - 1
        dst->numData[i] = 1.0
    Next
    Return 1
End Function

' Matriz de ceros de dimensión rows x cols
Function mxZeros_(destName As String, rows As Integer, cols As Integer) As Double
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, rows, cols)
    If dst = 0 Then Print "Invalid matrix size in MXZEROS": Return 0
    Return 1
End Function

' Matriz aleatoria uniforme en [0, 1) de dimensión rows x cols
Function mxRnd_(destName As String, rows As Integer, cols As Integer) As Double
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, rows, cols)
    If dst = 0 Then Print "Invalid matrix size in MXRND": Return 0
    For i As Integer = 0 To rows * cols - 1
        dst->numData[i] = Rnd()
    Next
    Return 1
End Function

' Copia profunda de una matriz o vector numérico
Function mxCopy_(srcName As String, destName As String) As Double
    Dim src As ArrayItemT Ptr = arrayFind_(g_arrays, srcName)
    If Not mxValidNum_(src) Then Print "Invalid numeric vector/matrix in MXCOPY": Return 0
    
    Dim r As Integer, c As Integer, i As Integer
    If src->dims = 1 Then
        r = src->upperBound - src->lowerBound + 1
        Dim dst As ArrayItemT Ptr = mxEnsure1D_(destName, r)
        If dst = 0 Then Return 0
        For i = 0 To r - 1: dst->numData[i] = src->numData[i]: Next
    Else
        
        mxShape_(src, r, c)
        Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, r, c)
        If dst = 0 Then Return 0
        For i = 0 To r * c - 1: dst->numData[i] = src->numData[i]: Next
    End If
    Return 1
End Function

' Producto exterior (tensorial) de dos vectores 1D: M(i, j) = u(i) * v(j)
Function mxOuter_(uName As String, vName As String, destName As String) As Double
    Dim u As ArrayItemT Ptr = arrayFind_(g_arrays, uName)
    Dim v As ArrayItemT Ptr = arrayFind_(g_arrays, vName)
    If Not mxValidNum_(u, 1) Or Not mxValidNum_(v, 1) Then
        evalError_("Invalid 1D numeric vectors in MXOUTER"): Return 0
    End If
    
    Dim m As Integer = u->upperBound - u->lowerBound + 1
    Dim n As Integer = v->upperBound - v->lowerBound + 1
    If m < 1 Or n < 1 Then Return 0
    
    Dim tmpU(0 To m - 1) As Double
    Dim tmpV(0 To n - 1) As Double
    Dim i As Integer, j As Integer
    For i = 0 To m - 1: tmpU(i) = u->numData[i]: Next
    For j = 0 To n - 1: tmpV(j) = v->numData[j]: Next
    
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, m, n)
    If dst = 0 Then Return 0
    For i = 0 To m - 1
        For j = 0 To n - 1
            dst->numData[i * n + j] = tmpU(i) * tmpV(j)
        Next
    Next
    Return 1
End Function

' Reorganiza un vector 1D o matriz 2D a una nueva forma (rows x cols) conservando los elementos por filas
Function mxReshape_(srcName As String, rows As Integer, cols As Integer, destName As String) As Double
    Dim src As ArrayItemT Ptr = arrayFind_(g_arrays, srcName)
    If Not mxValidNum_(src) Then evalError_("Invalid numeric vector/matrix in MXRESHAPE"): Return 0
    If rows < 1 Or cols < 1 Then evalError_("Invalid target dimensions in MXRESHAPE"): Return 0
    
    Dim rOld As Integer, cOld As Integer
    mxShape_(src, rOld, cOld)
    Dim total As Integer = rOld * cOld
    If total <> rows * cols Then
        evalError_("Element count mismatch in MXRESHAPE ("" & total" & " vs "" & rows * cols" & ")"): Return 0
    End If
    
    ' Copia temporal para soportar reshape in-place (srcName = destName)
    Dim tmp(0 To total - 1) As Double
    For i As Integer = 0 To total - 1: tmp(i) = src->numData[i]: Next
    
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, rows, cols)
    If dst = 0 Then Return 0
    For i As Integer = 0 To total - 1: dst->numData[i] = tmp(i): Next
    Return 1
End Function

' Genera un vector 1D con n puntos equiespaciados entre ini y fin (inclusive)
Function mxLinspace_(destName As String, startVal As Double, endVal As Double, n As Integer) As Double
    If n < 1 Then evalError_("Invalid point count in MXLINSPACE"): Return 0
    Dim dst As ArrayItemT Ptr = mxEnsure1D_(destName, n)
    If dst = 0 Then Return 0
    
    If n = 1 Then
        dst->numData[0] = startVal
    Else
        Dim stepVal As Double = (endVal - startVal) / (n - 1)
        For i As Integer = 0 To n - 1
            dst->numData[i] = startVal + i * stepVal
        Next
        dst->numData[n - 1] = endVal ' Garantiza exactitud en el extremo final
    End If
    Return 1
End Function

' Extrae la diagonal principal de una matriz 2D a un vector 1D, o construye
' una matriz diagonal 2D a partir de un vector 1D.
Function mxDiag_(srcName As String, destName As String) As Double
    Dim src As ArrayItemT Ptr = arrayFind_(g_arrays, srcName)
    If Not mxValidNum_(src) Then evalError_("Type mismatch: MXDIAG requires numeric array/matrix"): Return 0
    
    Dim r As Integer, c As Integer, i As Integer
    If src->dims = 1 Then
        r = src->upperBound - src->lowerBound + 1
        Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, r, r)
        If dst = 0 Then evalError_("Type mismatch in MXDIAG destination"): Return 0
        For i = 0 To r - 1
            dst->numData[i * r + i] = src->numData[i]
        Next
    Else
        mxShape_(src, r, c)
        Dim dLen As Integer = Iif(r < c, r, c)
        Dim dst As ArrayItemT Ptr = mxEnsure1D_(destName, dLen)
        If dst = 0 Then evalError_("Type mismatch in MXDIAG destination"): Return 0
        For i = 0 To dLen - 1
            dst->numData[i] = src->numData[i * c + i]
        Next
    End If
    Return 1
End Function

' 2. PROPIEDADES Y ESTADÍSTICAS MATRICIALES (ROWS, COLS, TRACE, NORM, MIN, MAX)
Function mxRows_(arrName As String) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If arr = 0 Then evalError_("Invalid numeric vector/matrix"): Return 0
    Return arr->upperBound - arr->lowerBound + 1
End Function

Function mxCols_(arrName As String) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If arr = 0 Then evalError_("Invalid numeric vector/matrix"): Return 0
    If arr->dims = 1 Then Return 1
    Return arr->upperBound2 - arr->lowerBound2 + 1
End Function

' Traza de una matriz (suma de su diagonal principal)
Function mxTrace_(arrName As String) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If Not mxValidNum_(arr, 2) Then evalError_("Invalid numeric matrix"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(arr, r, c)
    Dim lim As Integer = Iif(r < c, r, c)
    Dim acc As Double = 0
    For i As Integer = 0 To lim - 1
        acc += arr->numData[i * c + i]
    Next
    Return acc
End Function

' Norma de Frobenius (para matrices 2D) o norma Euclídea L2 (para vectores 1D)
Function mxNorm_(arrName As String) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If Not mxValidNum_(arr) Then evalError_("Invalid numeric vector/matrix"): Return 0
    
    Dim r As Integer, c As Integer, v As Double
    mxShape_(arr, r, c)
    Dim sumSq As Double = 0
    For i As Integer = 0 To r * c - 1
        v = arr->numData[i]
        sumSq += v * v
    Next
    Return Sqr(sumSq)
End Function

Function mxSum_(arrName As String) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If Not mxValidNum_(arr) Then evalError_("Invalid numeric vector/matrix"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(arr, r, c)
    Dim acc As Double = 0
    For i As Integer = 0 To r * c - 1: acc += arr->numData[i]: Next
    Return acc
End Function

Function mxMean_(arrName As String) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If Not mxValidNum_(arr) Then evalError_("Invalid numeric vector/matrix"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(arr, r, c)
    Dim total As Integer = r * c
    If total = 0 Then Return 0
    Return mxSum_(arrName) / total
End Function

Function mxMin_(arrName As String) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If Not mxValidNum_(arr) Then evalError_("Invalid numeric vector/matrix"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(arr, r, c)
    Dim best As Double = arr->numData[0]
    For i As Integer = 1 To r * c - 1
        If arr->numData[i] < best Then best = arr->numData[i]
    Next
    Return best
End Function

Function mxMax_(arrName As String) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If Not mxValidNum_(arr) Then evalError_("Invalid numeric vector/matrix"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(arr, r, c)
    Dim best As Double = arr->numData[0]
    For i As Integer = 1 To r * c - 1
        If arr->numData[i] > best Then best = arr->numData[i]
    Next
    Return best
End Function

' Compara si dos matrices/vectores tienen idéntica forma y valores dentro de tolerancia
Function mxEqual_(aName As String, bName As String, tol As Double = 1e-9) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a) Or Not mxValidNum_(b) Then Return 0
    
    If a->dims <> b->dims Then Return 0
    Dim r1 As Integer, c1 As Integer, r2 As Integer, c2 As Integer
    mxShape_(a, r1, c1)
    mxShape_(b, r2, c2)
    If r1 <> r2 Or c1 <> c2 Then Return 0
    For i As Integer = 0 To r1 * c1 - 1
        If Abs(a->numData[i] - b->numData[i]) > tol Then Return 0
    Next
    Return 1
End Function

' 3. EXTRACCIÓN DE FILAS Y COLUMNAS (MXROW, MXCOL)
Function mxRow_(srcName As String, rowIdx As Integer, destName As String) As Double
    Dim src As ArrayItemT Ptr = arrayFind_(g_arrays, srcName)
    If Not mxValidNum_(src, 2) Then evalError_("Invalid numeric matrix"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(src, r, c)
    Dim relRow As Integer = rowIdx - src->lowerBound
    If relRow < 0 Or relRow >= r Then evalError_("Row index out of range in MXROW)"): Return 0
    Dim dst As ArrayItemT Ptr = mxEnsure1D_(destName, c)
    If dst = 0 Then Return 0
    For j As Integer = 0 To c - 1
        dst->numData[j] = src->numData[relRow * c + j]
    Next
    Return 1
End Function

Function mxCol_(srcName As String, colIdx As Integer, destName As String) As Double
    Dim src As ArrayItemT Ptr = arrayFind_(g_arrays, srcName)
    If Not mxValidNum_(src, 2) Then evalError_("Invalid numeric matrix"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(src, r, c)
    Dim relCol As Integer = colIdx - src->lowerBound2
    If relCol < 0 Or relCol >= c Then evalError_("Column index out of range in MXCOL"): Return 0
    Dim dst As ArrayItemT Ptr = mxEnsure1D_(destName, r)
    If dst = 0 Then Return 0
    For i As Integer = 0 To r - 1
        dst->numData[i] = src->numData[i * c + relCol]
    Next
    Return 1
End Function

' 4. OPERACIONES ARITMÉTICAS Y PRODUCTOS (ADD, SUB, SCALE, PROD, HADAMARD, DOT, CROSS)
' Suma o resta elemento a elemento (opMode = 1 suma, -1 resta)
Function mxAddSub_(aName As String, bName As String, destName As String, opMode As Integer) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a, 2) Or Not mxValidNum_(b, 2) Then
        evalError_("Invalid 2D numeric matrix in MXADD/MXSUB"): Return 0
    End If
    
    Dim r1 As Integer, c1 As Integer, r2 As Integer, c2 As Integer
    mxShape_(a, r1, c1)
    mxShape_(b, r2, c2)
    If r1 <> r2 Or c1 <> c2 Then
        evalError_("Dimension mismatch in MXADD/MXSUB"): Return 0
    End If
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, r1, c1)
    If dst = 0 Then Return 0
    a = arrayFind_(g_arrays, aName)
    b = arrayFind_(g_arrays, bName)
    For i As Integer = 0 To r1 * c1 - 1
        dst->numData[i] = a->numData[i] + opMode * b->numData[i]
    Next
    Return 1
End Function

' Multiplicación por escalar: C = k * A
Function mxScale_(aName As String, k As Double, destName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a) Then evalError_("Invalid numeric vector/matrix"): Return 0
    
    Dim r As Integer, c As Integer, i As Integer
    mxShape_(a, r, c)
    If a->dims = 1 Then
        Dim dst As ArrayItemT Ptr = mxEnsure1D_(destName, r)
        If dst = 0 Then Return 0
        For i = 0 To r - 1: dst->numData[i] = a->numData[i] * k: Next
    Else
        Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, r, c)
        If dst = 0 Then Return 0
        For i = 0 To r * c - 1: dst->numData[i] = a->numData[i] * k: Next
    End If
    Return 1
End Function

' Transposición matricial: B = A^T
Function mxTrans_(aName As String, destName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then 
        evalError_("Invalid 2D numeric matrix in MXTRANS"): Return 0
    End If
    
    Dim r As Integer, c As Integer, i As Integer, j As Integer
    mxShape_(a, r, c)
    ' Copia temporal en caso de transposición in-place (aName = destName)
    Dim tmp(0 To r * c - 1) As Double
    For i = 0 To r * c - 1: tmp(i) = a->numData[i]: Next
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, c, r)
    If dst = 0 Then Return 0
    For i = 0 To r - 1
        For j = 0 To c - 1
            dst->numData[j * r + i] = tmp(i * c + j)
        Next
    Next
    Return 1
End Function

' Producto matricial estándar: C(m x p) = A(m x n) * B(n x p)
Function mxProd_(aName As String, bName As String, destName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a, 2) Or Not mxValidNum_(b, 2) Then
        evalError_("Invalid 2D numeric matrix in MXPROD"): Return 0
    End If
    
    Dim r1 As Integer, c1 As Integer, r2 As Integer, c2 As Integer
    mxShape_(a, r1, c1)
    mxShape_(b, r2, c2)
    If c1 <> r2 Then
        evalError_("Dimension mismatch in MXPROD (cols of A must equal rows of B)"): Return 0
    End If
    Dim res(0 To r1 * c2 - 1) As Double
    For i As Integer = 0 To r1 - 1
        For k As Integer = 0 To c1 - 1
            Dim aik As Double = a->numData[i * c1 + k]
            If aik <> 0 Then
                For j As Integer = 0 To c2 - 1
                    res(i * c2 + j) += aik * b->numData[k * c2 + j]
                Next
            End If
        Next
    Next
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, r1, c2)
    If dst = 0 Then Return 0
    For idx As Integer = 0 To r1 * c2 - 1: dst->numData[idx] = res(idx): Next
    Return 1
End Function

' Producto de Hadamard (elemento a elemento) y división elemento a elemento
Private Function mxElemOp_(aName As String, bName As String, destName As String, isDiv As Boolean) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a, 2) Or Not mxValidNum_(b, 2) Then
        Print Iif(isDiv, "Invalid 2D numeric matrix in MXDIVEL", "Invalid 2D numeric matrix in MXHADAMARD"): Return 0
    End If
    
    Dim r1 As Integer, c1 As Integer, r2 As Integer, c2 As Integer
    mxShape_(a, r1, c1)
    mxShape_(b, r2, c2)
    If r1 <> r2 Or c1 <> c2 Then
        Print Iif(isDiv, "Dimension mismatch in MXDIVEL", "Dimension mismatch in MXHADAMARD"): Return 0
    End If
    
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, r1, c1)
    If dst = 0 Then Return 0
    For i As Integer = 0 To r1 * c1 - 1
        If isDiv Then
            If b->numData[i] = 0 Then evalError_("Division by zero in MXDIVEL"): Return 0
            dst->numData[i] = a->numData[i] / b->numData[i]
        Else
            dst->numData[i] = a->numData[i] * b->numData[i]
        End If
    Next
    Return 1
End Function

Function mxHadamard_(aName As String, bName As String, destName As String) As Double
    REM En la versión optimizada de e_matrix.bi, unificamos mxHadamard_ y mxDivEl_ dentro de mxElemOp_(a, b, dest, isDiv)
    Return mxElemOp_(aName, bName, destName, False)
End Function

Function mxDivEl_(aName As String, bName As String, destName As String) As Double
    Return mxElemOp_(aName, bName, destName, True)
End Function

Function mxInnerOp_(arrName As String, isProd As Boolean) As Double
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If Not mxValidNum_(arr) Then evalError_("Invalid numeric vector/matrix"): Return 0
    Dim r As Integer, c As Integer
    mxShape_(arr, r, c)
    Dim acc As Double = Iif(isProd, 1.0, 0.0)
    For i As Integer = 0 To r * c - 1
        If isProd Then acc *= arr->numData[i] Else acc += arr->numData[i]
    Next
    Return acc
End Function

Function mxDim_(destName As String, rows As Integer, cols As Integer) As Double
    If mxEnsure2D_(destName, rows, cols) = 0 Then Return 0
    Return 1
End Function

Function mxRowsCount_(arr As ArrayItemT Ptr) As Integer
    If arr = 0 Then Return 0
    Return arr->upperBound - arr->lowerBound + 1
End Function

Function mxColsCount_(arr As ArrayItemT Ptr) As Integer
    If arr = 0 Then Return 0
    If arr->dims = 1 Then Return 1
    Return arr->upperBound2 - arr->lowerBound2 + 1
End Function

Function mxPowEl_(aName As String, pExp As Double, destName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix in MXPOWEL"): Return 0
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, r, c)
    If dst = 0 Then Return 0
    For i As Integer = 0 To r * c - 1
        dst->numData[i] = a->numData[i] ^ pExp
    Next
    Return 1
End Function

' Producto escalar (punto) de dos vectores 1D
Function mxDot_(aName As String, bName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a, 1) Or Not mxValidNum_(b, 1) Then
        evalError_("Invalid numeric vectors in MXDOT"): Return 0
    End If
    Dim n1 As Integer = a->upperBound - a->lowerBound + 1
    Dim n2 As Integer = b->upperBound - b->lowerBound + 1
    If n1 <> n2 Then evalError_("Dimension mismatch in MXDOT"): Return 0
    Dim acc As Double = 0
    For i As Integer = 0 To n1 - 1: acc += a->numData[i] * b->numData[i]: Next
    Return acc
End Function

' Producto vectorial 3D: cross(u(), v(), res())
Function mxCross_(aName As String, bName As String, destName As String) As Boolean
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a, 1) Or Not mxValidNum_(b, 1) Then
        evalError_("Invalid numeric vectors in MXCROSS"): Return False
    End If
    
    Dim n1 As Integer = a->upperBound - a->lowerBound + 1
    Dim n2 As Integer = b->upperBound - b->lowerBound + 1
    If n1 <> 3 Or n2 <> 3 Then evalError_("MXCROSS requires 3D vectors"): Return False
    
    Dim x As Double = a->numData[1] * b->numData[2] - a->numData[2] * b->numData[1]
    Dim y As Double = a->numData[2] * b->numData[0] - a->numData[0] * b->numData[2]
    Dim z As Double = a->numData[0] * b->numData[1] - a->numData[1] * b->numData[0]
    
    Dim dst As ArrayItemT Ptr = mxEnsure1D_(destName, 3)
    If dst = 0 Then Return False
    
    dst->numData[0] = x
    dst->numData[1] = y
    dst->numData[2] = z
    Return True
End Function

' 5. ÁLGEBRA LINEAL AVANZADA (DET, INV, SOLVE, LU, QR, RANK, POW)
' Determinante mediante eliminación gaussiana con pivoteo parcial
Function mxDet_(aName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix in MXDET"): Return 0
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    If r <> c Then evalError_("Matrix must be square for MXDET"): Return 0
    Dim m(0 To r * r - 1) As Double
    
    Dim i As Integer, j As Integer
    For i = 0 To r * r - 1: m(i) = a->numData[i]: Next
    Dim det As Double = 1.0
    For k As Integer = 0 To r - 1
        Dim pivRow As Integer = k
        Dim maxVal As Double = Abs(m(k * r + k))
        For i = k + 1 To r - 1
            If Abs(m(i * r + k)) > maxVal Then maxVal = Abs(m(i * r + k)): pivRow = i
        Next
        If maxVal < MX_EPS Then Return 0
        If pivRow <> k Then
            For j = k To r - 1: Swap m(k * r + j), m(pivRow * r + j): Next
            det = -det
        End If
        Dim piv As Double = m(k * r + k)
        det *= piv
        For i = k + 1 To r - 1
            Dim factor As Double = m(i * r + k) / piv
            For j = k + 1 To r - 1
                m(i * r + j) -= factor * m(k * r + j)
            Next
        Next
    Next
    Return det
End Function

' Inversa matricial mediante Gauss-Jordan con pivoteo parcial
Function mxInv_(aName As String, destName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix in MXINV"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    If r <> c Then evalError_("Matrix must be square for MXINV"): Return 0
    
    Dim i As Integer, j As Integer
    Dim aug(0 To r * 2 * r - 1) As Double
    Dim w As Integer = 2 * r
    For i = 0 To r - 1
        For j = 0 To r - 1: aug(i * w + j) = a->numData[i * r + j]: Next
        aug(i * w + r + i) = 1.0
    Next
    For k As Integer = 0 To r - 1
        Dim pivRow As Integer = k
        Dim maxVal As Double = Abs(aug(k * w + k))
        For i = k + 1 To r - 1
            If Abs(aug(i * w + k)) > maxVal Then maxVal = Abs(aug(i * w + k)): pivRow = i
        Next
        ' Matriz singular: no invertible. Devolvemos 0 sin abortar.
        If maxVal < MX_EPS Then Return 0
        
        If pivRow <> k Then
            For j = 0 To w - 1: Swap aug(k * w + j), aug(pivRow * w + j): Next
        End If
        Dim piv As Double = aug(k * w + k)
        For j = 0 To w - 1: aug(k * w + j) /= piv: Next
        For i = 0 To r - 1
            If i <> k Then
                Dim factor As Double = aug(i * w + k)
                For j = 0 To w - 1: aug(i * w + j) -= factor * aug(k * w + j): Next
            End If
        Next
    Next
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, r, r)
    If dst = 0 Then Return 0
    For i = 0 To r - 1
        For j = 0 To r - 1
            dst->numData[i * r + j] = aug(i * w + r + j)
        Next
    Next
    Return 1
End Function

' Resolución de sistemas lineales A * x = b con pivoteo parcial
Function mxSolve_(aName As String, bName As String, xName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a, 2) Or Not mxValidNum_(b) Then
        evalError_("Invalid vector/matrix in MXSOLVE"): Return 0
    End If
    
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    If r <> c Then evalError_("MXSOLVE requires a square coefficient matrix A"): Return 0
    
    Dim bLen As Integer = b->upperBound - b->lowerBound + 1
    If b->dims <> 1 Or bLen <> r Then
        evalError_("Dimension mismatch in MXSOLVE (size of b must match rows of A)"): Return 0
    End If
    
    Dim i As Integer, j As Integer
    Dim m(0 To r * (r + 1) - 1) As Double
    Dim w As Integer = r + 1
    For i = 0 To r - 1
        For j = 0 To r - 1: m(i * w + j) = a->numData[i * r + j]: Next
        m(i * w + r) = b->numData[i - b->lowerBound]
    Next
    For k As Integer = 0 To r - 1
        Dim pivRow As Integer = k
        Dim maxVal As Double = Abs(m(k * w + k))
        For i = k + 1 To r - 1
            If Abs(m(i * w + k)) > maxVal Then maxVal = Abs(m(i * w + k)): pivRow = i
        Next
        If maxVal < MX_EPS Then Return 0
        If pivRow <> k Then
            For j = k To w - 1: Swap m(k * w + j), m(pivRow * w + j): Next
        End If
        For i = k + 1 To r - 1
            Dim factor As Double = m(i * w + k) / m(k * w + k)
            For j = k + 1 To w - 1
                m(i * w + j) -= factor * m(k * w + j)
            Next
        Next
    Next
    Dim dst As ArrayItemT Ptr = mxEnsure1D_(xName, r)
    If dst = 0 Then evalError_("Type mismatch in MXSOLVE destination"): Return 0
    For i = r - 1 To 0 Step -1
        Dim acc As Double = m(i * w + r)
        For j = i + 1 To r - 1
            acc -= m(i * w + j) * dst->numData[j]
        Next
        dst->numData[i] = acc / m(i * w + i)
    Next
    Return 1
End Function

' Factorización LU de Doolittle (A = L * U con diagonal unitaria en L)
Function mxLU_(aName As String, lName As String, uName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix in MXLU"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    If r <> c Then evalError_("Matrix must be square for MXLU"): Return 0
    
    Dim i As Integer, j As Integer, k As Integer
    Dim L(0 To r * r - 1) As Double
    Dim U(0 To r * r - 1) As Double
    For i = 0 To r - 1
        For k = i To r - 1
            Dim sumU As Double = 0
            For j = 0 To i - 1: sumU += L(i * r + j) * U(j * r + k): Next
            U(i * r + k) = a->numData[i * r + k] - sumU
        Next
        If Abs(U(i * r + i)) < MX_EPS Then evalError_("Zero pivot encountered in MXLU"): Return 0
        L(i * r + i) = 1.0
        For k = i + 1 To r - 1
            Dim sumL As Double = 0
            For j = 0 To i - 1: sumL += L(k * r + j) * U(j * r + i): Next
            L(k * r + i) = (a->numData[k * r + i] - sumL) / U(i * r + i)
        Next
    Next
    Dim dstL As ArrayItemT Ptr = mxEnsure2D_(lName, r, r)
    Dim dstU As ArrayItemT Ptr = mxEnsure2D_(uName, r, r)
    If dstL = 0 Or dstU = 0 Then Return 0
    For idx As Integer = 0 To r * r - 1
        dstL->numData[idx] = L(idx)
        dstU->numData[idx] = U(idx)
    Next
    Return 1
End Function

' Factorización QR mediante Gram-Schmidt modificado (A = Q * R)
Function mxQR_(aName As String, qName As String, rName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix in MXQR"): Return 0
    
    Dim m As Integer, n As Integer
    mxShape_(a, m, n)
    If m < n Then evalError_("MXQR requires rows >= columns"): Return 0
    
    Dim i As Integer, j As Integer
    Dim Q(0 To m * n - 1) As Double
    Dim R(0 To n * n - 1) As Double
    For i = 0 To m * n - 1: Q(i) = a->numData[i]: Next
    For k As Integer = 0 To n - 1
        Dim normSq As Double = 0
        For i = 0 To m - 1: normSq += Q(i * n + k) * Q(i * n + k): Next
        Dim rkk As Double = Sqr(normSq)
        If rkk < MX_EPS Then evalError_("Linearly dependent columns in MXQR"): Return 0
        R(k * n + k) = rkk
        For i = 0 To m - 1: Q(i * n + k) /= rkk: Next
        For j = k + 1 To n - 1
            Dim dotVal As Double = 0
            For i = 0 To m - 1
                dotVal += Q(i * n + k) * Q(i * n + j)
            Next
            R(k * n + j) = dotVal
            For i = 0 To m - 1
                Q(i * n + j) -= dotVal * Q(i * n + k)
            Next
        Next
    Next
    Dim dstQ As ArrayItemT Ptr = mxEnsure2D_(qName, m, n)
    Dim dstR As ArrayItemT Ptr = mxEnsure2D_(rName, n, n)
    If dstQ = 0 Or dstR = 0 Then Return 0
    
    For idx As Integer = 0 To m * n - 1: dstQ->numData[idx] = Q(idx): Next
    For idx As Integer = 0 To n * n - 1: dstR->numData[idx] = R(idx): Next
    Return 1
End Function

' Rango matricial mediante reducción escalonada por filas con pivoteo parcial
Function mxRank_(aName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix"): Return 0
    
    Dim i As Integer, j As Integer
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    Dim m(0 To r * c - 1) As Double
    For i = 0 To r * c - 1: m(i) = a->numData[i]: Next
    Dim rank As Integer = 0
    Dim row As Integer = 0
    For col As Integer = 0 To c - 1
        If row >= r Then Exit For
        Dim pivRow As Integer = row
        Dim maxVal As Double = Abs(m(row * c + col))
        For i = row + 1 To r - 1
            If Abs(m(i * c + col)) > maxVal Then maxVal = Abs(m(i * c + col)): pivRow = i
        Next
        If maxVal < MX_EPS Then Continue For
        If pivRow <> row Then
            For j = col To c - 1
                Swap m(row * c + j), m(pivRow * c + j)
            Next
        End If
        For i = row + 1 To r - 1
            Dim factor As Double = m(i * c + col) / m(row * c + col)
            For j = col To c - 1
                m(i * c + j) -= factor * m(row * c + j)
            Next
        Next
        rank += 1
        row += 1
    Next
    Return rank
End Function

' Potencia matricial entera A^p (p >= 0 mediante exponenciación binaria)
Function mxPow_(aName As String, pExp As Integer, destName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    If r <> c Or pExp < 0 Then evalError_("MXPOW requires square matrix and exponent >= 0"): Return 0
    If pExp = 0 Then Return mxId_(destName, r)
    If mxCopy_(aName, destName) = 0 Then Return 0
    
    For k As Integer = 2 To pExp
        If mxProd_(destName, aName, destName) = 0 Then Return 0
    Next
    Return 1
End Function

' Comprueba si una matriz 2D es cuadrada y simétrica (A = A^T) dentro de tolerancia
Function mxSym_(aName As String, tol As Double = 1e-9) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix in MXSYM"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    If r <> c Then Return 0
    
    For i As Integer = 0 To r - 1
        For j As Integer = i + 1 To r - 1
            If Abs(a->numData[i * r + j] - a->numData[j * r + i]) > tol Then Return 0
        Next
    Next
    Return 1
End Function

' Autovalores y autovectores de una matriz simétrica real mediante rotaciones de Jacobi
' Devuelve: vals (vector 1D con los autovalores ordenados de mayor a menor)
'           vecs (matriz 2D cuyas columnas son los autovectores ortonormales asociados)
Function mxJacobi_(aName As String, valsName As String, vecsName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix in MXJACOBI"): Return 0
    
    Dim n As Integer, c As Integer, i As Integer, j As Integer
    mxShape_(a, n, c)
    If n <> c Then evalError_("Matrix must be square for MXJACOBI"): Return 0
    If mxSym_(aName) = 0 Then evalError_("Matrix must be symmetric for MXJACOBI"): Return 0
    
    Dim D(0 To n * n - 1) As Double
    Dim V(0 To n * n - 1) As Double
    For i = 0 To n - 1
        For j = 0 To n - 1
            D(i * n + j) = a->numData[i * n + j]
            V(i * n + j) = Iif(i = j, 1.0, 0.0)
        Next
    Next
    
    Dim maxIter As Integer = 50 * n * n
    Dim iter As Integer = 0
    While iter < maxIter
        ' Buscar el elemento fuera de la diagonal con mayor valor absoluto
        Dim p As Integer = 0, q As Integer = 1
        Dim maxOff As Double = 0.0
        For i = 0 To n - 1
            For j = i + 1 To n - 1
                Dim vAbs As Double = Abs(D(i * n + j))
                If vAbs > maxOff Then
                    maxOff = vAbs
                    p = i : q = j
                End If
            Next
        Next
        
        If maxOff < 1e-13 Then Exit While
        
        Dim app As Double = D(p * n + p)
        Dim aqq As Double = D(q * n + q)
        Dim apq As Double = D(p * n + q)
        
        ' Ángulo de rotación de Jacobi (fórmula de Rutishauser numéricamente estable)
        Dim tau As Double = (aqq - app) / (2.0 * apq)
        Dim t As Double = Iif(tau >= 0, 1.0 / (tau + Sqr(1.0 + tau * tau)), -1.0 / (-tau + Sqr(1.0 + tau * tau)))
        Dim cosT As Double = 1.0 / Sqr(1.0 + t * t)
        Dim sinT As Double = t * cosT
        
        ' Actualizar D = J^T * D * J
        D(p * n + p) = app - t * apq
        D(q * n + q) = aqq + t * apq
        D(p * n + q) = 0.0
        D(q * n + p) = 0.0
        
        For k As Integer = 0 To n - 1
            If k <> p And k <> q Then
                Dim dkp As Double = D(k * n + p)
                Dim dkq As Double = D(k * n + q)
                D(k * n + p) = cosT * dkp - sinT * dkq
                D(p * n + k) = D(k * n + p)
                D(k * n + q) = sinT * dkp + cosT * dkq
                D(q * n + k) = D(k * n + q)
            End If
            ' Acumular autovectores V = V * J
            Dim vkp As Double = V(k * n + p)
            Dim vkq As Double = V(k * n + q)
            V(k * n + p) = cosT * vkp - sinT * vkq
            V(k * n + q) = sinT * vkp + cosT * vkq
        Next
        iter += 1
    Wend
    
    Dim eigVals(0 To n - 1) As Double
    For i = 0 To n - 1: eigVals(i) = D(i * n + i): Next
    
    ' Ordenar autovalores de mayor a menor e intercambiar columnas de autovectores
    For i = 0 To n - 2
        Dim maxIdx As Integer = i
        For j = i + 1 To n - 1
            If eigVals(j) > eigVals(maxIdx) Then maxIdx = j
        Next
        If maxIdx <> i Then
            Swap eigVals(i), eigVals(maxIdx)
            For r As Integer = 0 To n - 1
                Swap V(r * n + i), V(r * n + maxIdx)
            Next
        End If
    Next
    
    Dim dstVals As ArrayItemT Ptr = mxEnsure1D_(valsName, n)
    Dim dstVecs As ArrayItemT Ptr = mxEnsure2D_(vecsName, n, n)
    If dstVals = 0 Or dstVecs = 0 Then Return 0
    
    For i = 0 To n - 1: dstVals->numData[i] = eigVals(i): Next
    For idx As Integer = 0 To n * n - 1: dstVecs->numData[idx] = V(idx): Next
    Return 1
End Function

' 6. IMPRESIÓN TABULAR FORMATEADA (MAT PRINT)
Sub mxPrint_(arrName As String, fmtStr As String)
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, arrName)
    If arr = 0 Then evalError_("Array not dimensioned: " & arrName): Exit Sub
    
    Dim n As Integer, i As Integer
    If arr->dims = 1 Then
        n = arr->upperBound - arr->lowerBound + 1
        For i = 0 To n - 1
            If arr->isStr Then
                Print arr->strData[i]; " ";
            Elseif Len(fmtStr) > 0 Then
                Print strFormat_(arr->numData[i], fmtStr); " ";
            Else
                Print Trim(Str(arr->numData[i])); " ";
            End If
        Next
        Print
    Else
        Dim r As Integer, c As Integer, j As Integer, idx As Integer
        mxShape_(arr, r, c)
        For i = 0 To r - 1
            For j = 0 To c - 1
                idx = i * c + j
                If arr->isStr Then
                    Print arr->strData[idx]; Chr(9);
                Elseif Len(fmtStr) > 0 Then
                    Print strFormat_(arr->numData[idx], fmtStr); Chr(9);
                Else
                    Print Trim(Str(arr->numData[idx])); Chr(9);
                End If
            Next
            Print
        Next
    End If
End Sub

'
' Matriz de Vandermonde: V(i, j) = x(i)^j para j = 0..grado
Function mxVander_(xName As String, degree As Integer, destName As String) As Double
    Dim x As ArrayItemT Ptr = arrayFind_(g_arrays, xName)
    If Not mxValidNum_(x, 1) Then evalError_("Invalid 1D numeric vector in MXVANDER"): Return 0
    If degree < 0 Then evalError_("Invalid polynomial degree in MXVANDER"): Return 0
    
    Dim m As Integer = x->upperBound - x->lowerBound + 1
    Dim cols As Integer = degree + 1
    Dim tmpX(0 To m - 1) As Double
    For i As Integer = 0 To m - 1: tmpX(i) = x->numData[i]: Next
    
    Dim dst As ArrayItemT Ptr = mxEnsure2D_(destName, m, cols)
    If dst = 0 Then Return 0
    For i As Integer = 0 To m - 1
        Dim pVal As Double = 1.0
        For j As Integer = 0 To degree
            dst->numData[i * cols + j] = pVal
            pVal *= tmpX(i)
        Next
    Next
    Return 1
End Function

' Factorización de Cholesky: A = L * L^T (requiere matriz simétrica definida positiva)
Function mxCholesky_(aName As String, lName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 2) Then evalError_("Invalid 2D numeric matrix in MXCHOLESKY"): Return 0
    
    Dim r As Integer, c As Integer
    mxShape_(a, r, c)
    If r <> c Then evalError_("Matrix must be square for MXCHOLESKY"): Return 0
    If mxSym_(aName) = 0 Then evalError_("Matrix must be symmetric for MXCHOLESKY"): Return 0
    
    Dim L(0 To r * r - 1) As Double
    For i As Integer = 0 To r - 1
        For j As Integer = 0 To i
            Dim sumVal As Double = 0
            For k As Integer = 0 To j - 1
                sumVal += L(i * r + k) * L(j * r + k)
            Next
            If i = j Then
                Dim diagVal As Double = a->numData[i * r + i] - sumVal
                If diagVal <= MX_EPS Then evalError_("Matrix is not positive definite in MXCHOLESKY"): Return 0
                L(i * r + j) = Sqr(diagVal)
            Else
                L(i * r + j) = (a->numData[i * r + j] - sumVal) / L(j * r + j)
            End If
        Next
    Next
    
    Dim dstL As ArrayItemT Ptr = mxEnsure2D_(lName, r, r)
    If dstL = 0 Then Return 0
    For idx As Integer = 0 To r * r - 1: dstL->numData[idx] = L(idx): Next
    Return 1
End Function

' ============================================================================
' ÁLGEBRA VECTORIAL (DOT, NORM, DIST, ANGLE, CROSS, NORMALIZE)
' ============================================================================

' Distancia euclídea entre dos vectores 1D
Function mxDist_(aName As String, bName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a, 1) Or Not mxValidNum_(b, 1) Then Return mathNan_()
    Dim n1 As Integer = a->upperBound - a->lowerBound + 1
    Dim n2 As Integer = b->upperBound - b->lowerBound + 1
    If n1 <> n2 Then Return mathNan_()
    
    Dim sumSq As Double = 0.0
    Dim d As Double
    For i As Integer = 0 To n1 - 1
        d = a->numData[i] - b->numData[i]
        sumSq += d * d
    Next
    Return Sqr(sumSq)
End Function

' Ángulo en radianes entre dos vectores 1D
Function mxAngle_(aName As String, bName As String) As Double
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    Dim b As ArrayItemT Ptr = arrayFind_(g_arrays, bName)
    If Not mxValidNum_(a, 1) Or Not mxValidNum_(b, 1) Then Return mathNan_()
    Dim n1 As Integer = a->upperBound - a->lowerBound + 1
    Dim n2 As Integer = b->upperBound - b->lowerBound + 1
    If n1 <> n2 Then Return mathNan_()
    
    Dim nu As Double = mxNorm_(aName)
    Dim nv As Double = mxNorm_(bName)
    If nu <= 1e-15 Or nv <= 1e-15 Then Return mathNan_()
    
    Dim dp As Double = mxDot_(aName, bName)
    Dim cosTheta As Double = dp / (nu * nv)
    If cosTheta > 1.0 Then cosTheta = 1.0
    If cosTheta < -1.0 Then cosTheta = -1.0
    Return mathAcos_(cosTheta)
End Function

' Normalización vectorial: normalize(u(), res())
Function mxNormalize_(aName As String, destName As String) As Boolean
    Dim a As ArrayItemT Ptr = arrayFind_(g_arrays, aName)
    If Not mxValidNum_(a, 1) Then Return False
    Dim n As Integer = a->upperBound - a->lowerBound + 1
    If n <= 0 Then Return False
    
    Dim nrm As Double = mxNorm_(aName)
    If nrm <= 1e-15 Then Return False
    
    Dim resArr As ArrayItemT Ptr = mxEnsure1D_(destName, n)
    If resArr = 0 Then Return False
    
    For i As Integer = 0 To n - 1
        resArr->numData[i] = a->numData[i] / nrm
    Next
    Return True
End Function

Function mxPrimeFactors_(nDbl As Double, Byref destName As String) As Double
    Dim fArr() As Double
    Dim fCnt As Integer = mathPrimeFactorsRaw_(nDbl, fArr())
    If fCnt <= 0 Then Return mathNan_()
    
    Dim resArr As ArrayItemT Ptr = mxEnsure1D_(destName, fCnt)
    If resArr = 0 Then Return mathNan_()
    
    For i As Integer = 0 To fCnt - 1
        resArr->numData[i] = fArr(i)
    Next
    Return Cdbl(fCnt)
End Function

' --- Derivada analítica de polinomio (orden descendente como polyval): polyder(c(), res()) ---
Function mxPolyDer_(cName As String, destName As String) As Boolean
    Dim cArr As ArrayItemT Ptr = arrayFind_(g_arrays, cName)
    If Not mxValidNum_(cArr, 1) Then Return False
    Dim n As Integer = cArr->upperBound - cArr->lowerBound + 1
    If n <= 0 Then Return False
    
    ' Si es polinomio constante (grado 0), su derivada es [0]
    If n = 1 Then
        Dim resArr As ArrayItemT Ptr = mxEnsure1D_(destName, 1)
        If resArr = 0 Then Return False
        resArr->numData[0] = 0.0
        Return True
    End If
    
    ' P(x) = c[0]*x^(n-1) + c[1]*x^(n-2) + ... + c[n-1]
    Dim deg As Integer = n - 1
    ' Copiar a buffer temporal para soportar aliasing: polyder(c(), c())
    Dim tmp(0 To n - 2) As Double
    For i As Integer = 0 To n - 2
        tmp(i) = cArr->numData[i] * Cdbl(deg - i)
    Next
    
    Dim resArr As ArrayItemT Ptr = mxEnsure1D_(destName, n - 1)
    If resArr = 0 Then Return False
    For i As Integer = 0 To n - 2
        resArr->numData[i] = tmp(i)
    Next
    Return True
End Function

' --- Integral analítica de polinomio con constante k (orden descendente): polyint(c(), k, res()) ---
Function mxPolyInt_(cName As String, kConst As Double, destName As String) As Boolean
    'If mathIsNan_(kConst) Then Return False
    If mathIsInf_(kConst) Then Return False
    Dim cArr As ArrayItemT Ptr = arrayFind_(g_arrays, cName)
    If Not mxValidNum_(cArr, 1) Then Return False
    Dim n As Integer = cArr->upperBound - cArr->lowerBound + 1
    If n <= 0 Then Return False
    
    ' P(x) = c[0]*x^(n-1) + ... + c[n-1] -> Int = c[0]/n * x^n + ... + c[n-1]*x + k
    ' Copiar a buffer temporal para soportar aliasing: polyint(c(), k, c())
    Dim tmp(0 To n) As Double
    For i As Integer = 0 To n - 1
        tmp(i) = cArr->numData[i] / Cdbl(n - i)
    Next
    tmp(n) = kConst
    
    Dim resArr As ArrayItemT Ptr = mxEnsure1D_(destName, n + 1)
    If resArr = 0 Then Return False
    For i As Integer = 0 To n
        resArr->numData[i] = tmp(i)
    Next
    Return True
End Function
