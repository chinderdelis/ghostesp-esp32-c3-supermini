# Pinout

| Function | With OLED | Without screen |
|---|---|---|
| OLED data (SDA) | GPIO5 | - |
| OLED clock (SCL) | GPIO6 | - |
| OLED I2C address | 0x3C | - |
| Board-to-board link TX / RX (GhostLink) | GPIO0 / GPIO1 | GPIO6 / GPIO7 (GhostESP default) |

On the OLED board the link is moved because GPIO6 drives the screen. The link was not
tested with a second board on either model.
