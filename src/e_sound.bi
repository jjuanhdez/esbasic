' e_sound.bi - Sintetizador MML (PLAY) y capa de audio multiplataforma

#Ifndef E_SOUND_BI
#Define E_SOUND_BI

#include once "e_types.bi"

Private Dim Shared g_mmlStopFlag As Integer = 0
Private Dim Shared g_mmlPlaying As Integer = 0

' --- Primitiva portátil de tono (frecuencia en Hz, duración en ms) ---
Private Sub soundTone_(freqHz As Double, durMs As Double)
    If durMs <= 0.0 Or g_mmlStopFlag <> 0 Then Exit Sub
    Dim freq As Integer = Int(freqHz)
    Dim ms As Integer = Int(durMs)
    
    #Ifdef WASM_WEB
        Dim isDelay As Integer = Iif(freq < 20, 1, 0)
        Dim jsTone As String = "if(window.ebsPlayTone) window.ebsPlayTone(" & Str(freq) & "," & Str(ms) & "," & Str(isDelay) & ");"
        emscripten_run_script(Strptr(jsTone))
    #Else
        If freq < 20 Then
            Sleep ms, 1
            Exit Sub
        End If
        #Ifdef __fb_win32__
            If freq >= 37 And freq <= 32767 Then WinBeep_(freq, ms) Else Sleep ms, 1
        #Elseif Defined(__fb_dos__)
            'Sound Culng(freq), (durMs / 1000.0) * 18.2
            If freq >= 20 And freq <= 20000 Then
                Dim divisor As UInteger = 1193180 \ Culng(freq)
                Out &H43, &HB6
                Out &H42, divisor And &HFF
                Out &H42, (divisor Shr 8) And &HFF
                Dim p61 As UByte = Inp(&H61)
                Out &H61, p61 Or 3
                Sleep ms, 1
                Out &H61, p61 And &HFC
            Else
                Sleep ms, 1
            End If
        #Else
            ' Linux / macOS / BSD / Haiku / RPi / Amiga
            Beep : Sleep ms, 1
        #EndIf
    #EndIf
End Sub

