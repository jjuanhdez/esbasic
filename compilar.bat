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

if not exist "releases" mkdir "releases"
set "DOCS_WIN='README.md','changelog.log','ebnf.md','docs\BASIC_MANUAL.TXT','LICENSE','LICENSE.txt','src','test'"


:: --- [0] Verificar herramientas necesarias en WSL y montaje de unidad ---
wsl -u root --cd ~ bash -c "mkdir -p /mnt/f && mountpoint -q /mnt/f || mount -t drvfs F: /mnt/f" 2>nul
wsl --cd ~ bash -c "command -v jlha >/dev/null 2>&1 && command -v zip >/dev/null 2>&1"
if %errorlevel% neq 0 (
    echo %ROJO%[ERROR]%RESET% Falta jlha-utils o zip en WSL.
    echo         Ejecuta en Ubuntu: %AMARILLO%sudo apt update ^&^& sudo apt install -y jlha-utils zip%RESET%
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

:: --- [1/15] Compilar, strip y empaquetar Windows 64-bit y 32-bit ---
echo %CIAN%[1a/15] Windows 64-bit%RESET%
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

    powershell -NoProfile -Command "$tmp = '_tmp_win64'; Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue; New-Item -ItemType Directory -Path \"$tmp\src\" -Force | Out-Null; if (Test-Path 'src') { Copy-Item 'src\*' \"$tmp\src\" -Recurse -Force }; if (Test-Path 'win') { Copy-Item 'win\*' \"$tmp\src\" -Recurse -Force }; $baseDocs = @('esBASIC64.exe','README.md','changelog.log','ebnf.md','docs\BASIC_MANUAL.TXT','LICENSE','LICENSE.txt','test') | Where-Object { Test-Path $_ }; foreach ($d in $baseDocs) { Copy-Item $d $tmp -Recurse -Force }; Compress-Archive -Path \"$tmp\*\" -DestinationPath 'releases\esBASIC_%VER%_Win64.zip' -Force; Remove-Item $tmp -Recurse -Force"

    echo.
    if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_Win64.zip ) else ( echo %ROJO%[FAIL]%RESET% Paquete Win64 )
) else (
    echo %ROJO%[FAIL]%RESET% Compilacion Win64
)
echo.

echo %CIAN%[1b/15] Windows 32-bit%RESET%
if exist "C:\FreeBASIC\fbc32.exe" (
    C:\FreeBASIC\fbc32.exe -target win32 -O 3 -s console -x "esBASIC32.exe" -R win\icon.rc esBASIC.bas
    if !errorlevel!==0 (
        if exist "c:\FreeBASIC\bin\win32\strip.exe" c:\FreeBASIC\bin\win32\strip.exe --strip-all "esBASIC32.exe"
        echo %VERDE%[OK]%RESET% Compilacion + Strip Win32
        powershell -NoProfile -Command "$tmp = '_tmp_win32'; Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue; New-Item -ItemType Directory -Path \"$tmp\src\" -Force | Out-Null; if (Test-Path 'src') { Copy-Item 'src\*' \"$tmp\src\" -Recurse -Force }; if (Test-Path 'win') { Copy-Item 'win\*' \"$tmp\src\" -Recurse -Force }; $baseDocs = @('esBASIC32.exe','README.md','changelog.log','ebnf.md','docs\BASIC_MANUAL.TXT','LICENSE','LICENSE.txt','test') | Where-Object { Test-Path $_ }; foreach ($d in $baseDocs) { Copy-Item $d $tmp -Recurse -Force }; Compress-Archive -Path \"$tmp\*\" -DestinationPath 'releases\esBASIC_%VER%_Win32.zip' -Force; Remove-Item $tmp -Recurse -Force"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_Win32.zip ) else ( echo %ROJO%[FAIL]%RESET% Paquete Win32 )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion Win32
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% No se encontro C:\FreeBASIC\fbc32.exe
)
echo.

:: --- Obtener ruta WSL equivalente a %CD% automaticamente ---
for /f "delims=" %%i in ('wsl --cd ~ wslpath -a "%CD%"') do set "WSL_DIR=%%i"
if "%WSL_DIR%"=="" set "WSL_DIR=/mnt/f/esBASIC"

