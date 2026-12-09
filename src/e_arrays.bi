' e_arrays.bi - Gestión Dinámica de Arrays y Listas 1D/2D 

/'
Módulo responsable de la creación, indexación y manipulación de arrays y listas
en tiempo de ejecución:
- Soporte para arrays 1D y 2D con límites inferiores y superiores arbitrarios
(ej. Dim A(-5 To 5) o matrices Dim M(1 To 3, 1 To 4)).
- Redimensionamiento dinámico con preservación de datos (Redim Preserve) y
liberación segura de cadenas y estructuras anidadas (arrayFreeData_).
- Primitivas de lista sobre arrays 1D: push/Append, pop, unshift, shift,
insert, Delete, sort, reverse y unique.
- Puente de memoria directa para álgebra lineal, vectores y polinomios (e_matrix.bi).
'/

#include once "e_types.bi"

' --- DECLARACIONES ANTICIPADAS OBLIGATORIAS ---
'DEclare Sub arrayFreeData_(item As ArrayItemT Ptr)
Declare Function arrayListNew_() As ArrayListT Ptr
Declare Sub arrayListDelete_(al As ArrayListT Ptr)
'Declare Function arrayResolveName_(arrName As String) As String
Declare Function arrayFind_(al As ArrayListT Ptr, nombre As String) As ArrayItemT Ptr
Declare Function arrayCreate_(al As ArrayListT Ptr, nombre As String, dims As Integer, lb1 As Integer, ub1 As Integer, lb2 As Integer = 0, ub2 As Integer = 0) As Boolean
Declare Sub arrayErase_(al As ArrayListT Ptr, nombre As String)
Declare Function arrayRedim_(al As ArrayListT Ptr, nombre As String, preserva As Boolean, dims As Integer, ub1 As Integer, ub2 As Integer = 0) As Boolean
Declare Sub arrayInsertAt_(arr As ArrayItemT Ptr, idx As Integer, numVal As Double, strVal As String, rawCode As String = "")
Declare Function arrayUnique_(al As ArrayListT Ptr, srcName As String, dstName As String) As Boolean
Declare Function arrayCount_(al As ArrayListT Ptr, arrName As String, isStrSearch As Boolean, numTarget As Double, strTarget As String) As Integer
Declare Sub arraySetNumElem_(arr As ArrayItemT Ptr, flatIdx As Integer, numVal As Double, encodedVal As String, isComplexOrRat As Boolean)
Declare Sub arrayDeleteAt_(arr As ArrayItemT Ptr, idx As Integer)


' 1. UTILIDADES INTERNAS DE LIBERACIÓN Y BÚSQUEDA
' Libera los búferes internos (numData o strData) de un ArrayItemT sin borrar su nombre
Private Sub arrayFreeData_(item As ArrayItemT Ptr)
    If item = 0 Then Exit Sub
    Dim d1 As Integer = item->upperBound - item->lowerBound + 1
    Dim d2 As Integer = Iif(item->dims = 2, item->upperBound2 - item->lowerBound2 + 1, 1)
    Dim totalElems As Integer = Iif(d1 > 0 And d2 > 0, d1 * d2, 0)
    
    If item->strData <> 0 Then
        For i As Integer = 0 To totalElems - 1
            item->strData[i] = ""
        Next
        Deallocate(item->strData)
        item->strData = 0
    End If
    If item->numData <> 0 Then
        Deallocate(item->numData)
        item->numData = 0
    End If
End Sub

' Crea e inicializa la lista maestra de arrays del intérprete
Function arrayListNew_() As ArrayListT Ptr
    Dim al As ArrayListT Ptr = Callocate(Sizeof(ArrayListT))
    
    If al = 0 Then
        evalError_("Out of memory creating array list")
        Return 0
    End If
    
    al->cnt = 0
    al->capacity = 256
    al->items = Callocate(Sizeof(ArrayItemT) * al->capacity)
    
    If al->items = 0 Then
        Deallocate(al)
        evalError_("Out of memory creating array list items")
        Return 0
    End If
    
    Return al
End Function

