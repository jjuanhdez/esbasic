' e_error.bi
' Manejo centralizado de errores en tiempo de ejecución.

' g_evalError indica que se ha producido un error durante la evaluación.
' g_evalErrorMsg guarda el último mensaje para depuración y para futuros
' bloques TRY / CATCH.

Dim Shared As Integer g_currStmt = 0
Dim Shared As Boolean g_evalError = False
Dim Shared As String g_evalErrorMsg : g_evalErrorMsg = ""

' evalError_: Registra un error de ejecución, lo muestra una sola vez
' y marca la sentencia actual para finalizar el programa.
Sub evalError_(errorMsg As String)
    ' Evitar mensajes duplicados cuando el error se propaga por llamadas
    ' recursivas de evaluate() o evalFuncRef_().
    If g_evalError Then Exit Sub
    
    g_evalError = True
    g_evalErrorMsg = errorMsg
    
    Color 12: Print "Runtime error: "; errorMsg
    Color 7
    ' Fuerza la finalización del intérprete tras terminar la sentencia actual.
    g_currStmt = 99999999
End Sub

' evalHasError_: Indica si hay un error pendiente.
Function evalHasError_() As Boolean
    Return g_evalError
End Function

' evalClearError_: Elimina el estado de error. Útil para un futuro
' TRY / CATCH, REPL o recuperación controlada.
Sub evalClearError_()
    g_evalError = False
    g_evalErrorMsg = ""
End Sub

' evalGetErrorMsg_: Devuelve el último mensaje de error registrado.
Function evalGetErrorMsg_() As String
    Return g_evalErrorMsg
End Function

