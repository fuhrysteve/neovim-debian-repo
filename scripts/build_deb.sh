#!/usr/bin/env bash
set -euo pipefail

VERSION="$1"
ARCH="$2"

# Map architecture to release asset suffix
if [[ "$ARCH" == "amd64" ]]; then
  SUFFIX="linux64"
elif [[ "$ARCH" == "arm64" ]]; then
  SUFFIX="linux-arm64"
else
  echo "Unsupported architecture: $ARCH"
  exit 1
fi

echo "Building Neovim $VERSION for $ARCH"

curl -LO "https://github.com/neovim/neovim/releases/download/${VERSION}/nvim-${SUFFIX}.tar.gz"
tar xzf "nvim-${SUFFIX}.tar.gz"
mkdir -p "deb-${ARCH}/DEBIAN"
mkdir -p "deb-${ARCH}/opt/nvim"

cat <<EOF > "deb-${ARCH}/DEBIAN/control"
Package: neovim
Version: ${VERSION#v}
Section: editors
Priority: optional
Architecture: ${ARCH}
Maintainer: Stephen Fuhry <you@example.com>
Description: Neovim text editor packaged for Debian
Homepage: https://neovim.io
EOF

cp -r nvim-${SUFFIX}/* "deb-${ARCH}/opt/nvim/"
dpkg-deb --build "deb-${ARCH}" "output/neovim_${VERSION#v}_${ARCH}.deb"

echo "✅ Built output/neovim_${VERSION#v}_${ARCH}.deb"