Function arrayResolveName_(arrName As String) As String
    Dim cur As String = Trim(arrName)
    If g_arrayAliases = 0 Then Return cur
    Dim depth As Integer = 0
    While depth < 32
        Dim mapped As String = mapGet_(g_arrayAliases, Lcase(cur))
        If Len(mapped) = 0 Or Lcase(mapped) = Lcase(cur) Then Exit While
        cur = mapped
        depth += 1
    Wend
    Return cur
End Function

' Busca un array por nombre (insensible a mayúsculas/minúsculas)
Function arrayFind_(al As ArrayListT Ptr, arrName As String) As ArrayItemT Ptr
    If al = 0 Then Return 0
    Dim resolved As String = arrayResolveName_(arrName)
    Dim lowName As String = Lcase(Trim(resolved))
    For i As Integer = 0 To al->cnt - 1
        If Lcase(Trim(al->items[i].nombre)) = lowName Then Return @al->items[i]
    Next
    Return 0
End Function


' 2. CREACIÓN Y REDIMENSIONAMIENTO DE ARRAYS (DIM / REDIM [PRESERVE])
' Crea o reinicializa un array 1D o 2D con límites [lb1..ub1] y [lb2..ub2]
Function arrayCreate_(al As ArrayListT Ptr, arrName As String, dims As Integer, _
    lb1 As Integer, ub1 As Integer, _
    lb2 As Integer = 0, ub2 As Integer = 0) As Boolean
    If al = 0 Then Return False
    Dim cleanName As String = Trim(arrName)
    Dim isStrArr As Boolean = (Right(cleanName, 1) = "$")
    
    ' Validar rango: se permite ub1 = lb1 - 1 únicamente en 1D para listas vacías DIM a()
    If dims = 1 Then
        If ub1 < lb1 - 1 Then
            evalError_("Invalid array bounds for " & cleanName): Return False
        End If
    Else
        If ub1 < lb1 Or ub2 < lb2 Then
            evalError_("Invalid 2D array bounds for " & cleanName): Return False
        End If
    End If
    
    Dim d1 As Integer = ub1 - lb1 + 1
    Dim d2 As Integer = Iif(dims = 2, ub2 - lb2 + 1, 1)
    Dim totalElems As Integer = d1 * d2
    
    ' Si el array ya existe, liberar sus datos previos y reutilizar su ranura
    Dim existing As ArrayItemT Ptr = arrayFind_(al, cleanName)
    If existing <> 0 Then
        arrayFreeData_(existing)
        existing->isStr = isStrArr
        existing->dims = dims
        existing->lowerBound = lb1
        existing->upperBound = ub1
        existing->lowerBound2 = lb2
        existing->upperBound2 = ub2
        If totalElems > 0 Then
            If isStrArr Then
                existing->strData = Callocate(Sizeof(String) * totalElems)
                If existing->strData = 0 Then
                    evalError_("Out of memory creating array " & cleanName)
                    Return False
                End If
            Else
                existing->numData = Callocate(Sizeof(Double) * totalElems)
                If existing->numData = 0 Then
                    evalError_("Out of memory creating array " & cleanName)
                    Return False
                End If
            End If
        End If
        Return True
    End If
    
    ' Expandir capacidad de la tabla maestra si está llena
    /'If al->cnt >= al->capacity Then
    Dim oldCap As Integer = al->capacity
    Dim newCap As Integer = oldCap * 2
    
    Dim newBuf As ArrayItemT Ptr = Callocate(Sizeof(ArrayItemT) * newCap)
    If newBuf = 0 Then evalError_("Out of memory expanding array list"): Return False
    
    For i As Integer = 0 To oldCap - 1
        newBuf[i] = al->items[i]
        al->items[i].nombre = ""
    Next
    
    Deallocate(al->items)
    al->items = newBuf
    al->capacity = newCap
End If
'/
If al->cnt >= al->capacity Then
    Dim oldCap As Integer = al->capacity
    Dim newCap As Integer = oldCap * 2
    
    Dim newBuf As ArrayItemT Ptr = Callocate(Sizeof(ArrayItemT) * newCap)
    
    If newBuf = 0 Then
        evalError_("Out of memory expanding array list")
        Return False
    End If
    
    For i As Integer = 0 To oldCap - 1
        newBuf[i] = al->items[i]
        al->items[i].nombre = ""
    Next
    
    Deallocate(al->items)
    al->items = newBuf
    al->capacity = newCap
