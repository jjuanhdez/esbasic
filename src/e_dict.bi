' e_dict.bi - Diccionarios Asociativos Clave-Valor

/'
Módulo de tablas hash dinámicas (MapT) para pares clave-valor:
- Inserción, consulta, comprobación y borrado O(1) amortizado con sondaje
lineal y re-hash contiguo Sin tombstones (dset, dget, dget$, keyexists,
dhas, ddel, keyremove, dclear, dlen).
- Extracción de claves/valores a arrays y fusión de diccionarios (dkeys,
dvals, dvals$, dmerge).
'/

#include once "e_lexer.bi"
#include once "e_types.bi"
#include once "e_arrays.bi"
#include once "e_ration.bi"

' --- DECLARACIONES ANTICIPADAS OBLIGATORIAS ---
'Declare Function dictListNew_() As DictListT Ptr
'Declare Sub dictListDelete_(dl As DictListT Ptr)
'Declare Function dictFind_(dl As DictListT Ptr, nombre As String) As DictItemT Ptr
'Declare Function dictCreate_(dl As DictListT Ptr, nombre As String) As Boolean
'Declare Sub dictClear_(dl As DictListT Ptr, nombre As String)
'Declare Sub dictDelKey_(dl As DictListT Ptr, nombre As String, key As String)
'Declare Function dictHasKey_(dl As DictListT Ptr, nombre As String, key As String) As Boolean
'Declare Function dictLen_(dl As DictListT Ptr, nombre As String) As Integer
'Declare Function dictKeysToArray_(dl As DictListT Ptr, dictName As String, arrName As String) As Boolean
'Declare Function dictValsToArray_(dl As DictListT Ptr, dictName As String, arrName As String) As Boolean
'Declare Function dictMerge_(dl As DictListT Ptr, dstName As String, srcName As String) As Boolean


' 1. GESTIÓN DE LA LISTA MAESTRA DE DICCIONARIOS (DictListT)

Function dictListNew_() As DictListT Ptr
    Dim dl As DictListT Ptr = Callocate(Sizeof(DictListT))
    dl->cnt = 0
    dl->capacity = 16
    dl->items = Callocate(Sizeof(DictItemT) * dl->capacity)
    Return dl
End Function

Function dictFind_(dl As DictListT Ptr, dictName As String) As DictItemT Ptr
    If dl = 0 Then Return 0
    Dim lowName As String = Lcase(Trim(dictName))
    For i As Integer = 0 To dl->cnt - 1
        If dl->items[i].nombre = lowName Then Return @dl->items[i]
    Next
    Return 0
End Function

' Crea un diccionario nuevo o reinicia uno existente
Sub dictCreate_(dl As DictListT Ptr, dictName As String)
    If dl = 0 Then Exit Sub
    
    Dim cleanName As String = Trim(dictName)
    If Len(cleanName) = 0 Then
        evalError_("Dictionary name cannot be empty")
        Exit Sub
    End If
    
    Dim existing As DictItemT Ptr = dictFind_(dl, cleanName)
    If existing <> 0 Then
        ' Si ya existía, reiniciarlo vacío
        If existing->mapPtr <> 0 Then 
            mapDelete_(existing->mapPtr)
            existing->mapPtr = 0
        End If
        
        existing->mapPtr = mapNew_()
        Exit Sub
    End If
    
    ' Expandir capacidad de forma segura sin Reallocate directo sobre String
    If dl->cnt >= dl->capacity Then
        Dim oldCap As Integer = dl->capacity
        If oldCap <= 0 Then oldCap = 16
        
        Dim newCap As Integer = oldCap * 2
        Dim newBuf As DictItemT Ptr = Callocate(Sizeof(DictItemT) * newCap)
        If newBuf = 0 Then
            evalError_("Out of memory expanding dictionary list")
            Exit Sub
        End If
        
        For i As Integer = 0 To oldCap - 1
            newBuf[i].nombre = dl->items[i].nombre
            newBuf[i].mapPtr = dl->items[i].mapPtr
            ' Evita que Deallocate libere implícitamente cadenas duplicadas
            dl->items[i].nombre = ""
            dl->items[i].mapPtr = 0
        Next
        If dl->items <> 0 Then Deallocate(dl->items)
        dl->items = newBuf
        dl->capacity = newCap
    End If
    
    dl->items[dl->cnt].nombre = cleanName
    dl->items[dl->cnt].mapPtr = mapNew_()
    dl->cnt += 1
