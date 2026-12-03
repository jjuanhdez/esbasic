rem desde c:\FreeBASIC\build_wasm.bat

@echo off
setlocal

echo ============================================================
echo    COMPILADOR AUTOMATICO DE es>BASIC A WEBASSEMBLY (WASM)
echo ============================================================

:: 1. Rutas de configuracion (ajusta si cambias de carpeta)
set "PROJECT_DIR=%~dp0"
set "FBC_EXE=c:\FreeBASIC\fbc.exe"
set "EMSDK_DIR=C:\emsdk\test"
set "LIBFB_WASM=%EMSDK_DIR%\libfb_wasm.a"

cd /d "%PROJECT_DIR%"

:: 2. Generar codigo C intermedio con FreeBASIC (-target linux -arch 32)
echo [1/4] Generando esbasic.c desde esbasic.bas...
rem "%FBC_EXE%" -gen gcc -r -target linux -arch 32 esbasic.bas
"%FBC_EXE%" -gen gcc -r -target linux -arch 32 -d WASM_WEB esbasic.bas
if errorlevel 1 (
    echo [ERROR] Fallo la generacion de esbasic.c con FreeBASIC.
    pause
    exit /b 1
)

:: 3. Parchear aserciones de tamano de struct y ensamblador x87 en esbasic.c
echo [2/4] Adaptando esbasic.c para arquitectura wasm32...
python -c "import re; s=open('esbasic.c').read(); s=s.replace('#define __FB_STATIC_ASSERT( expr ) extern int __$fb_structsizecheck[(expr) ? 1 : -1]', '#define __FB_STATIC_ASSERT( expr )'); s=re.sub(r'\(\s*double\s+([A-Za-z0-9_$]+)\s*\)\s*\{[^{}]*?\"st\"\s*\)\s*;[^{}]*?\}', lambda m: f'( double {m.group(1)} ) {{ return (int64)({m.group(1)}); }}', s); open('esbasic.c','w').write(s)"
if errorlevel 1 (
    echo [ERROR] Fallo el parcheo de esbasic.c con Python.
    pause
    exit /b 1
)

:: 4. Activar entorno Emscripten (emsdk)
echo [3/4] Activando entorno Emscripten...
set "EM_CONFIG=%EMSDK_DIR%\.emscripten"
call "%EMSDK_DIR%\emsdk_env.bat" > nul

:: 5. Compilar y enlazar a esbasic.js + esbasic.wasm
echo [4/4] Compilando y enlazando esbasic.js y esbasic.wasm...
rem call emcc -O2 -Wno-ignored-attributes -Wno-incompatible-library-redeclaration esbasic.c "%LIBFB_WASM%" -o esbasic.js -s MODULARIZE=1 -s EXPORT_NAME="createEsBasicModule" -s ASYNCIFY=1 -s ALLOW_MEMORY_GROWTH=1 -s FORCE_FILESYSTEM=1 -s EXPORTED_RUNTIME_METHODS="['FS','callMain']"
rem call emcc -O2 -Wno-ignored-attributes -Wno-incompatible-library-redeclaration esbasic.c "%LIBFB_WASM%" -o esbasic.js -s MODULARIZE=1 -s EXPORT_NAME="createEsBasicModule" -s INVOKE_RUN=0 -s NO_EXIT_RUNTIME=1 -s ASYNCIFY=1 -s ALLOW_MEMORY_GROWTH=1 -s FORCE_FILESYSTEM=1 -s EXPORTED_RUNTIME_METHODS="['FS','callMain']"
if exist esbasic.js del /f /q esbasic.js
if exist esbasic.wasm del /f /q esbasic.wasm
rem call emcc -O2 -Wno-ignored-attributes -Wno-incompatible-library-redeclaration esbasic.c "C:\emsdk\test\libfb_wasm.a" -o esbasic.js -s MODULARIZE=1 -s EXPORT_NAME="createEsBasicModule" -s INVOKE_RUN=0 -s NO_EXIT_RUNTIME=1 -s ASYNCIFY=1 -s ALLOW_MEMORY_GROWTH=1 -s FORCE_FILESYSTEM=1 -s "EXPORTED_RUNTIME_METHODS=['FS','callMain']"
rem call emcc -O2 -Wno-ignored-attributes -Wno-incompatible-library-redeclaration esbasic.c wasm_entry.c "%LIBFB_WASM%" -o esbasic.js -s MODULARIZE=1 -s EXPORT_NAME="createEsBasicModule" -s INVOKE_RUN=0 -s NO_EXIT_RUNTIME=1 -s ASYNCIFY=1 -s ALLOW_MEMORY_GROWTH=1 -s FORCE_FILESYSTEM=1 -s "EXPORTED_FUNCTIONS=['_main','_malloc']" -s "EXPORTED_RUNTIME_METHODS=['FS','stringToNewUTF8','setValue']"

call emcc -O2 -Wno-ignored-attributes -Wno-incompatible-library-redeclaration -I. esbasic.c web\wasm_entry.c "%LIBFB_WASM%" -o esbasic.js -s STACK_SIZE=1048576 -s MODULARIZE=1 -s EXPORT_NAME="createEsBasicModule" -s INVOKE_RUN=0 -s NO_EXIT_RUNTIME=1 -s ASYNCIFY=1 -s ALLOW_MEMORY_GROWTH=1 -s FORCE_FILESYSTEM=1 -s "EXPORTED_FUNCTIONS=['_main','_malloc']" -s "EXPORTED_RUNTIME_METHODS=['FS','stringToNewUTF8','setValue']"

rem call emcc -O2 -Wno-ignored-attributes -Wno-incompatible-library-redeclaration esbasic.c "%LIBFB_WASM%" -o esbasic.js -s MODULARIZE=1 -s EXPORT_NAME="createEsBasicModule" -s INVOKE_RUN=0 -s NO_EXIT_RUNTIME=1 -s ASYNCIFY=1 -s ALLOW_MEMORY_GROWTH=1 -s FORCE_FILESYSTEM=1 -s "EXPORTED_FUNCTIONS=['_main','_malloc']" -s "EXPORTED_RUNTIME_METHODS=['FS','stringToNewUTF8','setValue']"
if errorlevel 1 (
    echo [ERROR] Fallo la compilacion con emcc.
    pause
    exit /b 1
)

echo.
echo ============================================================
echo   COMPILACION WASM COMPLETADA CON EXITO
echo   Archivos generados: esbasic.js y esbasic.wasm
echo ============================================================
echo.
echo Para probarlo en el navegador, ejecuta en esta carpeta:
echo   python -m http.server 8080
echo Y abre http://localhost:8080/web/ide.html
echo.
pause
