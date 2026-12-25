#!/usr/bin/env bash
# Write the merged image at address 0. This erases the settings saved on the board.
# Usage: ./scripts/flash.sh oled|plain
set -euo pipefail
cd "$(dirname "$0")/.."
case ${1:-} in
    oled|plain) ;;
    *) echo "usage: $0 oled|plain" >&2; exit 1 ;;
esac
esptool --chip esp32c3 -p "${PORT:-/dev/ttyACM0}" write-flash 0x0 "dist/supermini-$1-FULL.bin"