' --- Núcleo ejecutor de cadenas MML ---
Private Sub soundExecMmlCore_(Byref mmlRaw As String)
    Static As Integer curOctave = 4
    Static As Integer curLen = 4
    Static As Integer curTempo = 120
    Static As Double  curArtic = 0.875 ' MN = 7/8, ML = 1.0, MS = 0.75
    
    Dim s As String = Ucase(Trim(mmlRaw))
    Dim nLen As Integer = Len(s)
    Dim idx As Integer = 1
    
    While idx <= nLen
        If g_mmlStopFlag <> 0 Then Exit While
        Dim ch As String = Mid(s, idx, 1)
        idx += 1
        
        If ch = " " Or ch = ";" Or ch = "," Then
            Continue While
        Elseif ch = ">" Then
            If curOctave < 6 Then curOctave += 1
        Elseif ch = "<" Then
            If curOctave > 0 Then curOctave -= 1
        Elseif ch = "O" Then
            If idx <= nLen Then
                Dim oVal As Integer = Val(Mid(s, idx, 1))
                If oVal >= 0 And oVal <= 6 Then curOctave = oVal
                idx += 1
            End If
        Elseif ch = "T" Then
            Dim numStr As String = ""
            While idx <= nLen Andalso Mid(s, idx, 1) >= "0" Andalso Mid(s, idx, 1) <= "9"
                numStr &= Mid(s, idx, 1) : idx += 1
            Wend
            Dim tVal As Integer = Val(numStr)
            If tVal >= 32 And tVal <= 255 Then curTempo = tVal
        Elseif ch = "L" Then
            Dim numStr As String = ""
            While idx <= nLen Andalso Mid(s, idx, 1) >= "0" Andalso Mid(s, idx, 1) <= "9"
                numStr &= Mid(s, idx, 1) : idx += 1
            Wend
            Dim lVal As Integer = Val(numStr)
            If lVal >= 1 And lVal <= 64 Then curLen = lVal
        Elseif ch = "M" Andalso idx <= nLen Then
            Dim mMode As String = Mid(s, idx, 1)
            idx += 1
            Select Case mMode
            Case "N" : curArtic = 0.875
            Case "L" : curArtic = 1.0
            Case "S" : curArtic = 0.75
            Case "B", "F" ' MB/MF gestionados en el lanzador
            End Select
        Elseif (ch >= "A" And ch <= "G") Or ch = "P" Or ch = "R" Or ch = "N" Then
            Dim semi As Integer = -1
            Dim isRest As Boolean = (ch = "P" Or ch = "R")
            Dim noteLen As Integer = curLen
            
            If ch = "N" Then
                Dim numStr As String = ""
                While idx <= nLen Andalso Mid(s, idx, 1) >= "0" Andalso Mid(s, idx, 1) <= "9"
                    numStr &= Mid(s, idx, 1) : idx += 1
                Wend
                Dim nMidi As Integer = Val(numStr)
                If nMidi = 0 Then isRest = True Else semi = nMidi - 1
            Elseif Not isRest Then
                Select Case ch
                Case "C" : semi = 0
                Case "D" : semi = 2
                Case "E" : semi = 4
                Case "F" : semi = 5
                Case "G" : semi = 7
                Case "A" : semi = 9
                Case "B" : semi = 11
                End Select
                If idx <= nLen Then
                    Dim acc As String = Mid(s, idx, 1)
                    If acc = "#" Or acc = "+" Then
                        semi += 1 : idx += 1
                    Elseif acc = "-" Then
                        semi -= 1 : idx += 1
                    End If
                End If
                Dim numStr As String = ""
                While idx <= nLen Andalso Mid(s, idx, 1) >= "0" Andalso Mid(s, idx, 1) <= "9"
                    numStr &= Mid(s, idx, 1) : idx += 1
                Wend
                If Len(numStr) > 0 Then
                    Dim lTmp As Integer = Val(numStr)
                    If lTmp >= 1 And lTmp <= 64 Then noteLen = lTmp
                End If
                semi = curOctave * 12 + semi
            Else
                Dim numStr As String = ""
                While idx <= nLen Andalso Mid(s, idx, 1) >= "0" Andalso Mid(s, idx, 1) <= "9"
                    numStr &= Mid(s, idx, 1) : idx += 1
                Wend
                If Len(numStr) > 0 Then
                    Dim lTmp As Integer = Val(numStr)
                    If lTmp >= 1 And lTmp <= 64 Then noteLen = lTmp
                End If
            End If
            
            Dim totalMs As Double = (240000.0 / Cdbl(curTempo)) / Cdbl(noteLen)
            While idx <= nLen Andalso Mid(s, idx, 1) = "."
                totalMs *= 1.5
                idx += 1
            Wend
            
            If isRest Then
                soundTone_(0.0, totalMs)
            Else
                Dim freq As Double = 440.0 * (2.0 ^ (Cdbl(semi - 57) / 12.0))
                Dim soundMs As Double = totalMs * curArtic
                Dim gapMs As Double = totalMs - soundMs
                soundTone_(freq, soundMs)
                If gapMs >= 1.0 Then soundTone_(0.0, gapMs)
            End If
        End If
    Wend
End Sub

#If Not Defined(__fb_dos__) And Not Defined(WASM_WEB) And Not Defined(__fb_amiga__)
    Private Dim Shared g_mmlThread As Any Ptr = 0
    
    Private Sub soundBgWorker_(param As Any Ptr)
        Dim pStr As ZString Ptr = Cast(ZString Ptr, param)
        If pStr <> 0 Then
            Dim mmlCopy As String = *pStr
            Deallocate(pStr)
            soundExecMmlCore_(mmlCopy)
        End If
        g_mmlPlaying = 0
    End Sub
#EndIf

' --- Ejecutor portátil de SOUND freq_hz, dur_ms ---
Sub soundExecTone_(freq As Integer, durMs As Integer)
    #Ifdef WASM_WEB
    Dim jsTone As String = "if(window.ebsPlayTone) window.ebsPlayTone(" & Str(freq) & "," & Str(durMs) & ",0);"
    emscripten_run_script(Strptr(jsTone))
    #Else
    If durMs > 0 Then
        #Ifdef __fb_win32__
        If freq >= 37 And freq <= 32767 Then WinBeep_(freq, durMs) Else Sleep durMs, 1
        #Elseif Defined(__fb_dos__)
        If freq >= 20 And freq <= 20000 Then
            Dim divisor As UInteger = 1193180 \ Culng(freq)
            Out &H43, &HB6
            Out &H42, divisor And &HFF
            Out &H42, (divisor Shr 8) And &HFF
            Dim p61 As UByte = Inp(&H61)
            Out &H61, p61 Or 3
            Sleep durMs, 1
            Out &H61, p61 And &HFC
        Else
            Sleep durMs, 1
        End If
        #Else
        Beep : Sleep durMs, 1
        #EndIf
    End If
    #EndIf
