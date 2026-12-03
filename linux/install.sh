#!/bin/sh
set -e

if [ "$(id -u)" -ne 0 ]; then
    echo "Este instalador requiere permisos de administrador."
    echo "Ejecutalo con: sudo ./install.sh (o como root en FreeBSD)"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Detectar el binario incluido en el paquete (Linux x64, RISC-V, Raspberry Pi o FreeBSD)
BIN_SRC=""
for candidate in esBASIC_linux64 esBASIC_riscv64 esBASIC_freebsd64 esBASIC_rpi64 esBASIC_rpi32 esbasic; do
    if [ -f "$SCRIPT_DIR/$candidate" ]; then
        BIN_SRC="$SCRIPT_DIR/$candidate"
        break
    fi
done

if [ -z "$BIN_SRC" ]; then
    echo "[ERROR] No se encontro el binario ejecutable de es>BASIC en $SCRIPT_DIR."
    exit 1
fi

echo "Instalando es>BASIC..."

# 1. Instalar ejecutable en /usr/local/bin/esbasic
install -d /usr/local/bin
install -m 755 "$BIN_SRC" /usr/local/bin/esbasic

# 2. Instalar recursos, manuales y ejemplos en /usr/local/share/esbasic
SHARE_DIR="/usr/local/share/esbasic"
install -d "$SHARE_DIR"
for doc in README.md changelog.log ebnf.md BASIC_MANUAL.TXT LICENSE LICENSE.txt; do
    [ -f "$SCRIPT_DIR/$doc" ] && install -m 644 "$SCRIPT_DIR/$doc" "$SHARE_DIR/"
done
[ -d "$SCRIPT_DIR/test" ] && cp -r "$SCRIPT_DIR/test" "$SHARE_DIR/"

# 3. Instalar icono y lanzador de escritorio (.desktop)
if [ -f "$SCRIPT_DIR/esbasic.png" ]; then
    install -d /usr/local/share/pixmaps
    install -m 644 "$SCRIPT_DIR/esbasic.png" /usr/local/share/pixmaps/esbasic.png
fi

if [ -f "$SCRIPT_DIR/esbasic.desktop" ]; then
    install -d /usr/local/share/applications
    install -m 644 "$SCRIPT_DIR/esbasic.desktop" /usr/local/share/applications/esbasic.desktop
fi

# 4. Instalar asociacion MIME para ficheros .ebs
if [ -f "$SCRIPT_DIR/esbasic-ebs.xml" ]; then
    install -d /usr/local/share/mime/packages
    install -m 644 "$SCRIPT_DIR/esbasic-ebs.xml" /usr/local/share/mime/packages/esbasic-ebs.xml
fi

# Actualizar bases de datos del escritorio si estan disponibles
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database /usr/local/share/applications || true
command -v update-mime-database >/dev/null 2>&1 && update-mime-database /usr/local/share/mime || true

echo "[OK] es>BASIC instalado correctamente."
echo "     Ejecutalo desde cualquier terminal con: esbasic archivo.ebs"
