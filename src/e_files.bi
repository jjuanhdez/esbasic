' e_files.bi - Gestión de Canales y E/S de Ficheros

/'
Módulo encargado de la entrada/salida sobre ficheros secuenciales y binarios:
- Gestiona hasta 32 canales lógicos simultáneos (#1..#32) mapeados a Freefile.
- Modos soportados en Open: Input, Output, Append, Binary y RANDOM.
- Consultas de estado: Eof(n), Lof(n), Loc(n)/TELL(n), Freefile y Fileexists(f$).
- Operaciones de sistema de archivos: Seek #n, Pos, Kill f$ y Name a$ As b$.
'/


Private Const MAX_FILE_CHANNELS = 32

Private Dim Shared g_fileHandles(1 To MAX_FILE_CHANNELS) As Integer
Private Dim Shared g_fileModes(1 To MAX_FILE_CHANNELS) As Integer ' 0=cerrado, 1=INPUT, 2=OUTPUT, 3=APPEND

' --- DECLARACIONES ANTICIPADAS OBLIGATORIAS ---
'Declare Sub fileInitAll_()
'Declare Sub fileCloseAll_()
'Declare Function fileFreeChannel_() As Integer
'Declare Function fileOpen_(path As String, modeStr As String, chan As Integer) As Boolean
'Declare Function fileClose_(chan As Integer) As Boolean
'Declare Function fileGetHandle_(chan As Integer, expectedRead As Boolean = False, expectedWrite As Boolean = False) As Integer
'Declare Function fileIsEof_(chan As Integer) As Boolean
'Declare Function fileLof_(chan As Integer) As Longint
'Declare Function fileTell_(chan As Integer) As Longint
'Declare Function fileSeek_(chan As Integer, newPos As Longint) As Boolean
'Declare Function fileExists_(path As String) As Boolean
'Declare Function fileKill_(path As String) As Boolean
'Declare Function fileRename_(oldPath As String, newPath As String) As Boolean
'Declare Function sysShellExec_(Byref rawCmd As String) As Integer
'Declare Function sysExecCapture_(Byref rawCmd As String) As String
'Declare Function sysEnvironGet_(Byref varName As String) As String
'Declare Sub sysEnvironSet_(Byref exprStr As String

' 1. INICIALIZACIÓN Y BÚSQUEDA DE CANALES (#1..#32)

' Reinicia la tabla de canales al comenzar la ejecución de un script
Sub fileInitAll_()
    For i As Integer = 1 To MAX_FILE_CHANNELS
        g_fileHandles(i) = 0
        g_fileModes(i) = 0
    Next
End Sub

' Devuelve el primer canal lógico libre (#1..#32), o 0 si todos están ocupados
Function fileFreeChannel_() As Integer
    For i As Integer = 1 To MAX_FILE_CHANNELS
        If g_fileHandles(i) = 0 Then Return i
    Next
	
    Print "Too many open files (no free channel)"
    Return 0
End Function

' Valida el canal #n y opcionalmente exige permiso de lectura o escritura
Private Function fileGetHandle_(chan As Integer, needRead As Boolean = False, needWrite As Boolean = False) As Integer
    If chan < 1 Or chan > MAX_FILE_CHANNELS Then
        Print "Bad file number: #"; chan
        Return 0
    End If
    Dim ff As Integer = g_fileHandles(chan)
    If ff = 0 Then
        Print "File channel not open: #"; chan
        Return 0
    End If
    Dim m As Integer = g_fileModes(chan)
	' El modo BINARY (4) permite tanto lectura como escritura
    If needRead Andalso (Cbool(m = 2) Orelse Cbool(m = 3)) Then
        Print "Bad file mode for input on channel #"; chan
        Return 0
    End If
    If needWrite Andalso Cbool(m = 1) Then
        Print "Bad file mode for output on channel #"; chan
        Return 0
    End If
    Return ff
End Function

' 2. APERTURA Y CIERRE DE FICHEROS (OPEN / CLOSE)

Function fileOpen_(filePath As String, modeStr As String, chan As Integer) As Boolean
    If chan < 1 Or chan > MAX_FILE_CHANNELS Then
        'Print "Bad file number: #"; chan
		Print "Invalid file channel (#1..#"; MAX_FILE_CHANNELS; "): "; chan
        Return False
    End If
    If g_fileHandles(chan) <> 0 Then
        Print "File channel already open: #"; chan
        Return False
    End If
    
    Dim ff As Integer = Freefile
    If ff <= 0 Then
        Print "Too many open files (no free channel)"
        Return False
    End If
    
    Dim lowMode As String = Lcase(Trim(modeStr))
    Dim modeCode As Integer = 0
    Dim openErr As Integer = -1
    Select Case lowMode
    Case "input", "i", "r"   : modeCode = 1 : openErr = Open(filePath For Input As #ff)
    Case "output", "o", "w"  : modeCode = 2 : openErr = Open(filePath For Output As #ff)
    Case "append", "a"       : modeCode = 3 : openErr = Open(filePath For Append As #ff)
    Case "binary", "b", "rw" : modeCode = 4 : openErr = Open(filePath For Binary As #ff)
    Case "random"            : modeCode = 5 : openErr = Open(filePath For Random As #ff)
    Case Else
        Print "Invalid file open mode: "; modeStr
        Return False
    End Select
    
    If openErr <> 0 Then
        Print "Cannot open file: "; filePath
        Return False
    End If
    
    g_fileHandles(chan) = ff
    g_fileModes(chan) = modeCode
    Return True
End Function

Sub fileClose_(chan As Integer)
    If chan < 1 Or chan > MAX_FILE_CHANNELS Then
        Print "Invalid file channel in CLOSE: #"; chan
        Exit Sub
    End If
    If g_fileHandles(chan) <> 0 Then
        Close #g_fileHandles(chan)
        g_fileHandles(chan) = 0
        g_fileModes(chan) = 0
    End If
End Sub

Sub fileCloseAll_()
    For i As Integer = 1 To MAX_FILE_CHANNELS
        If g_fileHandles(i) <> 0 Then
            Close #g_fileHandles(i)
            g_fileHandles(i) = 0
            g_fileModes(i) = 0
        End If
    Next
End Sub

' 3. CONSULTAS DE ESTADO Y POSICIONAMIENTO (EOF, LOF, LOC/TELL, SEEK)

Function fileIsEof_(chan As Integer) As Boolean
    Dim ff As Integer = fileGetHandle_(chan)
    If ff = 0 Then Return True
    Return Cbool(Eof(ff))
End Function

Function fileLof_(chan As Integer) As Longint
    Dim ff As Integer = fileGetHandle_(chan)
    If ff = 0 Then Return 0
    Return Lof(ff)
End Function

Function fileTell_(chan As Integer) As Longint
    Dim ff As Integer = fileGetHandle_(chan)
    If ff = 0 Then Return 0
    Return Seek(ff)
End Function

Function fileSeek_(chan As Integer, newPos As Longint) As Boolean
    Dim ff As Integer = fileGetHandle_(chan)
    If ff = 0 Then Return False
    'If newPos < 1 Then newPos = 1
	If newPos < 1 Then
        Print "Illegal file position in SEEK (must be >= 1): "; newPos
        Return False
    End If
    Seek #ff, newPos
    Return True
End Function

' Lectura/escritura binaria de un Double (8 bytes) en posición opcional (>= 1)
Function filePutNum_(chan As Integer, posVal As Longint, numVal As Double) As Boolean
    Dim ff As Integer = fileGetHandle_(chan, False, True)
    If ff = 0 Then Return False
    If posVal > 0 Then
        Put #ff, posVal, numVal
    Else
        Put #ff, , numVal
    End If
    Return True
End Function

Function fileGetNum_(chan As Integer, posVal As Longint, Byref outVal As Double) As Boolean
    Dim ff As Integer = fileGetHandle_(chan, True, False)
    If ff = 0 Then Return False
    outVal = 0
    If posVal > 0 Then
        Get #ff, posVal, outVal
    Else
        Get #ff, , outVal
    End If
    Return True
End Function

' Lectura/escritura binaria de bytes de cadena (en GET lee tantos bytes como Len(bufStr))
Function filePutStr_(chan As Integer, posVal As Longint, sVal As String) As Boolean
    Dim ff As Integer = fileGetHandle_(chan, False, True)
    If ff = 0 Then Return False
    If Len(sVal) = 0 Then Return True
    If posVal > 0 Then
        Put #ff, posVal, sVal
    Else
        Put #ff, , sVal
    End If
    Return True
End Function

Function fileGetStr_(chan As Integer, posVal As Longint, Byref bufStr As String) As Boolean
    Dim ff As Integer = fileGetHandle_(chan, True, False)
    If ff = 0 Then Return False
    If Len(bufStr) = 0 Then Return True
    If posVal > 0 Then
        Get #ff, posVal, bufStr
    Else
        Get #ff, , bufStr
    End If
    Return True
End Function

' 4. OPERACIONES SOBRE EL SISTEMA DE ARCHIVOS (FILEEXISTS, KILL, NAME)

Function fileExists_(filePath As String) As Boolean
    Dim cleanPath As String = Trim(filePath)
    If Len(cleanPath) = 0 Then Return False
    Dim ff As Integer = Freefile
    If Open(cleanPath For Binary Access Read As #ff) = 0 Then
        Close #ff
        Return True
    End If
    Return False
End Function

Function fileKill_(filePath As String) As Boolean
    Dim cleanPath As String = Trim(filePath)
    If Kill(cleanPath) <> 0 Then
        Print "Cannot delete file (KILL): "; cleanPath
        Return False
    End If
    Return True
End Function

Function fileRename_(oldPath As String, newPath As String) As Boolean
    Dim src As String = Trim(oldPath)
    Dim dst As String = Trim(newPath)
    If Name(src, dst) <> 0 Then
        Print "Cannot rename file (NAME): "; src; " -> "; dst
        Return False
    End If
    Return True
End Function


' 5. Comandos Shell, Exec$() y Environ
/' 
'SHELL (sentencia)
'	shell "dir" / shell cmd$	Ejecuta el comando del sistema operativo y devuelve el control al terminar (funciona en Windows, Linux, macOS, BSD, Haiku, MS-DOS, AmigaOS y RISC OS).
'SHELL(...) (función opcional)
'	codigo = shell("comando")	Ejecuta el comando y devuelve su código de salida numérico (0 si tuvo éxito).
'EXEC$(cmd$) (función)
'	salida$ = exec$("ver")	Ejecuta el comando y devuelve toda su salida estándar (stdout) como una cadena String.
'• Sistemas modernos (POSIX / Win32): Usa Open Pipe cmd For Input.
'• MS-DOS (__fb_dos__): Redirige internamente cmd > _ebs_tmp.out, lee el archivo y lo borra.
'• WebAssembly (WASM_WEB): Devuelve "" de forma segura (sin bloquear ni fallar).
'/
' --- Ejecutar comando del sistema y devolver código de salida (SHELL) ---
Function sysShellExec_(Byref rawCmd As String) As Integer
    Dim cmd As String = Trim(rawCmd)
    If Len(cmd) = 0 Then Return 0
#Ifdef WASM_WEB
    Return -1 ' Sin shell de SO en navegador
#Else
    Return Shell(cmd)
#EndIf
End Function

' --- Ejecutar comando y capturar su salida estándar en String (EXEC$) ---
Function sysExecCapture_(Byref rawCmd As String) As String
    Dim cmd As String = Trim(rawCmd)
    If Len(cmd) = 0 Then Return ""
    
#Ifdef WASM_WEB
    Return ""
    
#Elseif Defined(__FB_DOS__) Or Defined(__FB_AMIGA__) Or Defined(__FB_MORPHOS__) Or Defined(__fb_riscos__)
'' MS-DOS no soporta tuberías reales (Open Pipe): simular con archivo temporal
    ' Sistemas sin tuberías anónimas POSIX (MS-DOS, AmigaOS, MorphOS, RISC OS):
    ' Redirigir salida estándar a fichero temporal y leerlo sin depender de Dir()
    Dim tmpFile As String = "_ebstmp.out"
    Dim fNum As Integer = Freefile
    If Open(tmpFile For Input As #fNum) = 0 Then
        Close #fNum
        Kill tmpFile
    End If

    #If Defined(__FB_AMIGA__) Or Defined(__FB_MORPHOS__)
        ' En AmigaDOS/MorphOS la redirección >fichero va justo tras el nombre del comando
        Dim spPos As Integer = Instr(cmd, " ")
        If spPos > 0 Then
            Shell Left(cmd, spPos - 1) & " >" & tmpFile & Mid(cmd, spPos)
        Else
            Shell cmd & " >" & tmpFile
        End If
    #Else
        Shell cmd & " > " & tmpFile
    #EndIf

    Dim outStr As String = ""
    fNum = Freefile
    If Open(tmpFile For Binary Access Read As #fNum) = 0 Then
        Dim fLen As LongInt = Lof(fNum)
        If fLen > 0 Then
            outStr = Space(fLen)
            Get #fNum, 1, outStr
        End If
        Close #fNum
        Kill tmpFile
    End If
    Return outStr
    
#Else
    ' Windows, Linux, macOS, FreeBSD, Haiku, RISC-V, illumos, QNX, Raspberry Pi (Tubería nativa Open Pipe)
    Dim fNum As Integer = Freefile
    Dim outStr As String = ""
    Dim linea As String = ""
    If Open Pipe(cmd For Input As #fNum) = 0 Then
        While Not Eof(fNum)
            Line Input #fNum, linea
            If Len(outStr) > 0 Then outStr &= Chr(10)
            outStr &= linea
        Wend
        Close #fNum
    End If
    Return outStr
#EndIf
End Function

/'
'ENVIRON$(nombre$) (función)
'	ruta$ = environ$("PATH") o usuario$ = environ("USER")	Devuelve el valor de la variable de entorno indicada (o "" si no existe). Funciona igual con o sin el sufijo $.
'ENVIRON "CLAVE=VALOR" (sentencia)
'	environ "MI_APP=1"	Establece o modifica una variable de entorno del proceso actual (utilizada por subprocesos lanzados con SHELL o EXEC$()).
'/
' --- Leer variable de entorno del sistema (ENVIRON$) ---
Function sysEnvironGet_(Byref varName As String) As String
    Dim k As String = Trim(varName)
    If Len(k) = 0 Then Return ""
    Return Environ(k)
End Function

' --- Establecer o modificar variable de entorno (ENVIRON "CLAVE=VALOR") ---
Sub sysEnvironSet_(Byref exprStr As String)
    Dim s As String = Trim(exprStr)
    If Len(s) = 0 Then Exit Sub
#If Not Defined(__FB_MORPHOS__) And Not Defined(__FB_AMIGA__)
    SetEnviron s
#EndIf
End Sub
