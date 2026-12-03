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

cls
echo %CIAN%====================================================%RESET%
echo %CIAN%  Compilando y empaquetando esBASIC %VER%            %RESET%
echo %CIAN%====================================================%RESET%
echo.

if not exist "dist" mkdir "dist"
set "DOCS_WIN='README.md','esBASIC.readme','changelog.log','ebnf.md','docs\BASIC_MANUAL.TXT','LICENSE','LICENSE.txt','src','test'"

:: --- [0] Verificar herramientas necesarias en WSL y montaje de unidad ---
wsl -u root --cd ~ bash -c "mkdir -p /mnt/f && mountpoint -q /mnt/f || mount -t drvfs F: /mnt/f" 2>nul
wsl --cd ~ bash -c "command -v jlha >/dev/null 2>&1"
if %errorlevel% neq 0 (
    echo %ROJO%[ERROR]%RESET% Falta jlha-utils en WSL.
    echo         Ejecuta en Ubuntu: %AMARILLO%sudo apt update ^&^& sudo apt install -y jlha-utils%RESET%
    pause
    exit /b 1
)

:: --- Actualizar version en esBASIC.readme, BASIC_MANUAL.TXT y esBASIC.guide ---
if exist "esBASIC.readme" (
    powershell -NoProfile -Command "(Get-Content 'esBASIC.readme') -replace '^Version:.*', 'Version:      %VER_NUM%' | Set-Content 'esBASIC.readme' -Encoding ASCII"
)
if exist "docs\BASIC_MANUAL.TXT" (
    powershell -NoProfile -Command "(Get-Content 'docs\BASIC_MANUAL.TXT') -replace 'es>BASIC v[0-9\.]+ - MANUAL DE REFERENCIA', 'es>BASIC %VER% - MANUAL DE REFERENCIA' | Set-Content 'docs\BASIC_MANUAL.TXT' -Encoding ASCII"
)
if exist "m64k_ppc\esBASIC.guide" (
    powershell -NoProfile -Command "$d = Get-Date -Format 'dd.MM.yyyy'; $s = [char]36; (Get-Content 'm64k_ppc\esBASIC.guide') -replace ('^@' + [char]92 + $s + 'VER: esBASIC\.guide.*'), ('@' + $s + 'VER: esBASIC.guide %VER_NUM% (' + $d + ')') -replace 'es>BASIC v[0-9\.]+', 'es>BASIC %VER%' | Set-Content 'm64k_ppc\esBASIC.guide' -Encoding Default"
)

:: --- [1/14] Compilar, strip y empaquetar Windows 64-bit y 32-bit ---
echo %CIAN%[1/14] Windows 64-bit%RESET%
c:\FreeBASIC\fbc.exe -target win64 -O 3 -s console -x "esBASIC64.exe" -R win\icon.rc esBASIC.bas
if %errorlevel%==0 (
    if exist "c:\FreeBASIC\bin\win64\strip.exe" c:\FreeBASIC\bin\win64\strip.exe --strip-all "esBASIC64.exe"
    echo %VERDE%[OK]%RESET% Compilacion + Strip Win64
    echo.

    powershell -NoProfile -ExecutionPolicy Bypass -File validar_tests.ps1
    if !errorlevel! neq 0 (
        echo %ROJO%[ABORTADO]%RESET% Hay tests fallidos. Corrige los errores antes de empaquetar.
        pause
        exit /b 1
    )

    powershell -NoProfile -Command "$tmp = '_tmp_win64'; Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue; New-Item -ItemType Directory -Path \"$tmp\src\" -Force | Out-Null; if (Test-Path 'src') { Copy-Item 'src\*' \"$tmp\src\" -Recurse -Force }; if (Test-Path 'win') { Copy-Item 'win\*' \"$tmp\src\" -Recurse -Force }; $baseDocs = @('esBASIC64.exe','README.md','esBASIC.readme','changelog.log','ebnf.md','docs\BASIC_MANUAL.TXT','LICENSE','LICENSE.txt','test') | Where-Object { Test-Path $_ }; foreach ($d in $baseDocs) { Copy-Item $d $tmp -Recurse -Force }; Compress-Archive -Path \"$tmp\*\" -DestinationPath 'dist\esBASIC_%VER%_Win64.zip' -Force; Remove-Item $tmp -Recurse -Force"

    echo.
    if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: dist\esBASIC_%VER%_Win64.zip ) else ( echo %ROJO%[FAIL]%RESET% Paquete Win64 )
) else (
    echo %ROJO%[FAIL]%RESET% Compilacion Win64
)
echo.



:: --- Obtener ruta WSL equivalente a %CD% automaticamente ---
for /f "delims=" %%i in ('wsl --cd ~ wslpath -a "%CD%"') do set "WSL_DIR=%%i"
if "%WSL_DIR%"=="" set "WSL_DIR=/mnt/f/esBASIC"

