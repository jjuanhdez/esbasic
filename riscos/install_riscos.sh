## Ejecutar antes de lanzarlo desde WSL:
## sed -i 's/\r$//' ~/install_riscos.sh && chmod +x ~/install_riscos.sh && ~/install_riscos.sh

#!/usr/bin/env bash
set -e

VERDE='\033[0;92m'
ROJO='\033[0;91m'
CIAN='\033[0;96m'
RESET='\033[0m'

# Limpiar el envoltorio temporal de makeinfo si el script termina o falla
cleanup() {
    sudo rm -f /usr/local/bin/makeinfo
}
trap cleanup EXIT

echo -e "${CIAN}====================================================${RESET}"
echo -e "${CIAN}  Instalador de GCCSDK y libfb.a para RISC OS (ARM) ${RESET}"
echo -e "${CIAN}====================================================${RESET}"
echo ""

# 1. Instalar dependencias para compilar GCCSDK y FreeBASIC rtlib
echo -e "${CIAN}[1/4] Instalando dependencias en Ubuntu/WSL...${RESET}"
sudo apt update
sudo apt install -y build-essential subversion autoconf automake libtool \
                    autogen help2man bison flex gperf texinfo m4 \
                    libgmp-dev libmpfr-dev libmpc-dev curl tar xz-utils zip

# 2. Descargar y compilar GCCSDK (arm-unknown-riscos-gcc + elf2aif)
echo -e "${CIAN}[2/4] Preparando GCCSDK en /home/gccsdk/cross...${RESET}"
if [ ! -x "/home/gccsdk/cross/bin/arm-unknown-riscos-gcc" ]; then
    sudo mkdir -p /home/gccsdk
    sudo chown -R "$(id -u):$(id -g)" /home/gccsdk

    if [ ! -d "/home/gccsdk/gcc4/.svn" ]; then
        cd /home/gccsdk
        svn co svn://svn.riscos.info/gccsdk/trunk/gcc4 gcc4
    fi

    # Predescargar ppl-1.2.tar.gz desde Debian (evita error 403 en bugseng.com)
    mkdir -p /home/gccsdk/gcc4/srcdir.orig
    if [ ! -s "/home/gccsdk/gcc4/srcdir.orig/ppl-1.2.tar.gz" ]; then
        echo "Descargando PPL 1.2 desde mirror de Debian..."
        D1="deb.debian.org"
        D2="debian/pool/main/p/ppl"
        D3="ppl_1.2.orig.tar.xz"
        rm -rf /tmp/ppl.tar.xz /tmp/ppl_tmp && mkdir -p /tmp/ppl_tmp
        curl -fL "https://${D1}/${D2}/${D3}" -o /tmp/ppl.tar.xz
        tar -xJf /tmp/ppl.tar.xz -C /tmp/ppl_tmp
        tar -czf /home/gccsdk/gcc4/srcdir.orig/ppl-1.2.tar.gz -C /tmp/ppl_tmp .
        rm -rf /tmp/ppl.tar.xz /tmp/ppl_tmp
    fi

    # Envoltorio temporal para ignorar errores de texinfo 7.x en GCC 4.7
    printf '#!/bin/sh\nexit 0\n' | sudo tee /usr/local/bin/makeinfo >/dev/null
    sudo chmod +x /usr/local/bin/makeinfo

    cd /home/gccsdk/gcc4
    if [ ! -f "gccsdk-params" ]; then
        ./build-world || true
    fi
    ./build-world

    sudo rm -f /usr/local/bin/makeinfo
else
    echo "GCCSDK ya esta instalado en /home/gccsdk/cross."
fi

export PATH="/home/gccsdk/cross/bin:$PATH"

# 3. Descargar fuentes de FreeBASIC y compilar rtlib para RISC OS (UnixLib, monohilo, ANSI)
echo -e "${CIAN}[3/4] Descargando FreeBASIC y compilando libfb.a para RISC OS...${RESET}"
rm -rf /tmp/fbc-src && mkdir -p /tmp/fbc-src
HOST="github.com"
ORG="freebasic"
REPO="fbc"
URL_FB="https://${HOST}/${ORG}/${REPO}/archive/refs/heads/master.tar.gz"

curl -fL "${URL_FB}" -o /tmp/fbc-master.tar.gz
tar -xzf /tmp/fbc-master.tar.gz -C /tmp/fbc-src --strip-components=1
rm -f /tmp/fbc-master.tar.gz

# Aplicar stubs POSIX para funciones especificas del kernel Linux
cat << 'EOF' > /tmp/fbc-src/src/rtlib/linux/io_mouse.c
#include "../fb.h"
int fb_ConsoleGetMouse(int *x, int *y, int *z, int *buttons, int *clip)
{
    if (x) *x = -1; if (y) *y = -1; if (z) *z = -1; if (buttons) *buttons = -1; if (clip) *clip = 0;
    return fb_ErrorSetNum(FB_RTERROR_ILLEGALFUNCTIONCALL);
}
int fb_ConsoleSetMouse(int x, int y, int cursor, int clip)
{
    (void)x; (void)y; (void)cursor; (void)clip;
    return fb_ErrorSetNum(FB_RTERROR_ILLEGALFUNCTIONCALL);
}
EOF

cat << 'EOF' > /tmp/fbc-src/src/rtlib/linux/io_multikey.c
#include "../fb.h"
int fb_ConsoleMultikey(int scancode)
{
    (void)scancode;
    return FB_FALSE;
}
EOF

cat << 'EOF' > /tmp/fbc-src/src/rtlib/linux/sys_portio.c
#include "../fb.h"
int fb_hIn(unsigned short port) { (void)port; return 0; }
int fb_hOut(unsigned short port, unsigned char value) { (void)port; (void)value; return 0; }
EOF

cat << 'EOF' > /tmp/fbc-src/src/rtlib/unix/sys_fmem.c
#include "../fb.h"
size_t fb_hGetAvailPhysMem(void)
{
    return 16 * 1024 * 1024;
}
EOF
cp /tmp/fbc-src/src/rtlib/unix/sys_fmem.c /tmp/fbc-src/src/rtlib/linux/sys_fmem.c

cd /tmp/fbc-src
make rtlib \
    TARGET_OS=linux \
    TARGET_ARCH=arm \
    CC="arm-unknown-riscos-gcc -std=gnu99 -D__linux__ -DDISABLE_NCURSES -DDISABLE_PTHREAD -DDISABLE_X11 -DCRTSCTS=0 -D'getpgid(x)=getpgrp()' -Wno-error" \
    AR=arm-unknown-riscos-ar \
    ENABLE_LIBFBGFX=0

# 4. Instalar libfb.a en /opt/fbc-ng
echo -e "${CIAN}[4/4] Instalando libfb.a en /opt/fbc-ng/lib/freebasic/riscos-arm/...${RESET}"
LIB_PATH=$(find /tmp/fbc-src -name "libfb.a" | head -n 1)

if [ -z "${LIB_PATH}" ]; then
    echo -e "${ROJO}[ERROR] No se genero libfb.a para RISC OS.${RESET}"
    exit 1
fi

DEST_DIR="/opt/fbc-ng/lib/freebasic/riscos-arm"
sudo mkdir -p "${DEST_DIR}"
sudo cp "${LIB_PATH}" "${DEST_DIR}/libfb.a"

rm -rf /tmp/fbc-src

echo ""
echo -e "${VERDE}[OK] RISC OS listo. Ruta instalada:${RESET}"
ls -lh "${DEST_DIR}/libfb.a"
/home/gccsdk/cross/bin/arm-unknown-riscos-gcc --version | head -n 1
