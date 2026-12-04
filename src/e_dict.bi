' e_dict.bi - Diccionarios Asociativos Clave-Valor

/'
Módulo encargado de gestionar diccionarios dinámicos clave-valor sobre MapT:
- Creación y reinicio: DICT d, DCLEAR d.
- Lectura y escritura: DSET d, clave$, valor / DGET(d, clave$) / DGET$(d, clave$).
- Consultas y borrado: DLEN(d), DHAS(d, clave$) / KEYEXISTS, DDEL d, clave$.
- Exportación de claves: DKEYS d, arr$() (copia todas las claves activas a 1D).
- Implementa borrado con re-hash de clúster contiguo (tombstone-free) para no
romper las cadenas de sondeo lineal de MapT.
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
        If Lcase(Trim(dl->items[i].nombre)) = lowName Then Return @dl->items[i]
    Next
    Return 0
End Function

Sub dictCreate_(dl As DictListT Ptr, dictName As String)
    If dl = 0 Then Exit Sub
    Dim cleanName As String = Trim(dictName)
    Dim existing As DictItemT Ptr = dictFind_(dl, cleanName)
    If existing <> 0 Then
        ' Si ya existía, reiniciarlo vacío
        If existing->mapPtr <> 0 Then mapDelete_(existing->mapPtr)
        existing->mapPtr = mapNew_()
        Exit Sub
    End If
    
    ' Expandir capacidad de forma segura sin Reallocate directo sobre String
    If dl->cnt >= dl->capacity Then
        Dim oldCap As Integer = dl->capacity
        dl->capacity *= 2
        Dim newBuf As DictItemT Ptr = Callocate(Sizeof(DictItemT) * dl->capacity)
        For i As Integer = 0 To oldCap - 1
            newBuf[i].nombre = dl->items[i].nombre
            newBuf[i].mapPtr = dl->items[i].mapPtr
            dl->items[i].nombre = ""
        Next
        Deallocate(dl->items)
        dl->items = newBuf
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
    If d = 0 Or d->mapPtr = 0 Then
        Print "Dictionary not defined in DLEN: "; dictName
        Return 0
    End If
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
        Print "Dictionary not defined in DDEL: "; dictName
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
            
            ' 2. Reinsertar las entradas posteriores contiguas para mantener intacto el sondeo lineal
            Dim nextIdx As Integer = (idx + 1) Mod m->capacity
            While m->buckets[nextIdx].inUse
                Dim reKey As String = m->buckets[nextIdx].key
                Dim reVal As String = m->buckets[nextIdx].value
                m->buckets[nextIdx].inUse = False
                m->buckets[nextIdx].key = ""
                m->buckets[nextIdx].value = ""
                m->cnt -= 1
                mapPut_(m, reKey, reVal)
                nextIdx = (nextIdx + 1) Mod m->capacity
            Wend
            Exit Sub
        End If
        idx = (idx + 1) Mod m->capacity
        If idx = startIdx Then Exit While
    Wend
End Sub

Sub dictClear_(dl As DictListT Ptr, dictName As String)
    Dim d As DictItemT Ptr = dictFind_(dl, dictName)
    If d = 0 Then
        Print "Dictionary not defined in DCLEAR: "; dictName
        Exit Sub
    End If
    If d->mapPtr <> 0 Then mapDelete_(d->mapPtr)
    d->mapPtr = mapNew_()
End Sub

' Copia todas las claves activas del diccionario a un array 1D de cadenas
Function dictKeysToArray_(dl As DictListT Ptr, dictName As String, arrName As String) As Boolean
    Dim d As DictItemT Ptr = dictFind_(dl, dictName)
    If d = 0 Or d->mapPtr = 0 Then
        Print "Dictionary not defined in DKEYS: "; dictName
        Return False
    End If
    
    Dim cleanArr As String = Trim(arrName)
    If Right(cleanArr, 1) <> "$" Then
        Print "Expected destination string array in DKEYS: "; cleanArr
        Return False
    End If
    
    Dim m As MapT Ptr = d->mapPtr
    Dim total As Integer = m->cnt
    If total <= 0 Then
        Return arrayCreate_(g_arrays, cleanArr, 1, 0, -1)
    End If
    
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
        Print "Dictionary not defined in DVALS: "; dictName
        Return False
    End If
    
    Dim cleanArr As String = Trim(arrName)
    Dim isStrArr As Boolean = (Right(cleanArr, 1) = "$")
    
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
                Dim rawVal As String = m->buckets[i].value
                Dim rP As Longint = 0, rQ As Longint = 1
                Dim isRat As Boolean = rDecode_(rawVal, rP, rQ)
                If isStrArr Then
                    arr->strData[outIdx] = Iif(isRat, rFormat_(rP, rQ), rawVal)
                Else
                    arr->numData[outIdx] = Iif(isRat, Cdbl(rP) / Cdbl(rQ), Val(rawVal))
                End If
                outIdx += 1
            End If
        End If
    Next
    Return True
End Function

' Fusiona todas las entradas del diccionario src dentro del diccionario dst
Function dictMerge_(dl As DictListT Ptr, dstName As String, srcName As String) As Boolean
    Dim dDst As DictItemT Ptr = dictFind_(dl, dstName)
    If dDst = 0 Or dDst->mapPtr = 0 Then
        Print "Destination dictionary not defined in DMERGE: "; dstName
        Return False
    End If
    Dim dSrc As DictItemT Ptr = dictFind_(dl, srcName)
    If dSrc = 0 Or dSrc->mapPtr = 0 Then
        Print "Source dictionary not defined in DMERGE: "; srcName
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