End Sub

Sub dictListDelete_(dl As DictListT Ptr)
    If dl = 0 Then Exit Sub
    If dl->items <> 0 Then
        For i As Integer = 0 To dl->cnt - 1
            dl->items[i].nombre = ""
            If dl->items[i].mapPtr <> 0 Then
                mapDelete_(dl->items[i].mapPtr)
                dl->items[i].mapPtr = 0
            End If
        Next
        Deallocate(dl->items)
    End If
    Deallocate(dl)
End Sub

' 2. OPERACIONES SOBRE CLAVES Y VALORES (LEN, HAS, DEL, CLEAR, KEYS)

Function dictLen_(dl As DictListT Ptr, dictName As String) As Integer
    Dim d As DictItemT Ptr = dictFind_(dl, dictName)
    If d = 0 Then
        evalError_("Dictionary not defined in DLEN: " & dictName)
        Return 0
    End If
    If d->mapPtr = 0 Then Return 0
    Return d->mapPtr->cnt
End Function

Function dictHasKey_(dl As DictListT Ptr, dictName As String, key As String) As Boolean
    Dim d As DictItemT Ptr = dictFind_(dl, dictName)
    If d = 0 Or d->mapPtr = 0 Then Return False
    Return mapHasKey_(d->mapPtr, key)
End Function

' Elimina una clave y reubica el clúster contiguo siguiente en la tabla hash
Sub dictDelKey_(dl As DictListT Ptr, dictName As String, key As String)
    Dim d As DictItemT Ptr = dictFind_(dl, dictName)
    If d = 0 Or d->mapPtr = 0 Then
        evalError_("Dictionary not defined in DDEL: " & dictName)
        Exit Sub
    End If
    
    Dim m As MapT Ptr = d->mapPtr
    If m->capacity <= 0 Or m->cnt <= 0 Then Exit Sub
    
    Dim idx As Integer = hashKey_(key, m->capacity)
    Dim startIdx As Integer = idx
    While m->buckets[idx].inUse
        If m->buckets[idx].key = key Then
            ' 1. Vaciar la entrada encontrada
            m->buckets[idx].inUse = False
            m->buckets[idx].key = ""
            m->buckets[idx].value = ""
            m->cnt -= 1
            
            ' 2. Recolectar el clúster contiguo posterior antes de reinsertar
            Dim maxKeep As Integer = m->capacity
            Dim reKeys(0 To 1023) As String
            Dim reVals(0 To 1023) As String
            Dim reCnt As Integer = 0
            
            Dim scanIdx As Integer = (idx + 1) Mod m->capacity
            
            While m->buckets[scanIdx].inUse And reCnt < maxKeep
                reKeys(reCnt) = m->buckets[scanIdx].key
                reVals(reCnt) = m->buckets[scanIdx].value
                
                m->buckets[scanIdx].inUse = False
                m->buckets[scanIdx].key = ""
                m->buckets[scanIdx].value = ""
                m->cnt -= 1
                
                reCnt += 1
                scanIdx = (scanIdx + 1) Mod m->capacity
            Wend
            
            ' 3. Reinsertar. mapPut_ puede hacer rehash, pero ya no
            ' dependemos de índices de la tabla antigua.
            For k As Integer = 0 To reCnt - 1
                mapPut_(m, reKeys(k), reVals(k))
            Next
            
            Exit Sub
        End If
        
        idx = (idx + 1) Mod m->capacity
        If idx = startIdx Then Exit While
    Wend
End Sub

Sub dictClear_(dl As DictListT Ptr, dictName As String)
    Dim d As DictItemT Ptr = dictFind_(dl, dictName)
    If d = 0 Then
        evalError_("Dictionary not defined in DCLEAR: " & dictName)
        Exit Sub
    End If
    If d->mapPtr <> 0 Then mapDelete_(d->mapPtr)
    d->mapPtr = mapNew_()
End Sub

