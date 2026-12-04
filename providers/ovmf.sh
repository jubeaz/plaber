set -euo pipefail
# https://packages.debian.org/sid/all/ovmf/download

# http://ftp.fr.debian.org/debian/pool/main/e/edk2/ovmf_2025.02-9_all.deb
# https://deb.debian.org/debian/pool/main/e/edk2/ovmf-generic_2026.11+ds-1_all.deb


VERSION="2026.11+ds-1"
PACKAGE="ovmf-generic_${VERSION}_all.deb"
URL="https://deb.debian.org/debian/pool/main/e/edk2"

mkdir -p ./ovmf/tmp
curl -fL \
    -o "./ovmf/tmp/${PACKAGE}" \
    "${URL}/${PACKAGE}"


ar p "./ovmf/tmp/${PACKAGE}" data.tar.xz |
    tar -xJf - -C ./ovmf

rm -rf ./ovmf/tmp