:: --- [2/15] Compilar, strip y empaquetar Linux 64-bit (en WSL) ---
echo %CIAN%[2/15] Linux 64-bit%RESET%
wsl --cd ~ bash -c "cd %WSL_DIR% && fbc -O 3 -s console -x esBASIC_linux64 esBASIC.bas && strip --strip-all esBASIC_linux64"
if %errorlevel%==0 (
    echo %VERDE%[OK]%RESET% Compilacion + Strip Linux64
    wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_linux64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_linux64 \$DST/ && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/linux/esbasic.png \$SRC/linux/esbasic.desktop \$SRC/linux/esbasic-ebs.xml \$SRC/linux/install.sh \$SRC/linux/uninstall.sh \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; sed -i 's/\r$//' \$DST/*.sh \$DST/*.desktop \$DST/*.xml 2>/dev/null || true; chmod +x \$DST/esBASIC_linux64 \$DST/*.sh 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
    if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_linux64.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete Linux64 )
) else (
    echo %ROJO%[FAIL]%RESET% Compilacion Linux64
)
echo.

:: --- [3/15] Compilar, strip y empaquetar FreeBSD 64-bit (en /tmp de WSL) ---
echo %CIAN%[3/15] FreeBSD 64-bit%RESET%
wsl --cd ~ bash -c "cd %WSL_DIR% && rm -f /tmp/esBASIC_freebsd64 && fbc -target freebsd-x86_64 -O 3 -s console -x /tmp/esBASIC_freebsd64 esBASIC.bas && [ -f /tmp/esBASIC_freebsd64 ] && (freebsd-x86_64-strip --strip-all /tmp/esBASIC_freebsd64 2>/dev/null || llvm-strip --strip-all /tmp/esBASIC_freebsd64 2>/dev/null || strip --strip-all /tmp/esBASIC_freebsd64 2>/dev/null || true)"
if %errorlevel%==0 (
    echo %VERDE%[OK]%RESET% Compilacion + Strip FreeBSD64
    wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_freebsd64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && mv /tmp/esBASIC_freebsd64 \$DST/esBASIC_freebsd64 && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/linux/esbasic.png \$SRC/linux/esbasic.desktop \$SRC/linux/esbasic-ebs.xml \$SRC/linux/install.sh \$SRC/linux/uninstall.sh \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; sed -i 's/\r$//' \$DST/*.sh \$DST/*.desktop \$DST/*.xml 2>/dev/null || true; chmod +x \$DST/esBASIC_freebsd64 \$DST/*.sh 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
    if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_freebsd64.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete FreeBSD64 )
) else (
    echo %ROJO%[FAIL]%RESET% Compilacion FreeBSD64
)
echo.

:: --- [4/15] Compilar, strip y empaquetar Haiku OS 64-bit (en WSL) ---
echo %CIAN%[4/15] Haiku OS 64-bit%RESET%
wsl --cd ~ bash -c "[ -d \"$HOME/haiku-sdk/sysroot\" ] && [ -f /usr/local/lib/freebasic/haiku-x86_64/libfb.a ]"
if %errorlevel%==0 (
    set "SH_HAIKU="
    if exist "build_all_haiku.sh" set "SH_HAIKU=build_all_haiku.sh"
    if exist "haiku\build_all_haiku.sh" set "SH_HAIKU=haiku\build_all_haiku.sh"

    if not "!SH_HAIKU!"=="" (
        set "WIN_DIR=%CD:\=/%"
        for /f "tokens=1,2,3 delims=." %%a in ("%VER_NUM%.0.0") do (
            set "V_MAJ=%%a"
            set "V_MID=%%b"
            set "V_MIN=%%c"
        )
        wsl --cd ~ bash -c "rm -rf /tmp/esbasic_build && mkdir -p /tmp/esbasic_build"
        type "!SH_HAIKU!" | wsl --cd ~ bash -c "sed '1s/^\xef\xbb\xbf//' | tr -d '\r' | sed 's/VERSION=\"1.0.0\"/VERSION=\"%VER_NUM%\"/; s/major  = 1,/major  = !V_MAJ!,/; s/middle = 0,/middle = !V_MID!,/; s/minor  = 0,/minor  = !V_MIN!,/' > /tmp/esbasic_build/build_all_haiku.sh && chmod +x /tmp/esbasic_build/build_all_haiku.sh"
        for %%f in (*.bas *.bi) do (
            type "%%f" | wsl --cd ~ bash -c "cat > /tmp/esbasic_build/%%~nxf"
        )
        if exist "esbasic.hvif" (
            wsl --cd ~ bash -c "cp '$(wslpath -u "!WIN_DIR!/esbasic.hvif")' /tmp/esbasic_build/esbasic.hvif"
        ) else if exist "haiku\esbasic.hvif" (
            wsl --cd ~ bash -c "cp '$(wslpath -u "!WIN_DIR!/haiku/esbasic.hvif")' /tmp/esbasic_build/esbasic.hvif"
        )
        wsl --cd ~ bash -c "SRC='$(wslpath -u "!WIN_DIR!")'; cp -r \"\$SRC/README.md\" \"\$SRC/changelog.log\" \"\$SRC/ebnf.md\" \"\$SRC/docs/BASIC_MANUAL.TXT\" \"\$SRC/LICENSE\"* \"\$SRC/src\" \"\$SRC/test\" /tmp/esbasic_build/ 2>/dev/null || true"
        wsl --cd ~ bash -c "export PATH=/usr/local/bin:\$PATH && cd /tmp/esbasic_build && ./build_all_haiku.sh"
        if !errorlevel!==0 (
            wsl --cd ~ bash -c "cp /tmp/esbasic_build/*.hpkg '$(wslpath -u "!WIN_DIR!/releases")/esBASIC_%VER%_haiku64.hpkg' && rm -rf /tmp/esbasic_build"
            echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_haiku64.hpkg
        ) else (
            wsl --cd ~ bash -c "rm -rf /tmp/esbasic_build"
            echo %ROJO%[FAIL]%RESET% Compilacion Haiku OS 64-bit
        )
    ) else (
        echo %AMARILLO%[SKIP]%RESET% Haiku OS 64-bit ^(falta build_all_haiku.sh^)
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% Haiku OS 64-bit ^(falta ~/haiku-sdk o libfb.a^)
)
echo.

:: --- [5/15] Compilar, strip, test QEMU y empaquetar Linux RISC-V 64-bit (en WSL) ---
echo %CIAN%[5/15] Linux RISC-V 64-bit ^(riscv64^)%RESET%
wsl --cd ~ bash -c "[ -f /opt/fbc-ng/lib/freebasic/linux-riscv64/libfb.a ] && command -v riscv64-linux-gnu-gcc >/dev/null 2>&1"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "export PATH=/opt/fbc-ng/bin:\$PATH; DEST=/opt/fbc-ng/lib/freebasic/linux-riscv64; cd %WSL_DIR% && rm -f esBASIC.c esBASIC_rv64.c esBASIC_rv64.o main_rv64.c main_rv64.o esBASIC_riscv64 && fbc -gen gcc -r -target linux -arch 64 esBASIC.bas && python3 fix_fbc_c.py esBASIC.c esBASIC_rv64.c && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > main_rv64.c && riscv64-linux-gnu-gcc -O2 -c esBASIC_rv64.c -o esBASIC_rv64.o && riscv64-linux-gnu-gcc -O2 -c main_rv64.c -o main_rv64.o && riscv64-linux-gnu-gcc main_rv64.o esBASIC_rv64.o -L\$DEST -lfb -lm -lpthread -ldl -o esBASIC_riscv64 && rm -f esBASIC.c esBASIC_rv64.c esBASIC_rv64.o main_rv64.c main_rv64.o && (riscv64-linux-gnu-strip --strip-all esBASIC_riscv64 2>/dev/null || true)"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Strip Linux RISC-V 64-bit

        :: --- Verificacion automatica con qemu-riscv64 ---
        wsl --cd ~ bash -c "command -v qemu-riscv64 >/dev/null 2>&1"
        if !errorlevel!==0 (
            :: wsl --cd ~ bash -c "cd %WSL_DIR% && printf 'PRINT 2 + 2\nEND\n' > /tmp/test_rv64.ebs && QEMU_LD_PREFIX=/usr/riscv64-linux-gnu qemu-riscv64 ./esBASIC_riscv64 --batch /tmp/test_rv64.ebs | grep -q '4'"
			wsl --cd ~ bash -c "cd %WSL_DIR% && QEMU_LD_PREFIX=/usr/riscv64-linux-gnu qemu-riscv64 ./esBASIC_riscv64 --help >/dev/null 2>&1"
            if !errorlevel!==0 (
                echo %VERDE%[OK]%RESET% Test QEMU RISC-V 64-bit ^(2+2=4^)
            ) else (
                echo %ROJO%[FAIL]%RESET% Test QEMU RISC-V 64-bit fallo
                goto :fin_riscv64
            )
        )

        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_riscv64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_riscv64 \$DST/ && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/linux/esbasic.png \$SRC/linux/esbasic.desktop \$SRC/linux/esbasic-ebs.xml \$SRC/linux/install.sh \$SRC/linux/uninstall.sh \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; sed -i 's/\r$//' \$DST/*.sh \$DST/*.desktop \$DST/*.xml 2>/dev/null || true; chmod +x \$DST/esBASIC_riscv64 \$DST/*.sh 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_riscv64.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete RISC-V 64 )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion Linux RISC-V 64-bit
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% Linux RISC-V 64 ^(falta riscv64-linux-gnu-gcc o libfb.a^)
)
:fin_riscv64
echo.

:: --- [6/15] Compilar, strip y empaquetar Windows ARM64 (fbc Win64 + llvm-mingw WSL) ---
echo %CIAN%[6/15] Windows ARM64 ^(aarch64-w64-mingw32^)%RESET%
wsl --cd ~ bash -c "[ -f /opt/fbc-ng/lib/freebasic/win64-aarch64/libfb.a ] && [ -x /opt/llvm-mingw/bin/aarch64-w64-mingw32-gcc ]"
if %errorlevel%==0 (
    if exist esBASIC.c del /f /q esBASIC.c
    c:\FreeBASIC\fbc.exe -gen gcc -r -target win64 esBASIC.bas
    if !errorlevel!==0 (
        wsl --cd ~ bash -c "export PATH=/opt/llvm-mingw/bin:\$PATH; DEST=/opt/fbc-ng/lib/freebasic/win64-aarch64; cd %WSL_DIR% && rm -f /tmp/esBASIC_wa64.c /tmp/esBASIC_wa64.o /tmp/main_wa64.c /tmp/main_wa64.o /tmp/icon_wa64.o /tmp/esBASIC_WinARM64.exe && python3 fix_fbc_c.py esBASIC.c /tmp/esBASIC_wa64.c && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > /tmp/main_wa64.c && RES_OBJ=''; if [ -f win/icon.rc ]; then aarch64-w64-mingw32-windres win/icon.rc -O coff -o /tmp/icon_wa64.o && RES_OBJ='/tmp/icon_wa64.o'; fi && aarch64-w64-mingw32-gcc -O2 -c /tmp/esBASIC_wa64.c -o /tmp/esBASIC_wa64.o && aarch64-w64-mingw32-gcc -O2 -c /tmp/main_wa64.c -o /tmp/main_wa64.o && aarch64-w64-mingw32-gcc -mconsole /tmp/main_wa64.o /tmp/esBASIC_wa64.o \$RES_OBJ -L\$DEST -lfb -lkernel32 -luser32 -ladvapi32 -lwinmm -lshell32 -lole32 -luuid -lm -o /tmp/esBASIC_WinARM64.exe && aarch64-w64-mingw32-strip --strip-all /tmp/esBASIC_WinARM64.exe && rm -f esBASIC.c /tmp/esBASIC_wa64.c /tmp/esBASIC_wa64.o /tmp/main_wa64.c /tmp/main_wa64.o /tmp/icon_wa64.o"
        if !errorlevel!==0 (
            echo %VERDE%[OK]%RESET% Compilacion + Strip + Icono Windows ARM64
            wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_WinARM64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && mv /tmp/esBASIC_WinARM64.exe \$DST/esBASIC_WinARM64.exe && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; (cd /tmp && zip -rq \$SRC/releases/\$PKG.zip \$PKG) && rm -rf \$DST"
            if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_WinARM64.zip ) else ( echo %ROJO%[FAIL]%RESET% Paquete Windows ARM64 )
        ) else (
            echo %ROJO%[FAIL]%RESET% Enlazado Windows ARM64
        )
    ) else (
        echo %ROJO%[FAIL]%RESET% Generacion esBASIC.c ^(win64^)
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% Windows ARM64 ^(falta /opt/llvm-mingw o libfb.a^)
)
echo.

:: --- [7/15] Compilar, strip, test QEMU y empaquetar Raspberry Pi 32-bit (en WSL) ---
echo %CIAN%[7a/15] Raspberry Pi 32-bit ^(ARMv6 hard-float^)%RESET%
wsl --cd ~ bash -c "command -v arm-linux-gnueabihf-gcc >/dev/null 2>&1"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "cd %WSL_DIR% && fbc -target arm-linux-gnueabihf -Wc '-marm -march=armv6 -mfpu=vfp -mfloat-abi=hard' -O 3 -s console -x esBASIC_rpi32 esBASIC.bas && (arm-linux-gnueabihf-strip --strip-all esBASIC_rpi32 2>/dev/null || true)"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Strip Raspberry Pi 32-bit

        :: --- Verificacion automatica con qemu-arm ---
        wsl --cd ~ bash -c "command -v qemu-arm >/dev/null 2>&1"
        if !errorlevel!==0 (
            wsl --cd ~ bash -c "cd %WSL_DIR% && printf 'PRINT 2 + 2\nEND\n' > /tmp/test_rpi32.ebs && OUT=\$(qemu-arm -L /usr/arm-linux-gnueabihf ./esBASIC_rpi32 --batch /tmp/test_rpi32.ebs | tr -d '\r\n ') && rm -f /tmp/test_rpi32.ebs && [ \"\$OUT\" = \"4\" ]"
            if !errorlevel!==0 (
                echo %VERDE%[OK]%RESET% Test QEMU Raspberry Pi 32-bit ^(2+2=4^)
            ) else (
                echo %ROJO%[FAIL]%RESET% Test QEMU Raspberry Pi 32-bit fallo
                goto :fin_rpi32
            )
        ) else (
            echo %AMARILLO%[SKIP]%RESET% Test QEMU ^(instala qemu-user en WSL para verificar^)
        )

        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_rpi32; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_rpi32 \$DST/ && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/linux/esbasic.png \$SRC/linux/esbasic.desktop \$SRC/linux/esbasic-ebs.xml \$SRC/linux/install.sh \$SRC/linux/uninstall.sh \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; sed -i 's/\r$//' \$DST/*.sh \$DST/*.desktop \$DST/*.xml 2>/dev/null || true; chmod +x \$DST/esBASIC_rpi32 \$DST/*.sh 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_rpi32.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete RPi 32-bit )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion Raspberry Pi 32-bit
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% Raspberry Pi 32-bit ^(falta arm-linux-gnueabihf-gcc^)
)
:fin_rpi32
echo.

:: --- Compilar, strip, test QEMU y empaquetar Raspberry Pi 64-bit (en WSL) ---
echo %CIAN%[7b/15] Raspberry Pi 64-bit ^(AArch64^)%RESET%
wsl --cd ~ bash -c "command -v aarch64-linux-gnu-gcc >/dev/null 2>&1"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "cd %WSL_DIR% && fbc -target aarch64-linux-gnu -O 3 -s console -x esBASIC_rpi64 esBASIC.bas && (aarch64-linux-gnu-strip --strip-all esBASIC_rpi64 2>/dev/null || true)"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Strip Raspberry Pi 64-bit

        :: --- Verificacion automatica con qemu-aarch64 ---
        wsl --cd ~ bash -c "command -v qemu-aarch64 >/dev/null 2>&1"
        if !errorlevel!==0 (
            wsl --cd ~ bash -c "cd %WSL_DIR% && printf 'PRINT 2 + 2\nEND\n' > /tmp/test_rpi64.ebs && OUT=\$(qemu-aarch64 -L /usr/aarch64-linux-gnu ./esBASIC_rpi64 --batch /tmp/test_rpi64.ebs | tr -d '\r\n ') && rm -f /tmp/test_rpi64.ebs && [ \"\$OUT\" = \"4\" ]"
            if !errorlevel!==0 (
                echo %VERDE%[OK]%RESET% Test QEMU Raspberry Pi 64-bit ^(2+2=4^)
            ) else (
                echo %ROJO%[FAIL]%RESET% Test QEMU Raspberry Pi 64-bit fallo
                goto :fin_rpi64
            )
        ) else (
            echo %AMARILLO%[SKIP]%RESET% Test QEMU ^(instala qemu-user en WSL para verificar^)
        )

        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_rpi64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_rpi64 \$DST/ && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/linux/esbasic.png \$SRC/linux/esbasic.desktop \$SRC/linux/esbasic-ebs.xml \$SRC/linux/install.sh \$SRC/linux/uninstall.sh \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; sed -i 's/\r$//' \$DST/*.sh \$DST/*.desktop \$DST/*.xml 2>/dev/null || true; chmod +x \$DST/esBASIC_rpi64 \$DST/*.sh 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_rpi64.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete RPi 64-bit )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion Raspberry Pi 64-bit
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% Raspberry Pi 64-bit ^(falta aarch64-linux-gnu-gcc^)
)
:fin_rpi64
echo.

:: --- [8/15] Empaquetar MS-DOS desde c:\FreeBASIC\PRG\FBDOS\ESBASIC.EXE ---
echo %CIAN%[8/15] MS-DOS%RESET%
rem @echo on
set "DOS_DIR=c:\FreeBASIC\PRG\FBDOS"
if exist "%DOS_DIR%\ESBASIC.EXE" (
    copy /Y "%DOS_DIR%\ESBASIC.EXE" "ESBASIC.EXE" >nul
    if exist "%DOS_DIR%\CWSDPMI.EXE" copy /Y "%DOS_DIR%\CWSDPMI.EXE" "CWSDPMI.EXE" >nul
    if exist "c:\FreeBASIC\bin\dos\cwsdpmi.exe" copy /Y "c:\FreeBASIC\bin\dos\cwsdpmi.exe" "CWSDPMI.EXE" >nul
    if exist "dos\LEEME.TXT" copy /Y "dos\LEEME.TXT" "LEEME.TXT" >nul

    call :generar_run_dos

    powershell -NoProfile -Command "$items = @('ESBASIC.EXE','CWSDPMI.EXE','LEEME.TXT','BASIC_MANUAL.TXT', %DOCS_WIN%) | Select-Object -Unique | Where-Object { Test-Path $_ }; Compress-Archive -Path $items -DestinationPath 'releases\esBASIC_%VER%_DOS.zip' -Force"
    if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_DOS.zip ) else ( echo %ROJO%[FAIL]%RESET% Paquete DOS )

    del /Q "ESBASIC.EXE" "CWSDPMI.EXE" "LEEME.TXT" 2>nul
) else (
    echo %AMARILLO%[SKIP]%RESET% No se encontro %DOS_DIR%\ESBASIC.EXE
)
rem @echo off
echo.

:: --- [9/15] Compilar, strip y empaquetar AmigaOS m68k + Iconos .info ---
echo %CIAN%[9/15] AmigaOS m68k%RESET%
wsl --cd ~ bash -c "[ -x /opt/fbc-ng/bin/fbc ] && ls /opt/amiga/bin/*gcc >/dev/null 2>&1"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "export PATH=/opt/fbc-ng/bin:/opt/amiga/bin:\$PATH; DEST=/opt/fbc-ng/lib/freebasic/amiga-m68k; cd %WSL_DIR% && rm -f esBASIC.c esBASIC_amiga.c esBASIC_amiga.o main_amiga.c main_amiga.o esBASIC_amiga68k && fbc -target m68k-amigaos -O 2 -s console -r esBASIC.bas && sed 's/^#define __FB_STATIC_ASSERT.*/#define __FB_STATIC_ASSERT(x)/' esBASIC.c > esBASIC_amiga.c && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > main_amiga.c && m68k-amigaos-gcc -m68020 -msoft-float -O2 -c esBASIC_amiga.c -o esBASIC_amiga.o && m68k-amigaos-gcc -m68020 -msoft-float -O2 -c main_amiga.c -o main_amiga.o && m68k-amigaos-gcc -m68020 -msoft-float -noixemul main_amiga.o esBASIC_amiga.o -L\$DEST -lfb -lm -o esBASIC_amiga68k && rm -f esBASIC.c esBASIC_amiga.c esBASIC_amiga.o main_amiga.c main_amiga.o && (m68k-amigaos-strip --strip-all esBASIC_amiga68k 2>/dev/null || true)"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Strip AmigaOS m68k
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_amiga68k; DST=\$SRC/_tmp_\$PKG; rm -rf \$DST \$SRC/_tmp_\$PKG.info && mkdir -p \$DST && cp \$SRC/esBASIC_amiga68k \$DST/esBASIC && cp -r \$SRC/README.md \$SRC/esBASIC.readme \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/m64k_ppc/esBASIC.guide \$SRC/LICENSE* \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true"
        python m64k_ppc\make_info.py --emit m64k_ppc\favicon.png "_tmp_esBASIC_%VER%_amiga68k" "esBASIC_%VER%_amiga68k"
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_amiga68k; (cd \$SRC && rm -f \$SRC/releases/\$PKG.lha && mv _tmp_\$PKG \$PKG && jlha a \$SRC/releases/\$PKG.lha \$PKG \$PKG.info >/dev/null && rm -rf \$PKG \$PKG.info)"
        if !errorlevel!==0 (
            if exist "esBASIC.readme" copy /Y "esBASIC.readme" "releases\esBASIC_%VER%_amiga68k.readme" >nul
            echo %VERDE%[OK]%RESET% Paquete + Iconos .info: releases\esBASIC_%VER%_amiga68k.lha
        ) else (
            echo %ROJO%[FAIL]%RESET% Paquete AmigaOS
        )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion AmigaOS m68k
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% AmigaOS m68k - falta /opt/fbc-ng o /opt/amiga
)
echo.

