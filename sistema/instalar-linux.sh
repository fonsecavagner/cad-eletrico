#!/bin/sh
set -e
ORIG="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$HOME/.local/share/cad-eletrico"
mkdir -p "$DEST" "$HOME/.local/share/applications"
cp -r "$ORIG/app" "$ORIG/sistema" "$DEST/"
cat > "$HOME/.local/share/applications/cad-eletrico.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=CAD Elétrico
Exec=sh "$DEST/sistema/iniciar-linux.sh"
Icon=$DEST/app/icon-512.png
Terminal=true
Categories=Graphics;Engineering;
EOF
echo "Instalado. Procure por CAD Elétrico no menu."
