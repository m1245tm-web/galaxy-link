# Galaxy Link

![Galaxy Link logo](GalaxyLink-logo.svg)

Galaxy Link is a small Windows launcher for pairing and mirroring a Samsung Galaxy Tab A9 with scrcpy over Android Wireless Debugging.

## Features

- English interface with a dark blue theme.
- Automatic discovery of the Wireless Debugging connection through ADB mDNS.
- First-time pairing with an IP address, pairing port, and pairing code.
- One-click ADB connection and scrcpy launch.
- Opens Android Developer options after a connection is available.
- Audio routing choices: computer, computer and tablet, or muted.
- Opens Windows sound settings to choose the computer output device.

## Use

1. On the tablet, enable Developer options and Wireless debugging.
2. Keep the tablet and PC on the same Wi-Fi network.
3. Run `GalaxyLink.bat`.
4. Use **Discover device** or enter the connection details manually.
5. For the first connection, use **Pair tablet** with the pairing code shown on the tablet.
6. Select **Connect and mirror**.

The app expects `adb.exe` and `scrcpy.exe` from the official scrcpy Windows release in the same folder.

## Credits

This project uses scrcpy and Android Debug Bridge components. See the official scrcpy project for source, licensing, and releases:

https://github.com/Genymobile/scrcpy
## Credits

Developed by Arabic_Developer with assistance from ChatGPT.