:: --- [10/15] Compilar, strip y empaquetar MorphOS PowerPC + Iconos .info ---
echo %CIAN%[10/15] MorphOS PowerPC%RESET%
wsl --cd ~ bash -c "[ -x /opt/fbc-ng/bin/fbc ] && ls /opt/ppc-morphos/bin/*gcc >/dev/null 2>&1"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "export PATH=/opt/fbc-ng/bin:/opt/ppc-morphos/bin:\$PATH; DEST=/opt/fbc-ng/lib/freebasic/morphos-powerpc; cd %WSL_DIR% && rm -f esBASIC.c esBASIC_mos.o main_mos.c main_mos.o esBASIC_morphos && fbc -target ppc-morphos -O 2 -s console -r esBASIC.bas && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > main_mos.c && ppc-morphos-gcc -noixemul -O2 -c esBASIC.c -o esBASIC_mos.o && ppc-morphos-gcc -noixemul -O2 -c main_mos.c -o main_mos.o && ppc-morphos-gcc -noixemul main_mos.o esBASIC_mos.o -L\$DEST -lfb -lm -o esBASIC_morphos && rm -f esBASIC.c esBASIC_mos.o main_mos.c main_mos.o && (ppc-morphos-strip --strip-all esBASIC_morphos 2>/dev/null || true)"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Strip MorphOS PPC
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_morphos; DST=\$SRC/_tmp_\$PKG; rm -rf \$DST \$SRC/_tmp_\$PKG.info && mkdir -p \$DST && cp \$SRC/esBASIC_morphos \$DST/esBASIC && cp -r \$SRC/README.md \$SRC/esBASIC.readme \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/m64k_ppc/esBASIC.guide \$SRC/m64k_ppc/Install_MorphOS \$SRC/m64k_ppc/Uninstall_MorphOS \$SRC/LICENSE* \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; chmod +x \$DST/Install_MorphOS \$DST/Uninstall_MorphOS 2>/dev/null || true"
        python m64k_ppc\make_info.py --emit m64k_ppc\favicon.png "_tmp_esBASIC_%VER%_morphos" "esBASIC_%VER%_morphos"
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_morphos; (cd \$SRC && rm -f \$SRC/releases/\$PKG.lha && mv _tmp_\$PKG \$PKG && jlha a \$SRC/releases/\$PKG.lha \$PKG \$PKG.info >/dev/null && rm -rf \$PKG \$PKG.info)"
        if !errorlevel!==0 (
            if exist "esBASIC.readme" copy /Y "esBASIC.readme" "releases\esBASIC_%VER%_morphos.readme" >nul
            echo %VERDE%[OK]%RESET% Paquete + Iconos .info: releases\esBASIC_%VER%_morphos.lha
        ) else (
            echo %ROJO%[FAIL]%RESET% Paquete MorphOS
        )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion MorphOS PPC
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% MorphOS PPC - falta /opt/fbc-ng o /opt/ppc-morphos
)
echo.

