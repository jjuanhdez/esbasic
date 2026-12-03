## Ejecutar antes de lanzarlo desde WSL:
## sed -i 's/\r$//' install_riscv64.sh && chmod +x install_riscv64.sh

## Si no está instalado:
## sudo apt update && sudo apt install -y qemu-user
## instala el emulador de espacio de usuario qemu-riscv64, que permite 
## ejecutar binarios nativos de RISC-V 64-bit directamente sobre tu PC x86_64 
## usando las librerías dinámicas cruzadas que ya tienes en /usr/riscv64-linux-gnu

#!/usr/bin/env bash
set -e

VERDE='\033[0;92m'
ROJO='\033[0;91m'
CIAN='\033[0;96m'
RESET='\033[0m'

echo -e "${CIAN}====================================================${RESET}"
echo -e "${CIAN}  Instalador de Toolchain y libfb.a para RISC-V 64  ${RESET}"
echo -e "${CIAN}====================================================${RESET}"
echo ""

# 1. Instalar compilador cruzado y utilidades
echo -e "${CIAN}[1/4] Instalando paquetes necesarios en Ubuntu/WSL...${RESET}"
sudo apt update
sudo apt install -y gcc-riscv64-linux-gnu binutils-riscv64-linux-gnu curl tar make

# 2. Descargar código fuente de FreeBASIC (URL dividida para evitar recortes)
echo -e "${CIAN}[2/4] Descargando fuentes de FreeBASIC...${RESET}"
rm -rf /tmp/fbc-src && mkdir -p /tmp/fbc-src

HOST="github.com"
ORG="freebasic"
REPO="fbc"
URL="https://${HOST}/${ORG}/${REPO}/archive/refs/heads/master.tar.gz"

echo "Descargando desde: ${URL}"
curl -fL "${URL}" -o /tmp/fbc-master.tar.gz
tar -xzf /tmp/fbc-master.tar.gz -C /tmp/fbc-src --strip-components=1
rm -f /tmp/fbc-master.tar.gz

# 3. Compilar rtlib pasando -DDISABLE_NCURSES directamente en CFLAGS
echo -e "${CIAN}[3/4] Compilando libfb.a (modo ANSI puro) para riscv64-linux-gnu...${RESET}"
cd /tmp/fbc-src
make rtlib \
    TARGET=riscv64-linux-gnu \
    CC=riscv64-linux-gnu-gcc \
    AR=riscv64-linux-gnu-ar \
    ENABLE_LIBFBGFX=0 \
    CFLAGS="-O2 -DDISABLE_NCURSES"

# 4. Instalar y verificar libfb.a en /opt/fbc-ng
echo -e "${CIAN}[4/4] Instalando libfb.a en /opt/fbc-ng/lib/freebasic/linux-riscv64/...${RESET}"
LIB_PATH=$(find /tmp/fbc-src -name "libfb.a" | head -n 1)

if [ -z "${LIB_PATH}" ]; then
    echo -e "${ROJO}[ERROR] No se generó libfb.a correctamente.${RESET}"
    exit 1
fi

# Verificar que no quedaron símbolos de termcap/ncurses
if riscv64-linux-gnu-nm "${LIB_PATH}" | grep -q "tgetent"; then
    echo -e "${ROJO}[ERROR] libfb.a sigue referenciando ncurses/termcap.${RESET}"
    exit 1
fi

DEST_DIR="/opt/fbc-ng/lib/freebasic/linux-riscv64"
sudo mkdir -p "${DEST_DIR}"
sudo cp "${LIB_PATH}" "${DEST_DIR}/libfb.a"

# Limpiar temporales
rm -rf /tmp/fbc-src

echo ""
echo -e "${VERDE}[OK] Instalación completada y verificada sin dependencias de ncurses:${RESET}"
ls -lh "${DEST_DIR}/libfb.a"