:: --- [2/14] Compilar, strip y empaquetar Linux 64-bit (en WSL) ---
echo %CIAN%[2/14] Linux 64-bit%RESET%
wsl --cd ~ bash -c "cd %WSL_DIR% && fbc -O 3 -s console -x esBASIC_linux64 esBASIC.bas && strip --strip-all esBASIC_linux64"
if %errorlevel%==0 (
    echo %VERDE%[OK]%RESET% Compilacion + Strip Linux64
    wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_linux64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_linux64 \$DST/ && cp -r \$SRC/README.md \$SRC/esBASIC.readme \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/linux/esbasic.png \$SRC/linux/esbasic.desktop \$SRC/linux/esbasic-ebs.xml \$SRC/linux/install.sh \$SRC/linux/uninstall.sh \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; sed -i 's/\r$//' \$DST/*.sh \$DST/*.desktop \$DST/*.xml 2>/dev/null || true; chmod +x \$DST/esBASIC_linux64 \$DST/*.sh 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
    if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: dist\esBASIC_%VER%_linux64.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete Linux64 )
) else (
    echo %ROJO%[FAIL]%RESET% Compilacion Linux64
)
echo.


:: --- [10/14] Compilar, strip y empaquetar Linux RISC-V 64-bit (en WSL) ---
echo %CIAN%[10/14] Linux RISC-V 64-bit ^(riscv64^)%RESET%
wsl --cd ~ bash -c "[ -f /opt/fbc-ng/lib/freebasic/linux-riscv64/libfb.a ] && command -v riscv64-linux-gnu-gcc >/dev/null 2>&1"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "export PATH=/opt/fbc-ng/bin:\$PATH; DEST=/opt/fbc-ng/lib/freebasic/linux-riscv64; cd %WSL_DIR% && rm -f esBASIC.c esBASIC_rv64.c esBASIC_rv64.o main_rv64.c main_rv64.o esBASIC_riscv64 && fbc -gen gcc -r -target linux -arch 64 esBASIC.bas && sed 's/^#define __FB_STATIC_ASSERT.*/#define __FB_STATIC_ASSERT(x)/' esBASIC.c > esBASIC_rv64.c && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > main_rv64.c && riscv64-linux-gnu-gcc -O2 -c esBASIC_rv64.c -o esBASIC_rv64.o && riscv64-linux-gnu-gcc -O2 -c main_rv64.c -o main_rv64.o && riscv64-linux-gnu-gcc main_rv64.o esBASIC_rv64.o -L\$DEST -lfb -lm -lpthread -ldl -o esBASIC_riscv64 && rm -f esBASIC.c esBASIC_rv64.c esBASIC_rv64.o main_rv64.c main_rv64.o && (riscv64-linux-gnu-strip --strip-all esBASIC_riscv64 2>/dev/null || true)"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Strip Linux RISC-V 64-bit
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_riscv64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_riscv64 \$DST/ && cp -r \$SRC/README.md \$SRC/esBASIC.readme \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/linux/esbasic.png \$SRC/linux/esbasic.desktop \$SRC/linux/esbasic-ebs.xml \$SRC/linux/install.sh \$SRC/linux/uninstall.sh \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; sed -i 's/\r$//' \$DST/*.sh \$DST/*.desktop \$DST/*.xml 2>/dev/null || true; chmod +x \$DST/esBASIC_riscv64 \$DST/*.sh 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: dist\esBASIC_%VER%_riscv64.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete RISC-V 64 )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion Linux RISC-V 64-bit
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% Linux RISC-V 64 ^(falta riscv64-linux-gnu-gcc o libfb.a^)
)
echo.


:: --- Limpiar binarios temporales de la raiz ---
del /f /q alumnos.csv esBASIC32.exe esBASIC_linux64 esBASIC_freebsd64 esBASIC_rpi32 esBASIC_rpi64 esBASIC_amiga68k esBASIC_morphos 2>nul

:: --- Actualizar firmas SHA256 en dist\ ---
powershell -NoProfile -Command "Get-ChildItem 'dist\esBASIC_%VER%_*' | ForEach-Object { $h = (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower(); \"$h  $($_.Name)\" } | Set-Content 'dist\SHA256SUMS_%VER%.txt' -Encoding UTF8"
if %errorlevel%==0 ( echo %VERDE%[OK]%RESET% Firmas actualizadas: dist\SHA256SUMS_%VER%.txt )

echo.
echo %CIAN%====================================================%RESET%
echo %CIAN%  Release %VER% lista en F:\esBASIC\dist\            %RESET%
echo %CIAN%====================================================%RESET%
pause
exit /b 0

:generar_run_dos
set "SRC_TEST=%~dp0test"
if not exist "%DOS_DIR%" mkdir "%DOS_DIR%"
if not exist "%DOS_DIR%\TEST" mkdir "%DOS_DIR%\TEST"
if exist "%SRC_TEST%\*.ebs" (
    del /Q "%DOS_DIR%\TEST\*.ebs" 2>nul
    copy /Y "%SRC_TEST%\*.ebs" "%DOS_DIR%\TEST\" >nul
)

set "RUN_BAT=%DOS_DIR%\_RUN.BAT"
> "%RUN_BAT%" echo @echo off
>> "%RUN_BAT%" echo echo === INICIO TESTS DOS === ^> TEST_DOS.LOG
for %%F in ("%DOS_DIR%\TEST\*.ebs") do (
    >> "%RUN_BAT%" echo echo [TEST] %%~nxF [%%~nxsF]
    >> "%RUN_BAT%" echo echo === %%~nxF [%%~nxsF] === ^>^> TEST_DOS.LOG
    >> "%RUN_BAT%" echo ESBASIC.EXE --batch TEST\%%~nxsF ^>^> TEST_DOS.LOG
)
>> "%RUN_BAT%" echo echo === FIN TESTS DOS === ^>^> TEST_DOS.LOG

if exist "%RUN_BAT%" echo %VERDE%[OK]%RESET% Generado %RUN_BAT%
goto :eof



rem sudo mount -t drvfs F: /mnt/f
rem sudo mkdir -p /mnt/f