End If

Dim slot As ArrayItemT Ptr = @al->items[al->cnt]
slot->nombre = cleanName
slot->isStr = isStrArr
slot->dims = dims
slot->lowerBound = lb1
slot->upperBound = ub1
slot->lowerBound2 = lb2
slot->upperBound2 = ub2
slot->numData = 0
slot->strData = 0

If totalElems > 0 Then
    If isStrArr Then
        slot->strData = Callocate(Sizeof(String) * totalElems)
        If slot->strData = 0 Then
            evalError_("Out of memory creating array " & cleanName)
            Return False
        End If
    Else
        slot->numData = Callocate(Sizeof(Double) * totalElems)
        If slot->numData = 0 Then
            evalError_("Out of memory creating array " & cleanName)
            Return False
        End If
    End If
End If

al->cnt += 1
Return True
End Function

' Redimensiona un array existente, conservando valores previos si preserve = True
Function arrayRedim_(al As ArrayListT Ptr, arrName As String, preserv As Boolean, _
    dims As Integer, ub1 As Integer, ub2 As Integer = 0) As Boolean
    If ub1 < 0 Or (dims = 2 And ub2 < 0) Then
        evalError_("Illegal function call (negative array size): " & arrName)
        Return False
    End If
    
    Dim arr As ArrayItemT Ptr = arrayFind_(al, arrName)
    ' Si no existía todavía, crearlo como un DIM normal
    If arr = 0 Then Return arrayCreate_(al, arrName, dims, 0, ub1, 0, ub2)
    
    Dim lb1 As Integer = arr->lowerBound
    Dim lb2 As Integer = Iif(dims = 2, arr->lowerBound2, 0)
    If Not preserv Then Return arrayCreate_(al, arrName, dims, lb1, ub1, lb2, ub2)
    
    If arr->dims <> dims Then
        evalError_("Cannot change dimensions with REDIM PRESERVE: " & arrName): Return False
    End If
    If (dims = 1 And ub1 < lb1 - 1) Or (dims = 2 And (ub1 < lb1 Or ub2 < lb2)) Then
        evalError_("Invalid bounds in REDIM PRESERVE: " & arrName): Return False
    End If
    
    Dim oldD1 As Integer = arr->upperBound - lb1 + 1
    Dim oldD2 As Integer = Iif(dims = 2, arr->upperBound2 - lb2 + 1, 1)
    Dim newD1 As Integer = ub1 - lb1 + 1
    Dim newD2 As Integer = Iif(dims = 2, ub2 - lb2 + 1, 1)
    Dim newTotal As Integer = newD1 * newD2
    
    If arr->isStr Then
        'Dim newStr As String Ptr = Iif(newTotal > 0, Callocate(Sizeof(String) * newTotal), 0)
        Dim newStr As String Ptr = 0
        
        If newTotal > 0 Then
            newStr = Callocate(Sizeof(String) * newTotal)
            If newStr = 0 Then
                evalError_("Out of memory in REDIM PRESERVE: " & arrName)
                Return False
            End If
        End If
        If arr->strData <> 0 And newStr <> 0 Then
            Dim copyR As Integer = Iif(oldD1 < newD1, oldD1, newD1)
            Dim copyC As Integer = Iif(oldD2 < newD2, oldD2, newD2)
            For r As Integer = 0 To copyR - 1
                For c As Integer = 0 To copyC - 1
                    newStr[r * newD2 + c] = arr->strData[r * oldD2 + c]
                Next
            Next
        End If
        arrayFreeData_(arr)
        arr->strData = newStr
    Else
        'Dim newNum As Double Ptr = Iif(newTotal > 0, Callocate(Sizeof(Double) * newTotal), 0)
        'Dim newAuxStr As String Ptr = Iif(arr->strData <> 0 Andalso newTotal > 0, Callocate(Sizeof(String) * newTotal), 0)
        Dim newNum As Double Ptr = 0
        Dim newAuxStr As String Ptr = 0
        
        If newTotal > 0 Then
            newNum = Callocate(Sizeof(Double) * newTotal)
            If newNum = 0 Then
                evalError_("Out of memory in REDIM PRESERVE: " & arrName)
                Return False
            End If
            If arr->strData <> 0 Then
                newAuxStr = Callocate(Sizeof(String) * newTotal)
                
                If newAuxStr = 0 Then
                    Deallocate(newNum)
                    evalError_("Out of memory in REDIM PRESERVE: " & arrName)
                    Return False
                End If
            End If
        End If
        If arr->numData <> 0 And newNum <> 0 Then
            Dim copyR As Integer = Iif(oldD1 < newD1, oldD1, newD1)
            Dim copyC As Integer = Iif(oldD2 < newD2, oldD2, newD2)
            For r As Integer = 0 To copyR - 1
                For c As Integer = 0 To copyC - 1
                    newNum[r * newD2 + c] = arr->numData[r * oldD2 + c]
                    If newAuxStr <> 0 Then newAuxStr[r * newD2 + c] = arr->strData[r * oldD2 + c]
                Next
            Next
        End If
        arrayFreeData_(arr)
        arr->numData = newNum
        arr->strData = newAuxStr
    End If
    
    arr->upperBound = ub1
    arr->upperBound2 = ub2
    Return True