' Copia todas las claves activas del diccionario a un array 1D de cadenas
Function dictKeysToArray_(dl As DictListT Ptr, dictName As String, arrName As String) As Boolean
    Dim d As DictItemT Ptr = dictFind_(dl, dictName)
    If d = 0 Or d->mapPtr = 0 Then
        evalError_("Dictionary not defined in DKEYS: " & dictName)
        Return False
    End If
    
    Dim cleanArr As String = Trim(arrName)
    If Right(cleanArr, 1) <> "$" Then
        evalError_("Expected destination string array in DKEYS: " & cleanArr)
        Return False
    End If
    
    Dim m As MapT Ptr = d->mapPtr
    Dim total As Integer = m->cnt
    If total <= 0 Then Return arrayCreate_(g_arrays, cleanArr, 1, 0, -1)
    
    If Not arrayCreate_(g_arrays, cleanArr, 1, 0, total - 1) Then Return False
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, cleanArr)
    If arr = 0 Then Return False
    
    Dim outIdx As Integer = 0
    For i As Integer = 0 To m->capacity - 1
        If m->buckets[i].inUse Then
            If outIdx < total Then
                arr->strData[outIdx] = m->buckets[i].key
                outIdx += 1
            End If
        End If
    Next
    Return True
End Function

' Copia todos los valores activos del diccionario a un array 1D numérico o de cadenas
Function dictValsToArray_(dl As DictListT Ptr, dictName As String, arrName As String) As Boolean
    Dim d As DictItemT Ptr = dictFind_(dl, dictName)
    If d = 0 Or d->mapPtr = 0 Then
        evalError_("Dictionary not defined in DVALS: " & dictName)
        Return False
    End If
    
    Dim cleanArr As String = Trim(arrName)
    Dim isStrArr As Boolean = (Right(cleanArr, 1) = "$")
    
    If Len(cleanArr) = 0 Then
        evalError_("Expected destination array in DVALS")
        Return False
    End If
    
    Dim m As MapT Ptr = d->mapPtr
    Dim total As Integer = m->cnt
    If total <= 0 Then Return arrayCreate_(g_arrays, cleanArr, 1, 0, -1)
    
    If Not arrayCreate_(g_arrays, cleanArr, 1, 0, total - 1) Then Return False
    
    Dim arr As ArrayItemT Ptr = arrayFind_(g_arrays, cleanArr)
    If arr = 0 Then Return False
    
    Dim outIdx As Integer = 0
    For i As Integer = 0 To m->capacity - 1
        If m->buckets[i].inUse Then
            If outIdx >= total Then Exit For
            
            Dim rawVal As String = m->buckets[i].value
            
            Dim rP As Longint = 0 : Dim rQ As Longint = 1
            Dim isRat As Boolean = rDecode_(rawVal, rP, rQ)
            
            Dim cRe As Double = 0.0 : Dim cIm As Double = 0.0
            Dim isCplx As Boolean = cDecode_(rawVal, cRe, cIm)
            
            Dim cleanVal As String = Lcase(Trim(rawVal))
            
            If isStrArr Then
                If isRat Then
                    arr->strData[outIdx] = rFormat_(rP, rQ)
                Elseif isCplx Then
                    arr->strData[outIdx] = cFormat_(cRe, cIm)
                Else
                    arr->strData[outIdx] = rawVal
                End If
            Else
                If isRat Then
                    arr->numData[outIdx] = Cdbl(rP) / Cdbl(rQ)
                Elseif isCplx Then
                    arr->numData[outIdx] = cRe
                Elseif cleanVal = "true" Then
                    arr->numData[outIdx] = -1.0
                Elseif cleanVal = "false" Then
                    arr->numData[outIdx] = 0.0
                Else
                    arr->numData[outIdx] = Val(rawVal)
                End If
            End If
            
            outIdx += 1
        End If
    Next
    
    Return True
End Function

' Fusiona todas las entradas del diccionario src dentro del diccionario dst
Function dictMerge_(dl As DictListT Ptr, dstName As String, srcName As String) As Boolean
    Dim dDst As DictItemT Ptr = dictFind_(dl, dstName)
    If dDst = 0 Or dDst->mapPtr = 0 Then
        evalError_("Destination dictionary not defined in DMERGE: " & dstName)
        Return False
    End If
    Dim dSrc As DictItemT Ptr = dictFind_(dl, srcName)
    If dSrc = 0 Or dSrc->mapPtr = 0 Then
        evalError_("Source dictionary not defined in DMERGE: " & srcName)
        Return False
    End If
    If dDst = dSrc Then Return True
    
    Dim mSrc As MapT Ptr = dSrc->mapPtr
    For i As Integer = 0 To mSrc->capacity - 1
        If mSrc->buckets[i].inUse Then
            mapPut_(dDst->mapPtr, mSrc->buckets[i].key, mSrc->buckets[i].value)
        End If
    Next
    Return True
End Function
