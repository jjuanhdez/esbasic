@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

:: --- Configurar colores ANSI ---
for /f %%a in ('powershell -NoProfile -Command "[char]27"') do set "ESC=%%a"
set "VERDE=%ESC%[92m"
set "ROJO=%ESC%[91m"
set "AMARILLO=%ESC%[93m"
set "CIAN=%ESC%[96m"
set "RESET=%ESC%[0m"

:: --- Extraer versión automáticamente desde Const APP_VERSION = "..." ---
for /f "tokens=2 delims==" %%a in ('findstr /C:"APP_VERSION" esBASIC.bas') do (
    for /f "tokens=1 delims= " %%b in ("%%~a") do set "VER_NUM=%%~b" & set "VER=v%%~b"
)
if "%VER%"=="" set "VER_NUM=0.0" & set "VER=v0.0"

:: --- Descomponer versión en major, middle, minor para app_version de Haiku ---
for /f "tokens=1,2,3 delims=." %%a in ("%VER_NUM%.0.0") do (
    set "V_MAJ=%%a"
    set "V_MID=%%b"
    set "V_MIN=%%c"
)

cls
echo %CIAN%====================================================%RESET%
echo %CIAN%  Compilando y empaquetando esBASIC %VER% (Haiku)   %RESET%
echo %CIAN%====================================================%RESET%
echo.

if not exist "dist" mkdir "dist"

:: --- Verificar montaje de unidad F: en WSL ---
wsl -u root --cd ~ bash -c "mkdir -p /mnt/f && mountpoint -q /mnt/f || mount -t drvfs F: /mnt/f" 2>nul

:: --- Verificar entorno SDK de Haiku y librería FreeBASIC ---
wsl --cd ~ bash -c "[ -d \"$HOME/haiku-sdk/sysroot\" ] && [ -f /usr/local/lib/freebasic/haiku-x86_64/libfb.a ]"
if %errorlevel% neq 0 (
    echo %ROJO%[ERROR]%RESET% Falta ~/haiku-sdk/sysroot o /usr/local/lib/freebasic/haiku-x86_64/libfb.a en WSL.
    pause
    exit /b 1
)

:: --- Localizar build_all_haiku.sh ---
set "SH_HAIKU="
if exist "build_all_haiku.sh" set "SH_HAIKU=build_all_haiku.sh"
if exist "haiku\build_all_haiku.sh" set "SH_HAIKU=haiku\build_all_haiku.sh"

if "%SH_HAIKU%"=="" (
    echo %ROJO%[ERROR]%RESET% No se encontro build_all_haiku.sh en la raiz ni en haiku\.
    pause
    exit /b 1
)

:: --- Preparar directorio temporal en WSL y compilar ---
set "WIN_DIR=%CD:\=/%"
echo %CIAN%[1/2] Preparando archivos en WSL (/tmp/esbasic_build)...%RESET%

:: --- Generar/actualizar esbasic.hvif desde SVG si svg2hvif está disponible ---
set "SRC_SVG="
if exist "haiku\esbasic.svg" set "SRC_SVG=haiku/esbasic.svg"
if not defined SRC_SVG if exist "esbasic.svg" set "SRC_SVG=esbasic.svg"
if not defined SRC_SVG if exist "favicon.svg" set "SRC_SVG=favicon.svg"

if defined SRC_SVG (
    wsl --cd ~ bash -c "export PATH=/usr/local/bin:\$PATH && command -v icon2icon >/dev/null 2>&1"
    if !errorlevel!==0 (
        if not exist "haiku" mkdir "haiku"
        wsl --cd ~ bash -c "export PATH=/usr/local/bin:\$PATH && icon2icon '$(wslpath -u "!WIN_DIR!/!SRC_SVG!")' '$(wslpath -u "!WIN_DIR!/haiku/esbasic.hvif")'"
        if !errorlevel!==0 (
            echo %VERDE%[OK]%RESET% Icono haiku\esbasic.hvif actualizado desde !SRC_SVG!.
        ) else (
            echo %AMARILLO%[AVISO]%RESET% icon2icon fallo al convertir !SRC_SVG! ^(se usara el .hvif existente^).
        )
    )
)

wsl --cd ~ bash -c "rm -rf /tmp/esbasic_build && mkdir -p /tmp/esbasic_build"
type "%SH_HAIKU%" | wsl --cd ~ bash -c "sed '1s/^\xef\xbb\xbf//' | tr -d '\r' | sed 's/VERSION=\"1.0.0\"/VERSION=\"%VER_NUM%\"/; s/major  = 1,/major  = %V_MAJ%,/; s/middle = 0,/middle = %V_MID%,/; s/minor  = 0,/minor  = %V_MIN%,/' > /tmp/esbasic_build/build_all_haiku.sh && chmod +x /tmp/esbasic_build/build_all_haiku.sh"

for %%f in (*.bas *.bi) do (
    type "%%f" | wsl --cd ~ bash -c "cat > /tmp/esbasic_build/%%~nxf"
)

if exist "esbasic.hvif" (
    wsl --cd ~ bash -c "cp '$(wslpath -u "!WIN_DIR!/esbasic.hvif")' /tmp/esbasic_build/esbasic.hvif"
    echo %VERDE%[OK]%RESET% Icono esbasic.hvif incluido.
) else if exist "haiku\esbasic.hvif" (
    wsl --cd ~ bash -c "cp '$(wslpath -u "!WIN_DIR!/haiku/esbasic.hvif")' /tmp/esbasic_build/esbasic.hvif"
    echo %VERDE%[OK]%RESET% Icono haiku\esbasic.hvif incluido.
) else (
    echo %AMARILLO%[AVISO]%RESET% No se encontro esbasic.hvif ^(se compilara sin icono vectorial^).
)

wsl --cd ~ bash -c "SRC='$(wslpath -u "!WIN_DIR!")'; cp -r \"\$SRC/README.md\" \"\$SRC/esBASIC.readme\" \"\$SRC/changelog.log\" \"\$SRC/ebnf.md\" \"\$SRC/docs/BASIC_MANUAL.TXT\" \"\$SRC/LICENSE\"* \"\$SRC/src\" \"\$SRC/test\" /tmp/esbasic_build/ 2>/dev/null || true"

echo %CIAN%[2/2] Ejecutando build_all_haiku.sh...%RESET%
wsl --cd ~ bash -c "export PATH=/usr/local/bin:\$PATH && cd /tmp/esbasic_build && ./build_all_haiku.sh"

if %errorlevel%==0 (
    wsl --cd ~ bash -c "cp /tmp/esbasic_build/*.hpkg '$(wslpath -u "!WIN_DIR!/releases")/esBASIC_%VER%_haiku64.hpkg' && rm -rf /tmp/esbasic_build"
    echo.
    echo %VERDE%[OK]%RESET% Paquete generado: dist\esBASIC_%VER%_haiku64.hpkg
    powershell -NoProfile -Command "$f = 'dist\esBASIC_%VER%_haiku64.hpkg'; if (Test-Path $f) { $h = (Get-FileHash $f -Algorithm SHA256).Hash.ToLower(); Write-Host \"SHA256: $h\" }"
) else (
    echo.
    echo %ROJO%[FAIL]%RESET% Error durante la compilacion de Haiku OS 64-bit.
    echo %AMARILLO%Nota:%RESET% Los archivos temporales siguen en /tmp/esbasic_build en WSL para depurar.
)

echo.
pause
exit /b 0
