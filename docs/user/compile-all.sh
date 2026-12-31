#!/usr/bin/env bash
# Compile all four Unitor Win64 Bridge user-manual PDFs.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"${ROOT}/compile-win11-wms-fr.sh"
"${ROOT}/compile-win11-wms-en.sh"
"${ROOT}/compile-win10-virtualmidi-fr.sh"
"${ROOT}/compile-win10-virtualmidi-en.sh"