End Function


' 3. OPERACIONES DE LISTA DINÁMICA 1D (INSERT, DELETE, ERASE)
' Inserta un elemento en la posición absoluta idx (0-based relativo a lowerBound)
Sub arrayInsertAt_(arr As ArrayItemT Ptr, idx As Integer, numVal As Double, strVal As String, rawCode As String = "")
    If arr = 0 Or arr->dims <> 1 Then Exit Sub
    Dim oldCnt As Integer = arr->upperBound - arr->lowerBound + 1
    If oldCnt < 0 Then oldCnt = 0
    Dim relIdx As Integer = idx - arr->lowerBound
    If relIdx < 0 Then relIdx = 0
    If relIdx > oldCnt Then relIdx = oldCnt
    
    Dim newCnt As Integer = oldCnt + 1
    If arr->isStr Then
        Dim newBuf As String Ptr = Callocate(Sizeof(String) * newCnt)
        If newBuf = 0 Then 
            evalError_("Out of memory in array operation")
            Exit Sub
        End If
        
        For i As Integer = 0 To relIdx - 1
            newBuf[i] = arr->strData[i]
        Next
        newBuf[relIdx] = strVal
        For i As Integer = relIdx To oldCnt - 1
            newBuf[i + 1] = arr->strData[i]
        Next
        arrayFreeData_(arr)
        arr->strData = newBuf
        /'Else
        Dim hasAux As Boolean = (arr->strData <> 0) Orelse (Len(rawCode) > 0)
        Dim newBuf As Double Ptr = Callocate(Sizeof(Double) * newCnt)
        If newBuf = 0 Then 
            evalError_("Out of memory in array operation")
            Exit Sub
        End If
        
        Dim newAux As String Ptr = 0
        For i As Integer = 0 To relIdx - 1
            newBuf[i] = arr->numData[i]
            If newAux <> 0 Then
                If arr->strData <> 0 Then
                    newAux[i] = arr->strData[i]
                Else
                    newAux[i] = Trim(Str(arr->numData[i]))
                End If
            End If
        Next
        
        newBuf[relIdx] = numVal
        
        If newAux <> 0 Then
            If Len(rawCode) > 0 Then
                newAux[relIdx] = rawCode
            Else
                newAux[relIdx] = Trim(Str(numVal))
            End If
        End If
        
        For i As Integer = relIdx To oldCnt - 1
            newBuf[i + 1] = arr->numData[i]
            
            If newAux <> 0 Then
                If arr->strData <> 0 Then
                    newAux[i + 1] = arr->strData[i]
                Else
                    newAux[i + 1] = Trim(Str(arr->numData[i]))
                End If
            End If
        Next
        
        arrayFreeData_(arr)
        arr->numData = newBuf
        arr->strData = newAux
    End If
    '/
