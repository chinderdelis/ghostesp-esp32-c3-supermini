# Flashing

The board appears as `/dev/ttyACM0` on Linux (check with `ls -l /dev/serial/by-id`).
Commands use [esptool](https://github.com/espressif/esptool) 5; on esptool 4 the names use
underscores (`write_flash`).

Replace `<board>` with `oled` or `plain` (without screen).

## If the port does not appear

Hold BOOT, press and release RST, then release BOOT. After writing, press RST to start the
firmware. If the port is still missing, try another cable: some only carry power.

## Back up first

```sh
esptool -p /dev/ttyACM0 read-flash 0 0x400000 supermini-backup.bin
esptool -p /dev/ttyACM0 verify-flash 0 supermini-backup.bin
```

A backup can contain saved passwords. Do not share it.

## Merged image

```sh
sha256sum -c SHA256SUMS-<board>
esptool --chip esp32c3 -p /dev/ttyACM0 write-flash 0x0 supermini-<board>-FULL.bin
```

This erases the settings saved on the board. `sha256sum -c` also expects the three separate
images; add `--ignore-missing` if you downloaded only the merged one.

## Separate images

Writing these keeps the saved settings.

| File | Address |
|---|---|
| `supermini-<board>-bootloader.bin` | 0x0 |
| `supermini-<board>-partitions.bin` | 0x8000 |
| `supermini-<board>-firmware.bin` | 0x10000 |

Flash settings: mode `dio`, size 4 MB, frequency 80 MHz.

## Restore

Restoring a backup with this command was not tried while preparing this repository.

```sh
esptool -p /dev/ttyACM0 write-flash 0 supermini-backup.bin
```