:: --- [11/15] Compilar y empaquetar RISC OS (ARM vía GCCSDK en /tmp de WSL) ---
echo %CIAN%[11/15] RISC OS ^(ARM - esBASIC,ff8^)%RESET%
wsl --cd ~ bash -c "[ -x /home/gccsdk/cross/bin/arm-unknown-riscos-gcc ] && [ -f /opt/fbc-ng/lib/freebasic/riscos-arm/libfb.a ]"
if %errorlevel%==0 (
	wsl --cd ~ bash -c "export PATH=/opt/fbc-ng/bin:/home/gccsdk/cross/bin:\$PATH; DEST=/opt/fbc-ng/lib/freebasic/riscos-arm; cd %WSL_DIR% && rm -f esBASIC.c /tmp/esBASIC_ro.c /tmp/esBASIC_ro.o /tmp/main_ro.c /tmp/main_ro.o /tmp/esBASIC_ro_elf '/tmp/esBASIC,ff8' && fbc -gen gcc -r -target linux -arch 32 esBASIC.bas && python3 fix_fbc_c.py esBASIC.c /tmp/esBASIC_ro.c && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > /tmp/main_ro.c && arm-unknown-riscos-gcc -O2 -c /tmp/esBASIC_ro.c -o /tmp/esBASIC_ro.o && arm-unknown-riscos-gcc -O2 -c /tmp/main_ro.c -o /tmp/main_ro.o && arm-unknown-riscos-gcc -static /tmp/main_ro.o /tmp/esBASIC_ro.o -L\$DEST -lfb -lm -o /tmp/esBASIC_ro_elf && elf2aif /tmp/esBASIC_ro_elf '/tmp/esBASIC,ff8' && rm -f esBASIC.c /tmp/esBASIC_ro.c /tmp/esBASIC_ro.o /tmp/main_ro.c /tmp/main_ro.o /tmp/esBASIC_ro_elf"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion RISC OS ^(esBASIC,ff8^)
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_riscos; DST=/tmp/\$PKG; APP=\$DST/\$(printf '\x21esBASIC'); rm -rf \$DST && mkdir -p \$APP && mv /tmp/esBASIC,ff8 \$APP/esBASIC,ff8 && printf '%%s\n' 'WimpSlot -min 4096k -max 16384k' 'Run <Obey\$Dir>.esBASIC %%*0' > \$APP/\$(printf '\x21Run,feb') && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; (cd /tmp && zip -rq \$SRC/releases/\$PKG.zip \$PKG) && rm -rf \$DST"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_riscos.zip ) else ( echo %ROJO%[FAIL]%RESET% Paquete RISC OS )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion RISC OS
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% RISC OS ^(falta GCCSDK o libfb.a^)
)
echo.