Else
    Dim hasAux As Boolean = (arr->strData <> 0) Orelse (Len(rawCode) > 0)
    
    Dim newBuf As Double Ptr = Callocate(Sizeof(Double) * newCnt)
    
    If newBuf = 0 Then
        evalError_("Out of memory in array operation")
        Exit Sub
    End If
    
    Dim newAux As String Ptr = 0
    
    If hasAux Then
        newAux = Callocate(Sizeof(String) * newCnt)
        
        If newAux = 0 Then
            Deallocate(newBuf)
            evalError_("Out of memory in array operation")
            Exit Sub
        End If
    End If
    
    For i As Integer = 0 To relIdx - 1
        newBuf[i] = arr->numData[i]
        
        If newAux <> 0 Then
            If arr->strData <> 0 Then
                newAux[i] = arr->strData[i]
            Else
                newAux[i] = Trim(Str(arr->numData[i]))
            End If
        End If
    Next
    
    newBuf[relIdx] = numVal
    
    If newAux <> 0 Then
        If Len(rawCode) > 0 Then
            newAux[relIdx] = rawCode
        Else
            newAux[relIdx] = Trim(Str(numVal))
        End If
    End If
    
    For i As Integer = relIdx To oldCnt - 1
        newBuf[i + 1] = arr->numData[i]
        
        If newAux <> 0 Then
            If arr->strData <> 0 Then
                newAux[i + 1] = arr->strData[i]
            Else
                newAux[i + 1] = Trim(Str(arr->numData[i]))
            End If
        End If
    Next
    
    arrayFreeData_(arr)
    arr->numData = newBuf
    arr->strData = newAux
End If
End Sub

' Elimina el elemento en la posición absoluta idx y compacta el array 1D
Sub arrayDeleteAt_(arr As ArrayItemT Ptr, idx As Integer)
    If arr = 0 Or arr->dims <> 1 Then Exit Sub
    Dim oldCnt As Integer = arr->upperBound - arr->lowerBound + 1
    If oldCnt <= 0 Then evalError_("Cannot delete from empty array"): Exit Sub
    
    Dim relIdx As Integer = idx - arr->lowerBound
    If relIdx < 0 Or relIdx >= oldCnt Then
        evalError_("Subscript out of range in DELETE"): Exit Sub
    End If
    
    Dim newCnt As Integer = oldCnt - 1
    If newCnt = 0 Then
        arrayFreeData_(arr)
        arr->upperBound = arr->lowerBound - 1
        Exit Sub
    End If
    
    If arr->isStr Then
        Dim newBuf As String Ptr = Callocate(Sizeof(String) * newCnt)
        If newBuf = 0 Then
            evalError_("Out of memory in array operation")
            Exit Sub
        End If
        
        For i As Integer = 0 To relIdx - 1
            newBuf[i] = arr->strData[i]
        Next
        For i As Integer = relIdx + 1 To oldCnt - 1
            newBuf[i - 1] = arr->strData[i]
        Next
        arrayFreeData_(arr)
        arr->strData = newBuf
        /'Else
        Dim newBuf As Double Ptr = Callocate(Sizeof(Double) * newCnt)
        Dim newAux As String Ptr = Iif(arr->strData <> 0, Callocate(Sizeof(String) * newCnt), 0)
        For i As Integer = 0 To relIdx - 1
            newBuf[i] = arr->numData[i]
            If newAux <> 0 Then newAux[i] = arr->strData[i]
        Next
        For i As Integer = relIdx + 1 To oldCnt - 1
            newBuf[i - 1] = arr->numData[i]
            If newAux <> 0 Then newAux[i - 1] = arr->strData[i]
        Next
        arrayFreeData_(arr)
        arr->numData = newBuf
        arr->strData = newAux
        '/
    Else
        Dim newBuf As Double Ptr = Callocate(Sizeof(Double) * newCnt)
        
        If newBuf = 0 Then
            evalError_("Out of memory in array operation")
            Exit Sub
        End If
        
        Dim newAux As String Ptr = 0
        
        If arr->strData <> 0 Then
            newAux = Callocate(Sizeof(String) * newCnt)
            
            If newAux = 0 Then
                Deallocate(newBuf)
                evalError_("Out of memory in array operation")
                Exit Sub
            End If
        End If
        
        For i As Integer = 0 To relIdx - 1
            newBuf[i] = arr->numData[i]
            
            If newAux <> 0 Then
                newAux[i] = arr->strData[i]
            End If
        Next
        
        For i As Integer = relIdx + 1 To oldCnt - 1
            newBuf[i - 1] = arr->numData[i]
            
            If newAux <> 0 Then
                newAux[i - 1] = arr->strData[i]
            End If
        Next
        
        arrayFreeData_(arr)
        arr->numData = newBuf
        arr->strData = newAux
    End If
    
    arr->upperBound = arr->lowerBound + newCnt - 1
