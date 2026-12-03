## Ejecutar antes de lanzarlo desde WSL:
## sed -i 's/\r$//' install_macos.sh && chmod +x install_macos.sh

#!/usr/bin/env bash
set -e

VERDE='\033[0;92m'
ROJO='\033[0;91m'
CIAN='\033[0;96m'
RESET='\033[0m'

echo -e "${CIAN}=========================================================${RESET}"
echo -e "${CIAN}  Instalador de OSXCross y libfb.a para macOS (Universal)${RESET}"
echo -e "${CIAN}=========================================================${RESET}"
echo ""

# 1. Instalar dependencias de compilacion en Ubuntu/WSL
echo -e "${CIAN}[1/4] Instalando Clang, CMake y herramientas en Ubuntu/WSL...${RESET}"
sudo apt update
sudo apt install -y clang llvm lld cmake git patch python3 libssl-dev \
                    lzma-dev libxml2-dev xz-utils bzip2 cpio zlib1g-dev curl tar

# 2. Clonar y construir OSXCross en /opt/osxcross
OSXCROSS_DIR="/opt/osxcross"
echo -e "${CIAN}[2/4] Preparando OSXCross en ${OSXCROSS_DIR}...${RESET}"

if [ ! -d "${OSXCROSS_DIR}/target/bin" ]; then
    sudo mkdir -p "${OSXCROSS_DIR}"
    sudo chown -R "$(id -u):$(id -g)" "${OSXCROSS_DIR}"

    HOST="github.com"
    ORG="tpoechtrager"
    REPO="osxcross"
    curl -fL "https://${HOST}/${ORG}/${REPO}/archive/refs/heads/master.tar.gz" | tar -xz -C "${OSXCROSS_DIR}" --strip-components=1

    # Descargar SDK empaquetado de macOS (MacOSX12.3.sdk)
    mkdir -p "${OSXCROSS_DIR}/tarballs"
    SDK_ORG="joseluisq"
    SDK_REPO="macosx-sdks"
    SDK_TAG="12.3"
    SDK_FILE="MacOSX12.3.sdk.tar.xz"
    echo "Descargando ${SDK_FILE}..."
    curl -fL "https://${HOST}/${SDK_ORG}/${SDK_REPO}/releases/download/${SDK_TAG}/${SDK_FILE}" \
         -o "${OSXCROSS_DIR}/tarballs/${SDK_FILE}"

    cd "${OSXCROSS_DIR}"
    UNATTENDED=1 ./build.sh
else
    echo "OSXCross ya esta instalado en ${OSXCROSS_DIR}."
fi

export PATH="/opt/osxcross/target/bin:$PATH"
export OSXCROSS_NO_INCLUDE_PATH_WARNINGS=1

# Detectar compiladores reales (excluyendo wrappers *-cmake-clang)
CC_X64=$(find /opt/osxcross/target/bin -name "x86_64-apple-darwin*-clang" ! -name "*-cmake-*" | head -n 1)
AR_X64=$(find /opt/osxcross/target/bin -name "x86_64-apple-darwin*-ar" | head -n 1)
CC_ARM=$(find /opt/osxcross/target/bin \( -name "arm64-apple-darwin*-clang" -o -name "aarch64-apple-darwin*-clang" \) ! -name "*-cmake-*" | head -n 1)
AR_ARM=$(find /opt/osxcross/target/bin \( -name "arm64-apple-darwin*-ar" -o -name "aarch64-apple-darwin*-ar" \) | head -n 1)

if [ -z "${CC_X64}" ] || [ -z "${CC_ARM}" ]; then
    echo -e "${ROJO}[ERROR] No se encontraron los compiladores cruzados de macOS en ${OSXCROSS_DIR}/target/bin.${RESET}"
    exit 1
fi

# 3. Descargar fuentes de FreeBASIC y compilar rtlib para Intel y Apple Silicon
echo -e "${CIAN}[3/4] Compilando libfb.a para macOS (x86_64 + arm64)...${RESET}"
rm -rf /tmp/fbc-src && mkdir -p /tmp/fbc-src
HOST="github.com"; ORG="freebasic"; REPO="fbc"
curl -fL "https://${HOST}/${ORG}/${REPO}/archive/refs/heads/master.tar.gz" | tar -xz -C /tmp/fbc-src --strip-components=1

# Vaciar profile_cycles.c (atributo ELF incompatible con formato Mach-O)
echo "/* stub macOS */" > /tmp/fbc-src/src/rtlib/profile_cycles.c

# 3a. Compilar para macOS Intel (x86_64)
cd /tmp/fbc-src
make rtlib \
    TARGET_OS=darwin \
    TARGET_ARCH=x86_64 \
    CC="${CC_X64} -DDISABLE_NCURSES -DDISABLE_X11 -DDISABLE_FFI -Wno-error" \
    AR="${AR_X64}" \
    ENABLE_LIBFBGFX=0

LIB_X64=$(find /tmp/fbc-src/lib -name "libfb.a" | head -n 1)
sudo mkdir -p /opt/fbc-ng/lib/freebasic/darwin-x86_64
sudo cp "${LIB_X64}" /opt/fbc-ng/lib/freebasic/darwin-x86_64/libfb.a

# 3b. Limpiar solo objetos (conservando lib/fbextra.x) y compilar para Apple Silicon (arm64)
rm -rf /tmp/fbc-src/src/rtlib/obj /tmp/fbc-src/lib/freebasic/darwin-x86_64
make rtlib \
    TARGET_OS=darwin \
    TARGET_ARCH=arm64 \
    CC="${CC_ARM} -DDISABLE_NCURSES -DDISABLE_X11 -DDISABLE_FFI -Wno-error" \
    AR="${AR_ARM}" \
    ENABLE_LIBFBGFX=0

LIB_ARM=$(find /tmp/fbc-src/lib -name "libfb.a" | head -n 1)
sudo mkdir -p /opt/fbc-ng/lib/freebasic/darwin-arm64
sudo cp "${LIB_ARM}" /opt/fbc-ng/lib/freebasic/darwin-arm64/libfb.a

rm -rf /tmp/fbc-src

echo ""
echo -e "${VERDE}[OK] macOS (Intel + Apple Silicon) listo:${RESET}"
ls -lh /opt/fbc-ng/lib/freebasic/darwin-x86_64/libfb.a /opt/fbc-ng/lib/freebasic/darwin-arm64/libfb.a