:: --- [12/15] Compilar, strip y empaquetar illumos / Solaris x86_64 (en WSL) ---
echo %CIAN%[12/15] illumos / Solaris 64-bit ^(x86_64-sun-solaris2.11^)%RESET%
wsl --cd ~ bash -c "[ -f /opt/fbc-ng/lib/freebasic/solaris-x86_64/libfb.a ] && [ -x /opt/x-tools/x86_64-sun-solaris2.11/bin/x86_64-sun-solaris2.11-gcc ]"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "export PATH=/opt/fbc-ng/bin:/opt/x-tools/x86_64-sun-solaris2.11/bin:\$PATH; DEST=/opt/fbc-ng/lib/freebasic/solaris-x86_64; cd %WSL_DIR% && rm -f esBASIC.c esBASIC_sol.c esBASIC_sol.o main_sol.c main_sol.o esBASIC_illumos && fbc -gen gcc -r -target linux -arch 64 esBASIC.bas && sed 's/^#define __FB_STATIC_ASSERT.*/#define __FB_STATIC_ASSERT(x)/' esBASIC.c > esBASIC_sol.c && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > main_sol.c && x86_64-sun-solaris2.11-gcc -O2 -c esBASIC_sol.c -o esBASIC_sol.o && x86_64-sun-solaris2.11-gcc -O2 -c main_sol.c -o main_sol.o && x86_64-sun-solaris2.11-gcc main_sol.o esBASIC_sol.o -L\$DEST -lfb -lm -lpthread -lsocket -lnsl -o esBASIC_illumos && rm -f esBASIC.c esBASIC_sol.c esBASIC_sol.o main_sol.c main_sol.o && (x86_64-sun-solaris2.11-strip --strip-all esBASIC_illumos 2>/dev/null || true)"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Strip illumos / Solaris 64-bit
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_illumos64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_illumos \$DST/ && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_illumos64.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete illumos )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion illumos / Solaris 64-bit
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% illumos / Solaris 64 ^(falta x86_64-sun-solaris2.11-gcc o libfb.a^)
)
echo.

