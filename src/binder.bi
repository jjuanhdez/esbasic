' ==============================================================================
' es>BASIC Standalone Executable Binder (--bind)
' ==============================================================================

Const BINDER_MAGIC As String = "ESBASIC_BND1" ' 12 bytes
Const TRAILER_SIZE As Integer = 20            ' 8 (ULongInt) + 12 (Magic)

Function LoadEmbeddedCode() As String
    Dim As Integer ff = FreeFile
    Dim As String exeRuta = Command(0)
    
    #Ifdef __FB_LINUX__
        If Open("/proc/self/exe" For Binary Access Read As #ff) <> 0 Then
            If Open(exeRuta For Binary Access Read As #ff) <> 0 Then Return ""
        End If
    #Else
        If Open(exeRuta For Binary Access Read As #ff) <> 0 Then Return ""
    #EndIf

    Dim As ULongInt fileSize = LOF(ff)
    If fileSize <= TRAILER_SIZE Then
        Close #ff
        Return ""
    End If

    Dim As ULongInt codeLen = 0
    Dim As String magic = Space(12)

    Get #ff, fileSize - TRAILER_SIZE + 1, codeLen
    Get #ff, , magic

    If magic = BINDER_MAGIC AndAlso codeLen > 0 AndAlso codeLen < (fileSize - TRAILER_SIZE) Then
        Dim As String codeBuffer = Space(codeLen)
        Get #ff, fileSize - TRAILER_SIZE - codeLen + 1, codeBuffer
        Close #ff
        Return codeBuffer
    End If

    Close #ff
    Return ""
End Function

Sub CreateStandaloneExe(ByRef fullCode As String, ByRef outputExe As String)
    Dim As ULongInt codeLen = Len(fullCode)
    If codeLen = 0 Then
        Color 12: Print "Error [--bind]: El codigo fuente esta vacio.": Color 7
        Exit Sub
    End If

    Dim As Integer fIn = FreeFile
    Dim As String selfPath = Command(0)
    #Ifdef __FB_LINUX__
        If Open("/proc/self/exe" For Binary Access Read As #fIn) <> 0 Then
            If Open(selfPath For Binary Access Read As #fIn) <> 0 Then
                Color 12: Print "Error [--bind]: No se pudo leer el binario del interprete.": Color 7
                Exit Sub
            End If
        End If
    #Else
        If Open(selfPath For Binary Access Read As #fIn) <> 0 Then
            Color 12: Print "Error [--bind]: No se pudo leer el binario del interprete.": Color 7
            Exit Sub
        End If
    #EndIf

    Dim As ULongInt stubSize = LOF(fIn)
    Dim As ULongInt prevLen = 0
    Dim As String prevMagic = Space(12)
    If stubSize > TRAILER_SIZE Then
        Get #fIn, stubSize - TRAILER_SIZE + 1, prevLen
        Get #fIn, , prevMagic
        If prevMagic = BINDER_MAGIC AndAlso prevLen < (stubSize - TRAILER_SIZE) Then
            stubSize = stubSize - TRAILER_SIZE - prevLen
        End If
    End If

    Dim As String stubData = Space(stubSize)
    Get #fIn, 1, stubData
    Close #fIn

    Dim As Integer fOut = FreeFile
    If Open(outputExe For Binary Access Write As #fOut) <> 0 Then
        Color 12: Print "Error [--bind]: No se pudo crear: "; outputExe: Color 7
        Exit Sub
    End If

    Put #fOut, 1, stubData
    Put #fOut, , fullCode
    Put #fOut, , codeLen
    Put #fOut, , BINDER_MAGIC
    Close #fOut

    #If defined(__FB_LINUX__) Or defined(__FB_DARWIN__) Or defined(__FB_FREEBSD__)
        Shell("chmod +x """ & outputExe & """")
    #EndIf
    #Ifdef __FB_DARWIN__
        Shell("codesign --force --sign - """ & outputExe & """ >/dev/null 2>&1")
    #EndIf

    Color 10: Print "Standalone executable created: "; outputExe; " ("; (stubSize + codeLen + TRAILER_SIZE); " bytes)"
    Color 7
End Sub
