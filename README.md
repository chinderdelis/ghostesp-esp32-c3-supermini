# GhostESP for ESP32-C3 Super Mini (OLED and screenless): firmware and web flasher

Unofficial community build of [GhostESP](https://github.com/GhostESP-Revival/GhostESP) for two
ESP32-C3 Super Mini boards: the one with a 0.42" 72x40 OLED and the one without a screen.

GhostESP is developed by the GhostESP-Revival team and contributors. All of the firmware's
features are their work; this repository adds the OLED support, ready-made images and a web
flasher. It is not affiliated with or endorsed by GhostESP-Revival or Espressif.

- Upstream project: <https://github.com/GhostESP-Revival/GhostESP>
- Documentation: <https://docs.ghostesp.net>
- Web flasher: <https://ghostesp-c3-supermini.pages.dev>
- Upstream pull requests: [#460](https://github.com/GhostESP-Revival/GhostESP/pull/460) and
  [#461](https://github.com/GhostESP-Revival/GhostESP/pull/461) (merged),
  [#463](https://github.com/GhostESP-Revival/GhostESP/pull/463) (OLED, open)

![ESP32-C3 Super Mini with OLED](docs/images/oled.jpg)

## Status

| | |
|---|---|
| Upstream base | `Development-deki` at commit `cbd789f0c` |
| Toolchain | ESP-IDF v6.1 |
| Release | `v2.2.3-pre4+c3supermini.1` |
| Patches | 3, in `patches/` (they matter only for the OLED board) |
| Hardware tested on | one board of each type |

## What it does

- **Both boards:** you can join the `GhostNet` network and use the web page. This needed two
  fixes (less memory used by Wi-Fi, web page log without a screen), now part of GhostESP.
- **OLED board:** status text and animations on the small screen; the ghost is the default
  animation.

What was tested, and on which build, is in [docs/tested-features.md](docs/tested-features.md).
The rest of GhostESP's features are built from upstream as they are.

## Requirements

- An ESP32-C3 Super Mini (4 MB flash) and a USB data cable;
- for the web flasher: Chrome or Edge on a computer;
- for the command line: [esptool](https://github.com/espressif/esptool) 5 or later;
- to build from source: Linux, `git`, Python 3, CMake, Ninja and ESP-IDF v6.1.

## Installation

Writing the full image replaces the firmware and erases the saved settings. To be able to go
back, make a backup first: see [docs/flashing.md](docs/flashing.md).

### From the browser

Open <https://ghostesp-c3-supermini.pages.dev>, plug in the board and press the button for your
board. The two boards use the same chip, so the page cannot tell them apart.

### With esptool

Download `supermini-oled-FULL.bin` (or `supermini-plain-FULL.bin` for the board without a
screen) and the matching `SHA256SUMS-*` file from the
[Releases page](https://github.com/chinderdelis/ghostesp-esp32-c3-supermini/releases), then:

```sh
sha256sum -c --ignore-missing SHA256SUMS-oled
esptool --chip esp32c3 -p /dev/ttyACM0 write-flash 0x0 supermini-oled-FULL.bin
```

### Build from source

```sh
git clone -b v6.1 --depth 1 --recursive https://github.com/espressif/esp-idf.git ~/esp-idf
~/esp-idf/install.sh esp32c3
# CMake and Ninja must be installed too (for example: sudo apt install cmake ninja-build)

git clone https://github.com/chinderdelis/ghostesp-esp32-c3-supermini.git
cd ghostesp-esp32-c3-supermini
./scripts/bootstrap.sh      # clone GhostESP at the locked commit and apply the patches
./scripts/build.sh oled     # or: plain. Binaries and checksums in dist/
./scripts/flash.sh oled     # write the merged image
```

`flash.sh` needs `esptool` on the path: install it with `pip install esptool`, or load the
ESP-IDF environment first with `. ~/esp-idf/export.sh`.

`IDF_PATH` (default `~/esp-idf`) and `PORT` (default `/dev/ttyACM0`) can be overridden.

## Usage

Join the access point `GhostNet` (default password `GhostNet`; change it if others are nearby)
and open <http://192.168.4.1>.

On the serial console (115200 baud) `help` lists the commands. For the OLED:
`statusidle list` shows the animations and `statusidle set <name>` picks one.

Scan or test only networks and devices you own or are authorised to test. The disclaimers of the
[upstream project](https://github.com/GhostESP-Revival/GhostESP#disclaimers) apply.

## Known issues

A Bluetooth scan switches the `GhostNet` network off until you send `stop` or replug the board.
More in [docs/known-issues.md](docs/known-issues.md).

## Repository layout

```text
patches/        OLED support, three patches on top of the locked upstream commit
scripts/        bootstrap.sh, apply-patches.sh, build.sh, flash.sh, deploy-web.sh
web/            web flasher page, published on Cloudflare Pages
docs/           hardware, pinout, flashing, tested features, known issues
upstream.lock   upstream repository, branch, commit, toolchain and board profiles
NOTE.md         project notes (Italian)
LICENSE         GPL-3.0
NOTICE.md       origin of the code
```

`bootstrap.sh` creates `GhostESP-src/` and `build.sh` creates `dist/`; both are ignored by git.

## License

GPL-3.0, the same as GhostESP. See `LICENSE` and `NOTICE.md`.

## Credits

- [GhostESP: Revival](https://github.com/GhostESP-Revival/GhostESP), maintained by
  [jaylikesbunda](https://github.com/jaylikesbunda) with its contributors;
- [Spooks4576](https://github.com/Spooks4576), original GhostESP developer;
- everyone listed in the [upstream credits](https://github.com/GhostESP-Revival/GhostESP#credits);
- [ESP Web Tools](https://github.com/esphome/esp-web-tools), used by the web flasher.

---

## Italiano

Versione non ufficiale di [GhostESP](https://github.com/GhostESP-Revival/GhostESP) per le schede
ESP32-C3 Super Mini, con display OLED da 0,42" e senza schermo. Il firmware è opera degli autori
di GhostESP; qui ci sono il supporto per il display, i file pronti e il flasher dal browser.

Per installare: apri <https://ghostesp-c3-supermini.pages.dev> con Chrome o Edge su un computer,
collega la scheda e scegli il pulsante del tuo modello. Si cancellano il firmware e le
impostazioni presenti: fai prima una copia, come spiegato in
[docs/flashing.md](docs/flashing.md). La scansione Bluetooth spegne la rete `GhostNet`: torna con
il comando `stop` o ricollegando la scheda. Licenza GPL-3.0.