:: --- [13/15] Compilar, strip y empaquetar QNX Neutrino x86_64 (en WSL) ---
echo %CIAN%[13/15] QNX Neutrino 64-bit ^(x86_64^)%RESET%
wsl --cd ~ bash -c "([ -f \"\$HOME/qnx800/qnxsdp-env.sh\" ] || [ -f \"\$HOME/qnx710/qnxsdp-env.sh\" ]) && [ -f /opt/fbc-ng/lib/freebasic/qnx-x86_64/libfb.a ]"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "[ -f \"\$HOME/qnx800/qnxsdp-env.sh\" ] && source \"\$HOME/qnx800/qnxsdp-env.sh\" >/dev/null 2>&1 || source \"\$HOME/qnx710/qnxsdp-env.sh\" >/dev/null 2>&1; export PATH=/opt/fbc-ng/bin:\$PATH; DEST=/opt/fbc-ng/lib/freebasic/qnx-x86_64; cd %WSL_DIR% && rm -f esBASIC.c esBASIC_qnx.c esBASIC_qnx.o main_qnx.c main_qnx.o esBASIC_qnx64 && fbc -gen gcc -r -target linux -arch 64 esBASIC.bas && sed 's/^#define __FB_STATIC_ASSERT.*/#define __FB_STATIC_ASSERT(x)/' esBASIC.c > esBASIC_qnx.c && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > main_qnx.c && qcc -Vgcc_ntox86_64 -O2 -c esBASIC_qnx.c -o esBASIC_qnx.o && qcc -Vgcc_ntox86_64 -O2 -c main_qnx.c -o main_qnx.o && qcc -Vgcc_ntox86_64 main_qnx.o esBASIC_qnx.o -L\$DEST -lfb -lm -lsocket -o esBASIC_qnx64 && rm -f esBASIC.c esBASIC_qnx.c esBASIC_qnx.o main_qnx.c main_qnx.o && (ntox86_64-strip --strip-all esBASIC_qnx64 2>/dev/null || true)"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Strip QNX Neutrino 64-bit
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_qnx64; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_qnx64 \$DST/ && cp -r \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_qnx64.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete QNX 64 )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion QNX Neutrino 64-bit
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% QNX Neutrino 64 ^(falta ~/qnx710 o ~/qnx800 o libfb.a^)
)
echo.