End Sub

' --- Ejecutor portátil de PLAYSOUND archivo$ [, modo$] ---
Sub soundPlayFile_(Byref rawPath As String, Byref rawMode As String)
    Dim sndPath As String = Trim(rawPath)
    Dim modeStr As String = Iif(Len(Trim(rawMode)) > 0, Lcase(Trim(rawMode)), "sync")
    Dim extStr As String = Lcase(Right(sndPath, 4))
    
    #Ifdef __fb_win32__
    ' --- WINDOWS (PlaySoundA para .wav, MCI + MediaPlayer fallback para .mp3 y otros) ---
    If Len(sndPath) = 0 Then
        WinPlaySound_(0, 0, 0)
        WinMciSend_("close e_snd", 0, 0, 0)
    Elseif extStr = ".wav" Then
        Dim flags As Ulong = &H00020000 ' SND_FILENAME
        Select Case modeStr
        Case "async" : flags Or= &H0001 ' SND_ASYNC (no bloquea el programa)
        Case "loop"  : flags Or= &H0009 ' SND_ASYNC Or SND_LOOP
        Case Else    : flags Or= &H0000 ' SND_SYNC (espera a que acabe el sonido)
        End Select
        WinPlaySound_(Strptr(sndPath), 0, flags)
    Else
        ' Convertir a ruta absoluta si es relativa (MCI lo requiere en Windows 10/11)
        Dim absPath As String = sndPath
        If Instr(absPath, ":") = 0 Andalso Left(absPath, 2) <> "\\" Then
            Dim baseDir As String = Curdir
            If Right(baseDir, 1) <> "\" Then baseDir &= "\"
            absPath = baseDir & absPath
        End If

        ' 1er intento: MCI nativo (winmm.dll)
        WinMciSend_("close e_snd", 0, 0, 0)
        Dim openCmd As String = "open """ & absPath & """ type mpegvideo alias e_snd"
        Dim mciErr As Integer = WinMciSend_(Strptr(openCmd), 0, 0, 0)
        If mciErr <> 0 Then
            openCmd = "open """ & absPath & """ alias e_snd"
            mciErr = WinMciSend_(Strptr(openCmd), 0, 0, 0)
        End If
        
        If mciErr = 0 Then
            Dim playCmd As String = "play e_snd"
            If modeStr = "loop" Then
                playCmd &= " repeat"
            Elseif modeStr <> "async" Then
                playCmd &= " wait"
            End If
            WinMciSend_(Strptr(playCmd), 0, 0, 0)
            If modeStr <> "async" And modeStr <> "loop" Then
                WinMciSend_("close e_snd", 0, 0, 0)
            End If
        Else
            ' 2o intento (Fallback moderno Windows MediaPlayer para MP3 con ID3v2/VBR)
            If Dir(absPath) <> "" Then
                Dim psScript As String = _
                    "Add-Type -AssemblyName presentationCore; " & _
                    "$p = New-Object System.Windows.Media.MediaPlayer; " & _
                    "$p.Open([uri]'" & absPath & "'); " & _
                    "Start-Sleep -Milliseconds 150; " & _
                    "$p.Play(); " & _
                    "if ('" & modeStr & "' -ne 'async') { " & _
                    "  while (-not $p.NaturalDuration.HasTimeSpan) { Start-Sleep -Milliseconds 50 }; " & _
                    "  $ms = [int]$p.NaturalDuration.TimeSpan.TotalMilliseconds; " & _
                    "  Start-Sleep -Milliseconds $ms; " & _
                    "}"
                Dim psCmd As String = "powershell -NoProfile -WindowStyle Hidden -Command """ & psScript & """"
                If modeStr = "async" Then
                    Shell "start /b """" " & psCmd
                Else
                    Shell psCmd
                End If
            Else
                Print "Error playing audio file: "; sndPath
            End If
        End If
    End If

    #Elseif Defined(WASM_WEB)
    ' --- WEBASSEMBLY (HTML5 Audio sobre FS virtual o URL) ---
    Dim jsCmd As String = "if(window.ebsPlaySound) window.ebsPlaySound('" & sndPath & "','" & modeStr & "');"
    emscripten_run_script(Strptr(jsCmd))

    #Elseif Defined(__fb_darwin__)
    ' --- macOS (afplay) ---
    If Len(sndPath) = 0 Then
        Shell "killall -q afplay 2>/dev/null"
    Else
        Dim cmd As String = "afplay """ & sndPath & """"
        If modeStr = "async" Then
            Shell cmd & " >/dev/null 2>&1 &"
        Elseif modeStr = "loop" Then
            Shell "while true; do " & cmd & " >/dev/null 2>&1; done &"
        Else
            Shell cmd & " >/dev/null 2>&1"
        End If
    End If

    #Elseif Defined(__fb_dos__)
    ' --- DOS / FreeDOS (solo si wavplay/mpxplay existen en la carpeta) ---
    If Len(sndPath) > 0 Then
        If extStr = ".wav" Andalso Dir("wavplay.exe") <> "" Then
            Shell "wavplay """ & sndPath & """"
        Elseif extStr = ".mp3" Andalso Dir("mpxplay.exe") <> "" Then
            Shell "mpxplay """ & sndPath & """"
        End If
    End If
    
    #Else
    ' --- LINUX y BSD (FreeBSD, OpenBSD, NetBSD) ---
    If Len(sndPath) = 0 Then
        Shell "pkill -f 'aplay|aucat|paplay|pw-play|mpg123|ffplay' 2>/dev/null"
    Else
        Dim safePath As String = """" & sndPath & """"
        Dim cmd As String
        If extStr = ".mp3" Then
            cmd = "(command -v mpg123 >/dev/null && mpg123 -q " & safePath & _
            " || command -v ffplay >/dev/null && ffplay -nodisp -autoexit -loglevel quiet " & safePath & _
            " || mpv --no-video --really-quiet " & safePath & ")"
        Else
            cmd = "(command -v aplay >/dev/null && aplay -q " & safePath & _
            " || command -v aucat >/dev/null && aucat -i " & safePath & _
            " || command -v paplay >/dev/null && paplay " & safePath & _
            " || ffplay -nodisp -autoexit -loglevel quiet " & safePath & ")"
        End If
        If modeStr = "async" Then
            Shell cmd & " >/dev/null 2>&1 &"
        Elseif modeStr = "loop" Then
            Shell "while true; do " & cmd & " >/dev/null 2>&1; done &"
        Else
            Shell cmd & " >/dev/null 2>&1"
        End If
    End If
    #EndIf
End Sub

' --- Punto de entrada público: PLAY mml$ [, modo$] ---
Sub soundPlayMml_(Byref mmlStr As String, Byref modeStr As String = "")
    Dim cleanMml As String = Trim(mmlStr)
    
    ' PLAY "" detiene cualquier melodía en segundo plano
    If Len(cleanMml) = 0 Then
        g_mmlStopFlag = 1
        #Ifdef WASM_WEB
            Dim jsStop As String = "if(window.ebsStopAudio) window.ebsStopAudio();"
            emscripten_run_script(Strptr(jsStop))
        #EndIf
        #If Not Defined(__fb_dos__) And Not Defined(WASM_WEB) And Not Defined(__fb_amiga__)
            If g_mmlThread <> 0 Then
                ThreadWait(g_mmlThread)
                g_mmlThread = 0
            End If
        #EndIf
        Exit Sub
    End If
    
    Dim uMml As String = Ucase(cleanMml)
    Dim uMode As String = Lcase(Trim(modeStr))
    Dim isAsync As Boolean = (uMode = "async") Or (Instr(uMml, "MB") > 0)
    
    ' Si ya hay una melodía sonando en segundo plano, detenerla y esperar a que cierre su hilo
    #If Not Defined(__fb_dos__) And Not Defined(WASM_WEB) And Not Defined(__fb_amiga__)
        If g_mmlThread <> 0 Then
            g_mmlStopFlag = 1
            ThreadWait(g_mmlThread)
            g_mmlThread = 0
        End If
    #EndIf
    g_mmlStopFlag = 0
    
    #If Not Defined(__fb_dos__) And Not Defined(WASM_WEB) And Not Defined(__fb_amiga__)
        If isAsync Then
            Dim buf As ZString Ptr = Allocate(Len(cleanMml) + 1)
            If buf <> 0 Then
                *buf = cleanMml
                g_mmlPlaying = 1
                g_mmlThread = ThreadCreate(@soundBgWorker_, buf)
                If g_mmlThread <> 0 Then Exit Sub
                Deallocate(buf)
                g_mmlPlaying = 0
            End If
        End If
    #EndIf
    
    soundExecMmlCore_(cleanMml)
End Sub

#EndIf