End Sub

' Libera y elimina por completo un array de la tabla maestra (ERASE)
Sub arrayErase_(al As ArrayListT Ptr, arrName As String)
    If al = 0 Then Exit Sub
    
    Dim target As ArrayItemT Ptr = arrayFind_(al, arrName)
    
    If target = 0 Then
        evalError_("Array not dimensioned in ERASE: " & arrName)
        Exit Sub
    End If
    
    Dim idx As Integer = -1
    
    For i As Integer = 0 To al->cnt - 1
        If @al->items[i] = target Then
            idx = i
            Exit For
        End If
    Next
    
    If idx < 0 Then Exit Sub
    
    arrayFreeData_(@al->items[idx])
    al->items[idx].nombre = ""
    
    For k As Integer = idx To al->cnt - 2
        al->items[k] = al->items[k + 1]
    Next
    
    al->items[al->cnt - 1].nombre = ""
    al->items[al->cnt - 1].numData = 0
    al->items[al->cnt - 1].strData = 0
    
    al->cnt -= 1
End Sub

' Copia en dstName los elementos únicos de srcName conservando el orden de aparición
Function arrayUnique_(al As ArrayListT Ptr, srcName As String, dstName As String) As Boolean
    Dim src As ArrayItemT Ptr = arrayFind_(al, srcName)
    If src = 0 Then
        evalError_("Source array not dimensioned in UNIQUE: " & srcName)
        Return False
    End If
    
    Dim cleanDst As String = Trim(dstName)
    Dim dstIsStr As Boolean = (Right(cleanDst, 1) = "$")
    If src->isStr <> dstIsStr Then
        evalError_("Type mismatch in UNIQUE between " & srcName & " and " & cleanDst)
        Return False
    End If
    
    Dim d1 As Integer = src->upperBound - src->lowerBound + 1
    Dim d2 As Integer = Iif(src->dims = 2, src->upperBound2 - src->lowerBound2 + 1, 1)
    Dim totalElems As Integer = Iif(d1 > 0 And d2 > 0, d1 * d2, 0)
    
    If totalElems <= 0 Then Return arrayCreate_(al, cleanDst, 1, 0, -1)
    
    If src->isStr Then
        ' Array de cadenas
        Dim tmpStr As String Ptr = Callocate(Sizeof(String) * totalElems)
        If tmpStr = 0 Then
            evalError_("Out of memory in UNIQUE: " & srcName)
            Return False
        End If
        
        Dim uCnt As Integer = 0
        For i As Integer = 0 To totalElems - 1
            Dim v As String = src->strData[i]
            Dim found As Boolean = False
            For j As Integer = 0 To uCnt - 1
                If tmpStr[j] = v Then found = True: Exit For
            Next
            If Not found Then
                tmpStr[uCnt] = v
                uCnt += 1
            End If
        Next
        
        Dim ok As Boolean = arrayCreate_(al, cleanDst, 1, 0, uCnt - 1)
        If ok Then
            Dim dst As ArrayItemT Ptr = arrayFind_(al, cleanDst)
            For i As Integer = 0 To uCnt - 1
                dst->strData[i] = tmpStr[i]
                tmpStr[i] = ""
            Next
        Else
            For i As Integer = 0 To uCnt - 1: tmpStr[i] = "": Next
        End If
        Deallocate(tmpStr)
        Return ok
    Else
        ' Array numérico
        If src->numData = 0 Then
            evalError_("Invalid numeric array in UNIQUE: " & srcName)
            Return False
        End If
        Dim tmpNum As Double Ptr = Callocate(Sizeof(Double) * totalElems)
        If tmpNum = 0 Then
            evalError_("Out of memory in UNIQUE: " & srcName)
            Return False
        End If
        Dim tmpAux As String Ptr = 0
        If src->strData <> 0 Then 
            tmpAux = Callocate(Sizeof(String) * totalElems)
            If tmpAux = 0 Then
                Deallocate(tmpNum)
                evalError_("Out of memory in UNIQUE: " & srcName)
                Return False
            End If
        End If
        
        Dim uCnt As Integer = 0
        For i As Integer = 0 To totalElems - 1
            Dim v As Double = src->numData[i]
            Dim found As Boolean = False
            
            For j As Integer = 0 To uCnt - 1
                If tmpNum[j] = v Then found = True: Exit For
            Next
            If Not found Then
                tmpNum[uCnt] = v
                If tmpAux <> 0 Then tmpAux[uCnt] = src->strData[i]
                uCnt += 1
            End If
        Next
        
        Dim ok As Boolean = arrayCreate_(al, cleanDst, 1, 0, uCnt - 1)
        If ok Then
            Dim dst As ArrayItemT Ptr = arrayFind_(al, cleanDst)
            For i As Integer = 0 To uCnt - 1
                dst->numData[i] = tmpNum[i]
                If tmpAux <> 0 Then dst->strData[i] = tmpAux[i] : tmpAux[i] = ""
            Next
        End If
        
        If tmpAux <> 0 Then Deallocate(tmpAux)
        Deallocate(tmpNum)
        
        Return ok
    End If