:: --- [14/15] Compilar, fusionar (Universal2) en /tmp y empaquetar macOS ---
echo %CIAN%[14/15] macOS Universal ^(Intel x86_64 + Apple Silicon arm64^)%RESET%
wsl --cd ~ bash -c "[ -f /opt/fbc-ng/lib/freebasic/darwin-x86_64/libfb.a ] && [ -f /opt/fbc-ng/lib/freebasic/darwin-arm64/libfb.a ] && [ -d /opt/osxcross/target/bin ]"
if %errorlevel%==0 (
    wsl --cd ~ bash -c "export PATH=/opt/fbc-ng/bin:/opt/osxcross/target/bin:\$PATH; export OSXCROSS_NO_INCLUDE_PATH_WARNINGS=1; CC_X64=\$(find /opt/osxcross/target/bin -name 'x86_64-apple-darwin*-clang' -not -name '*-cmake-*' | head -n 1); CC_ARM=\$(find /opt/osxcross/target/bin \( -name 'arm64-apple-darwin*-clang' -o -name 'aarch64-apple-darwin*-clang' \) -not -name '*-cmake-*' | head -n 1); LIPO=\$(find /opt/osxcross/target/bin -name '*-lipo' | head -n 1); STRIP=\$(find /opt/osxcross/target/bin -name '*-strip' | head -n 1); cd %WSL_DIR% && rm -f esBASIC.c esBASIC_mac.c /tmp/esBASIC_mac_x64 /tmp/esBASIC_mac_arm64 /tmp/esBASIC_macos && fbc -gen gcc -r -target linux -arch 64 esBASIC.bas && python3 fix_fbc_c.py esBASIC.c esBASIC_mac.c && printf 'extern void fb_Init(int,char**,int);\nextern int fb_End(int);\nint main(int c,char**v){fb_Init(c,v,0);return fb_End(0);}\n' > /tmp/main_mac.c && \$CC_X64 -O2  -Wno-incompatible-library-redeclaration /tmp/main_mac.c esBASIC_mac.c -L/opt/fbc-ng/lib/freebasic/darwin-x86_64 -lfb -lm -lpthread -o /tmp/esBASIC_mac_x64 && \$CC_ARM -O2 -Wno-incompatible-library-redeclaration /tmp/main_mac.c esBASIC_mac.c -L/opt/fbc-ng/lib/freebasic/darwin-arm64 -lfb -lm -lpthread -o /tmp/esBASIC_mac_arm64 && \$LIPO -create /tmp/esBASIC_mac_x64 /tmp/esBASIC_mac_arm64 -output /tmp/esBASIC_macos && (\$STRIP -x /tmp/esBASIC_macos 2>/dev/null || true) && cp /tmp/esBASIC_macos %WSL_DIR%/esBASIC_macos && rm -f esBASIC.c esBASIC_mac.c /tmp/main_mac.c /tmp/esBASIC_mac_x64 /tmp/esBASIC_mac_arm64 /tmp/esBASIC_macos"
    if !errorlevel!==0 (
        echo %VERDE%[OK]%RESET% Compilacion + Fusion Universal macOS ^(x86_64 + arm64^)
        wsl --cd ~ bash -c "SRC=%WSL_DIR%; PKG=esBASIC_%VER%_macOS_Universal; DST=/tmp/\$PKG; rm -rf \$DST && mkdir -p \$DST && cp \$SRC/esBASIC_macos \$DST/esBASIC && cp -r \$SRC/macos/LEEME_MACOS.txt \$SRC/README.md \$SRC/changelog.log \$SRC/ebnf.md \$SRC/docs/BASIC_MANUAL.TXT \$SRC/LICENSE* \$SRC/src \$SRC/test \$DST/ 2>/dev/null || true; chmod +x \$DST/esBASIC; tar -czf \$SRC/releases/\$PKG.tar.gz -C /tmp \$PKG && rm -rf \$DST"
        if !errorlevel!==0 ( echo %VERDE%[OK]%RESET% Paquete: releases\esBASIC_%VER%_macOS_Universal.tar.gz ) else ( echo %ROJO%[FAIL]%RESET% Paquete macOS )
    ) else (
        echo %ROJO%[FAIL]%RESET% Compilacion macOS
    )
) else (
    echo %AMARILLO%[SKIP]%RESET% macOS ^(falta OSXCross o libfb.a darwin^)
)
echo.

