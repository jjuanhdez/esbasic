#!/bin/sh
set -e

if [ "$(id -u)" -ne 0 ]; then
    echo "Este desinstalador requiere permisos de administrador."
    echo "Ejecutalo con: sudo ./uninstall.sh"
    exit 1
fi

echo "Desinstalando es>BASIC..."

rm -f /usr/local/bin/esbasic
rm -rf /usr/local/share/esbasic
rm -f /usr/local/share/pixmaps/esbasic.png
rm -f /usr/local/share/applications/esbasic.desktop
rm -f /usr/local/share/mime/packages/esbasic-ebs.xml

command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database /usr/local/share/applications || true
command -v update-mime-database >/dev/null 2>&1 && update-mime-database /usr/local/share/mime || true

echo "[OK] es>BASIC eliminado del sistema."