End Function

' Cuenta cuántas veces aparece un número o cadena dentro de un array 1D/2D
Function arrayCount_(al As ArrayListT Ptr, arrName As String, isStrSearch As Boolean, numTarget As Double, strTarget As String) As Integer
    Dim arr As ArrayItemT Ptr = arrayFind_(al, arrName)
    If arr = 0 Then Return 0
    If arr->isStr <> isStrSearch Then Return 0
    
    Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
    Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
    Dim totalElems As Integer = Iif(d1 > 0 And d2 > 0, d1 * d2, 0)
    
    Dim cnt As Integer = 0
    For i As Integer = 0 To totalElems - 1
        If arr->isStr Then
            If arr->strData[i] = strTarget Then cnt += 1
        Else
            If arr->numData[i] = numTarget Then cnt += 1
        End If
    Next
    Return cnt
End Function

' Función auxiliar
Sub arraySetNumElem_(arr As ArrayItemT Ptr, flatIdx As Integer, numVal As Double, encodedVal As String, isComplexOrRat As Boolean)
    If arr = 0 Or arr->isStr Then Exit Sub
    If flatIdx < 0 Then Exit Sub
    
    Dim d1 As Integer = arr->upperBound - arr->lowerBound + 1
    Dim d2 As Integer = Iif(arr->dims = 2, arr->upperBound2 - arr->lowerBound2 + 1, 1)
    Dim tot As Integer = d1 * d2
    
    If tot <= 0 Then Exit Sub
    If flatIdx >= tot Then Exit Sub
    
    If arr->numData = 0 Then Exit Sub
    arr->numData[flatIdx] = numVal
    
    If isComplexOrRat Andalso arr->strData = 0 Then
        arr->strData = Callocate(Sizeof(String) * tot)
        If arr->strData = 0 Then
            evalError_("Out of memory creating array metadata")
            Exit Sub
        End If
        
        For k As Integer = 0 To tot - 1
            arr->strData[k] = Trim(Str(arr->numData[k]))
        Next
    End If
    
    If arr->strData <> 0 Then arr->strData[flatIdx] = encodedVal
End Sub

' Libera toda la tabla maestra de arrays al finalizar el intérprete
Sub arrayListDelete_(al As ArrayListT Ptr)
    If al = 0 Then Exit Sub
    If al->items <> 0 Then
        For i As Integer = 0 To al->cnt - 1
            arrayFreeData_(@al->items[i])
            al->items[i].nombre = ""
        Next
        Deallocate(al->items)
    End If
    Deallocate(al)
End Sub