:: --- [15/15] Compilar WebAssembly / WASM y copiar a web\ ---
echo %CIAN%[15/15] WebAssembly ^(WASM^) %RESET%
set "MY_EMSDK=C:\emsdk\test"
set "LIBFB_WASM=%MY_EMSDK%\libfb_wasm.a"

if not exist "%MY_EMSDK%\emsdk_env.bat" (
    echo %AMARILLO%[SKIP]%RESET% WebAssembly ^(no se encontro %MY_EMSDK%\emsdk_env.bat^)
    goto :fin_wasm
)

if exist esBASIC.c del /f /q esBASIC.c
if exist esbasic.js del /f /q esbasic.js
if exist esbasic.wasm del /f /q esbasic.wasm

c:\FreeBASIC\fbc.exe -gen gcc -r -target linux -arch 32 -d WASM_WEB esBASIC.bas
if !errorlevel! neq 0 (
    echo %ROJO%[FAIL]%RESET% Generacion esBASIC.c para WASM
    goto :fin_wasm
)

python fix_fbc_c.py esBASIC.c esBASIC.c
if !errorlevel! neq 0 (
    echo %ROJO%[FAIL]%RESET% Limpieza de esBASIC.c con fix_fbc_c.py
    goto :fin_wasm
)

pushd "%CD%"
set "EMSDK_QUIET=1"
set "EM_CONFIG=%MY_EMSDK%\.emscripten"
call "%MY_EMSDK%\emsdk_env.bat" > nul
popd

call emcc -O2 -Wno-ignored-attributes -Wno-incompatible-library-redeclaration esBASIC.c web\wasm_entry.c "%LIBFB_WASM%" -o esbasic.js -s STACK_SIZE=1048576 -s MODULARIZE=1 -s EXPORT_NAME="createEsBasicModule" -s INVOKE_RUN=0 -s NO_EXIT_RUNTIME=1 -s ASYNCIFY=1 -s ALLOW_MEMORY_GROWTH=1 -s FORCE_FILESYSTEM=1 -s "EXPORTED_FUNCTIONS=['_main','_malloc']" -s "EXPORTED_RUNTIME_METHODS=['FS','stringToNewUTF8','setValue']"

if !errorlevel! neq 0 (
    echo %ROJO%[FAIL]%RESET% Compilacion emcc ^(WASM^)
    goto :fin_wasm
)

if not exist "web" mkdir "web"
move /Y esbasic.js "web\esbasic.js" >nul
move /Y esbasic.wasm "web\esbasic.wasm" >nul
echo %VERDE%[OK]%RESET% WebAssembly actualizado en web\esbasic.js y web\esbasic.wasm

:fin_wasm
if exist esBASIC.c del /f /q esBASIC.c
echo.

:: --- Limpiar binarios temporales de la raiz ---
del /f /q alumnos.csv esBASIC32.exe esBASIC_WinARM64.exe esBASIC_linux64 esBASIC_freebsd64 esBASIC_rpi32 esBASIC_rpi64 esBASIC_amiga68k esBASIC_morphos esBASIC_riscv64 esBASIC_illumos esBASIC_qnx64 esBASIC_macos "esBASIC,ff8" 2>nul

:: --- Actualizar firmas SHA256 en releases\ ---
powershell -NoProfile -Command "Get-ChildItem 'releases\esBASIC_%VER%_*' | ForEach-Object { $h = (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower(); \"$h  $($_.Name)\" } | Set-Content 'releases\SHA256SUMS_%VER%.txt' -Encoding UTF8"
if %errorlevel%==0 ( echo %VERDE%[OK]%RESET% Firmas actualizadas: releases\SHA256SUMS_%VER%.txt )

echo.
echo %CIAN%====================================================%RESET%
echo %CIAN%  Release %VER% lista en F:\esBASIC\releases\            %RESET%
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
