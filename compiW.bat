@echo off
setlocal enabledelayedexpansion

:: --- Configurar colores ANSI ---
for /f %%a in ('powershell -NoProfile -Command "[char]27"') do set "ESC=%%a"
set "VERDE=%ESC%[92m"
set "ROJO=%ESC%[91m"
set "CIAN=%ESC%[96m"
set "RESET=%ESC%[0m"

:: --- Extraer versión automáticamente desde Const APP_VERSION = "..." ---
for /f "tokens=2 delims==" %%a in ('findstr /C:"APP_VERSION" esBASIC.bas') do (
    for /f "tokens=1 delims= " %%b in ("%%~a") do set "VER=v%%~b"
)
if "%VER%"=="" set "VER=v0.0"


echo %CIAN%====================================================%RESET%
echo %CIAN%  Compilando y empaquetando esBASIC %VER%            %RESET%
echo %CIAN%====================================================%RESET%
echo.

if not exist "dist" mkdir "dist"
set "DOCS_WIN='README.md','changelog.log','ebnf.md','BASIC_MANUAL.TXT','LICENSE','LICENSE.txt','src','test'"

:: --- 1. Compilar, strip y empaquetar Windows 64-bit ---
c:\FreeBASIC\fbc.exe -target win64 -O 3 -s console -x "esBASIC64.exe" esBASIC.bas
if %errorlevel%==0 (
    if exist "c:\FreeBASIC\bin\win64\strip.exe" c:\FreeBASIC\bin\win64\strip.exe --strip-all "esBASIC64.exe"
    echo %VERDE%[OK]%RESET% Compilacion + Strip Win64
	
rem 	powershell -NoProfile -ExecutionPolicy Bypass -File validar_tests.ps1
rem 	if !errorlevel! neq 0 (
rem 		echo %ROJO%[ABORTADO]%RESET% Hay tests fallidos. Corrige los errores antes de empaquetar.
rem 		pause
rem 		exit /b 1
rem 	)

    powershell -NoProfile -Command "$items = @('esBASIC64.exe', %DOCS_WIN%) | Where-Object { Test-Path $_ }; Compress-Archive -Path $items -DestinationPath 'dist\esBASIC_%VER%_Win64.zip' -Force"
    if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: dist\esBASIC_%VER%_Win64.zip ) else ( echo %ROJO%[FAIL]%RESET% Paquete Win64 )
) else (
    echo %ROJO%[FAIL]%RESET% Compilacion Win64
)
echo.

echo.
echo %CIAN%====================================================%RESET%
echo %CIAN%  ¡Release %VER% lista en F:\esBASIC\dist\ !          %RESET%
echo %CIAN%====================================================%RESET%
pause
