# Known issues

- **A Bluetooth scan switches the `GhostNet` network off.** The chip has too little memory for
  both. Send `stop` on the serial console, or unplug and replug the board. The OLED does not
  say that the network is off.
- **Little free memory on the OLED board:** about 32 KB after start-up, less than without a screen.
- **The multiple-ghost animation leaves the screen edges.** That is how the animation moves.
- **BOOT does not control the screen.**
- **SD card errors in the start-up log** (`mosi not valid`, `SD Card init failed`). The boards
  have no SD card slot; the firmware tries anyway and carries on. It is harmless.

Please report problems with these boards in this repository's issues, not to the upstream project.
