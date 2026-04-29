#!/usr/bin/env bash
set -euo pipefail

VERSION=${1:-1.0.0}
PKG="simple-stt_${VERSION}_all"

echo "Building $PKG.deb..."

rm -rf "/tmp/$PKG"
mkdir -p "/tmp/$PKG/DEBIAN"
mkdir -p "/tmp/$PKG/usr/bin"
mkdir -p "/tmp/$PKG/usr/share/doc/simple-stt"

install -m 755 src/simple-stt "/tmp/$PKG/usr/bin/simple-stt"
install -m 755 src/simple-stt-stop "/tmp/$PKG/usr/bin/simple-stt-stop"
install -m 755 src/simple-stt-setup "/tmp/$PKG/usr/bin/simple-stt-setup"
install -m 644 README.md "/tmp/$PKG/usr/share/doc/simple-stt/README.md"

python3 - "$VERSION" debian/control "/tmp/$PKG/DEBIAN/control" <<'PY'
from pathlib import Path
import sys

version = sys.argv[1]
src = Path(sys.argv[2]).read_text()
Path(sys.argv[3]).write_text(src.replace('Version: 1.0.0', f'Version: {version}', 1))
PY

dpkg-deb --build --root-owner-group "/tmp/$PKG" "${PKG}.deb"
chmod 644 "${PKG}.deb"
echo "Built: ${PKG}.deb"
