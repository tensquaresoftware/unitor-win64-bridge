#!/usr/bin/env bash
# Compile the English Windows 11 / Windows MIDI Services user guide.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec "${ROOT}/compile-manual.sh" win11-wms en
