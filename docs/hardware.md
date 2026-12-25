# Hardware

| | With OLED | Without screen |
|---|---|---|
| Chip | ESP32-C3, 4 MB flash, no PSRAM (extra RAM) | same |
| Screen | 0.42" SSD1306 OLED, 72x40 pixels | none |
| USB | USB-C, the chip's built-in serial port | same |
| Buttons | BOOT, RST | BOOT, RST |
| LEDs | red (power), blue on GPIO8 | not checked |

The firmware does not use the blue LED. BOOT is not used to control the screen.

The 72x40 panel is connected to columns 28 to 99 of the SSD1306 memory.
