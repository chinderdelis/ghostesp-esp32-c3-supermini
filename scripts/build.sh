#!/usr/bin/env bash
# Build one board and collect the binaries in dist/.
# Usage: ./scripts/build.sh oled|plain
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
board=${1:-}
case $board in
    oled|plain) ;;
    *) echo "usage: $0 oled|plain" >&2; exit 1 ;;
esac
config=$(sed -n "s/^config_$board=//p" upstream.lock)
# shellcheck disable=SC1091
. "${IDF_PATH:-$HOME/esp-idf}/export.sh"
cd GhostESP-src
build=build-$board
mkdir -p "$build"
cp "$config" "$build/sdkconfig.defaults"
printf '# CONFIG_FATFS_USE_DYN_BUFFERS is not set\n# CONFIG_ESP_GDBSTUB_ENABLED is not set\n# build paths and dates are left out of the binaries\nCONFIG_APP_REPRODUCIBLE_BUILD=y\n' >> "$build/sdkconfig.defaults"
rm -f "$build/sdkconfig"
idf.py -B "$build" -D IDF_TARGET=esp32c3 -D SDKCONFIG="$build/sdkconfig" -D SDKCONFIG_DEFAULTS="$build/sdkconfig.defaults" build

out=$root/dist
mkdir -p "$out"
p=$out/supermini-$board
cp "$build/bootloader/bootloader.bin" "$p-bootloader.bin"
cp "$build/partition_table/partition-table.bin" "$p-partitions.bin"
cp "$build/Ghost_ESP_IDF.bin" "$p-firmware.bin"
# merged image, with the offsets and flash settings written by the build
(cd "$build" && python -m esptool --chip esp32c3 merge-bin -o "$p-FULL.bin" "@flash_args")
(cd "$out" && sha256sum "supermini-$board"-*.bin > "SHA256SUMS-$board")
grep -v '^--' "$build/flash_args"
