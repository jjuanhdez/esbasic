' ==============================================================================
' es>BASIC Standalone Executable Binder (--bind)
' ==============================================================================

Const BINDER_MAGIC As String = "ESBASIC_BND1" ' 12 bytes
Const TRAILER_SIZE As Integer = 20            ' 8 (ULongInt) + 12 (Magic)

Function LoadEmbeddedCode() As String
    Dim As Integer ff = Freefile
    Dim As String exeRuta = Command(0)
    
    #Ifdef __fb_linux__
    If Open("/proc/self/exe" For Binary Access Read As #ff) <> 0 Then
        If Open(exeRuta For Binary Access Read As #ff) <> 0 Then Return ""
    End If
    #Else
    If Open(exeRuta For Binary Access Read As #ff) <> 0 Then Return ""
    #EndIf
    
    Dim As Ulongint fileSize = Lof(ff)
    If fileSize <= TRAILER_SIZE Then Close #ff: Return ""
    
    Dim As Ulongint codeLen = 0
    Dim As String magic = Space(12)
    
    Get #ff, fileSize - TRAILER_SIZE + 1, codeLen
    Get #ff, , magic
    
    If magic = BINDER_MAGIC Andalso codeLen > 0 Andalso codeLen < (fileSize - TRAILER_SIZE) Then
        Dim As String codeBuffer = Space(codeLen)
        Get #ff, fileSize - TRAILER_SIZE - codeLen + 1, codeBuffer
        Close #ff
        Return codeBuffer
    End If
    
    Close #ff
    Return ""
End Function

Sub CreateStandaloneExe(Byref fullCode As String, Byref outputExe As String)
    Dim As Ulongint codeLen = Len(fullCode)
    If codeLen = 0 Then
        Color 12: Print "Error [--bind]: El codigo fuente esta vacio."
        Color 7:  Exit Sub
    End If
    
    Dim As String selfPath = Command(0)
    Dim As String outPath = Trim(outPath)
    
    ' Evita destruir el intérprete en ejecución
    If Lcase(outPath) = Lcase(selfPath) Then
        Color 12: Print "Error [--bind]: La salida no puede ser el propio interprete: "; outPath
        Color 7:  Exit Sub
    End If
    
    Dim As Integer fIn = Freefile
    #Ifdef __fb_linux__
    If Open("/proc/self/exe" For Binary Access Read As #fIn) <> 0 Then
        If Open(selfPath For Binary Access Read As #fIn) <> 0 Then
            Color 12: Print "Error [--bind]: No se pudo leer el binario del interprete."
            Color 7:  Exit Sub
        End If
    End If
    #Else
    If Open(selfPath For Binary Access Read As #fIn) <> 0 Then
        Color 12: Print "Error [--bind]: No se pudo leer el binario del interprete."
        Color 7:  Exit Sub
    End If
    #EndIf
    
    Dim As Ulongint stubSize = Lof(fIn)
    Dim As Ulongint prevLen = 0
    Dim As String prevMagic = Space(12)
    
    ' Si el intérprete ya contenía un programa incrustado, usa solo el stub original
    If stubSize > TRAILER_SIZE Then
        Get #fIn, stubSize - TRAILER_SIZE + 1, prevLen
        Get #fIn, , prevMagic
        
        If prevMagic = BINDER_MAGIC Andalso prevLen < (stubSize - TRAILER_SIZE) Then
            stubSize = stubSize - TRAILER_SIZE - prevLen
        End If
    End If
    
    If stubSize = 0 Or stubSize > Lof(fIn) Then
        Close #fIn
        Color 12: Print "Error [--bind]: El binario del interprete parece corrupto o no contiene un stub valido."
        Color 7:  Exit Sub
    End If
    
    Dim As String stubData = Space(stubSize)
    Get #fIn, 1, stubData
    Close #fIn
    
    Dim As Integer fOut = Freefile
    If Open(outPath For Binary Access Write As #fOut) <> 0 Then
        Color 12: Print "Error [--bind]: No se pudo crear: "; outPath
        Color 7:  Exit Sub
    End If
    
    Put #fOut, 1, stubData
    Put #fOut, , fullCode
    Put #fOut, , codeLen
    Put #fOut, , BINDER_MAGIC
    Close #fOut
    
    Dim As Ulongint writtenSize = Lof(fOut)
    Close #fOut
    
    If writtenSize <> stubSize + codeLen + TRAILER_SIZE Then
        Color 12: Print "Error [--bind]: Escritura incompleta en: "; outPath
        Color 7:  Exit Sub
    End If
    
    #If Defined(__fb_linux__) Or Defined(__fb_darwin__) Or Defined(__fb_freebsd__)
    Dim As Integer chmodResult = Shell("chmod +x """ & outPath & """")
    If chmodResult <> 0 Then
        Color 14: Print "Aviso [--bind]: No se pudo aplicar chmod +x a: "; outPath
        Color 7
    End If
    #EndIf
    
    #Ifdef __fb_darwin__
    Shell("codesign --force --sign - """ & outPath & """ >/dev/null 2>&1")
    #EndIf
    
    Color 10: Print "Standalone executable created: "; outPath; " ("; (stubSize + codeLen + TRAILER_SIZE); " bytes)"
    Color 7
End Sub
