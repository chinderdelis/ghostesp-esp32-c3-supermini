# Tested features

Tested by hand on one board of each type. "Earlier build" means a build made while developing
the fixes, on an older upstream commit or before the release images.

## Release images `v2.2.3-pre4+c3supermini.1`

| Check | OLED | Without screen |
|---|---|---|
| Builds from this repository's scripts | tested | tested |
| Starts from the merged image | tested | tested |
| `GhostNet`, web page, Wi-Fi scan | tested | tested |
| Bluetooth LE scan | tested | tested |
| Ghost animation on the screen | tested | - |
| Installation from the web flasher (served locally) | tested | tested |

The published web flasher (https://ghostesp-c3-supermini.pages.dev) was also tried and works.

## Earlier builds

| Feature | OLED | Without screen |
|---|---|---|
| Join `GhostNet`, web page | tested | tested |
| Chip information and log in the web page | tested | tested |
| Wi-Fi scan | tested | tested |
| Bluetooth LE scan | tested | tested |
| Text and idle animations on the screen | tested | - |
| Board-to-board link with a second board | not tested | not tested |

The other GhostESP features were not tested on these boards.
