#!/usr/bin/env bash
# Compile one Unitor Win64 Bridge user-manual PDF with Typst.
# Usage (from repo root or this directory):
#   docs/user/compile-manual.sh win11-wms fr
#   docs/user/compile-manual.sh win11-wms en
#   docs/user/compile-manual.sh win10-virtualmidi fr
#   docs/user/compile-manual.sh win10-virtualmidi en
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${ROOT}/../.." && pwd)"
CMAKE_LISTS="${REPO_ROOT}/CMakeLists.txt"

EDITION="${1:-}"
LANG_CODE="${2:-}"

if [[ -z "${EDITION}" || -z "${LANG_CODE}" ]]; then
  echo "Usage: $0 <win11-wms|win10-virtualmidi> <fr|en>" >&2
  exit 1
fi

case "${EDITION}" in
  win11-wms)
    MANUAL_VERSION="1.3"
    if [[ "${LANG_CODE}" == "fr" ]]; then
      SRC_NAME="Unitor-Win64-Bridge-Win11-WMS-Guide-Utilisateur.typ"
      OUT_NAME="Unitor-Win64-Bridge-Win11-WMS-Guide-Utilisateur.pdf"
    elif [[ "${LANG_CODE}" == "en" ]]; then
      SRC_NAME="Unitor-Win64-Bridge-Win11-WMS-User-Guide.typ"
      OUT_NAME="Unitor-Win64-Bridge-Win11-WMS-User-Guide.pdf"
    else
      echo "Error: language must be fr or en" >&2
      exit 1
    fi
    ;;
  win10-virtualmidi)
    MANUAL_VERSION="1.1"
    if [[ "${LANG_CODE}" == "fr" ]]; then
      SRC_NAME="Unitor-Win64-Bridge-Win10-virtualMIDI-Guide-Utilisateur.typ"
      OUT_NAME="Unitor-Win64-Bridge-Win10-virtualMIDI-Guide-Utilisateur.pdf"
    elif [[ "${LANG_CODE}" == "en" ]]; then
      SRC_NAME="Unitor-Win64-Bridge-Win10-virtualMIDI-User-Guide.typ"
      OUT_NAME="Unitor-Win64-Bridge-Win10-virtualMIDI-User-Guide.pdf"
    else
      echo "Error: language must be fr or en" >&2
      exit 1
    fi
    ;;
  *)
    echo "Error: edition must be win11-wms or win10-virtualmidi" >&2
    exit 1
    ;;
esac

if ! command -v typst >/dev/null 2>&1; then
  echo "Error: typst is not installed." >&2
  exit 1
fi

PRODUCT_VERSION="$(
  sed -n 's/^[[:space:]]*VERSION[[:space:]]\{1,\}\([^[:space:]]*\).*/\1/p' "${CMAKE_LISTS}" | head -n1
)"
if [[ -z "${PRODUCT_VERSION}" ]]; then
  echo "Error: could not read VERSION from ${CMAKE_LISTS}" >&2
  exit 1
fi
REVISION_DATE="$(date +%d/%m/%Y)"

OUT_DIR="${ROOT}/PDF"
mkdir -p "${OUT_DIR}"
SRC="${ROOT}/Source/${SRC_NAME}"
OUT="${OUT_DIR}/${OUT_NAME}"

typst compile \
  --root "${ROOT}" \
  --font-path "${ROOT}/Fonts" \
  --ignore-system-fonts \
  --input "product-version=${PRODUCT_VERSION}" \
  --input "revision-date=${REVISION_DATE}" \
  --input "manual-version=${MANUAL_VERSION}" \
  "${SRC}" \
  "${OUT}"

echo "Wrote ${OUT} (product ${PRODUCT_VERSION}, manual ${MANUAL_VERSION}, revision ${REVISION_DATE})"
ls -lh "${OUT}"
