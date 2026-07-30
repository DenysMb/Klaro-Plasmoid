# Klaro Plasmoid

Quick translation applet for KDE Plasma powered by [Translate Shell](https://www.soimort.org/translate-shell/).

![Screenshot](./preview.png)

## Features
- Automatic source language detection alongside the full Translate Shell language list.
- Optional auto-translate with configurable delay, plus manual trigger via `Ctrl + Enter`.
- Language swap button that keeps the previous translation around for quick reversals.
- Inline error messaging for command failures and a loading indicator while translating.
- Floating copy buttons that appear when hovering each text area.
- Floating clear buttons that appear when hovering each text area.
- "Keep Open" pin button to prevent the popup from closing when switching windows.
- Automatic target language selection: set your native and favorite languages and the plasmoid picks the right direction.

## Dependencies
- `translate-shell` (`trans`): required for language detection and translation. Available on most Linux distributions.

## Configuration
- **Auto translate**: enable or disable automatic translations in the plasmoid settings.
- **Auto translate delay**: adjustable delay (milliseconds) to avoid firing new translations while the user is typing.
- **Native language**: your first language.
- **Favorite target language**: your preferred language to translate into. When both are set and the source is "Auto", texts detected in your native language are translated to your favorite language; everything else is translated to your native language.

## Usage
1. Open the plasmoid and type in the source area (focus is automatic).
2. If auto translate is enabled, wait for the configured delay; otherwise press `Ctrl + Enter` to translate manually.
3. If you have set a native and favorite language, the target language is chosen automatically based on the detected source language.
4. Use the swap button to flip source and target languages without retyping.
5. Hover either text area and click the copy icon to send its contents to the clipboard, or the clear icon to erase the text.
6. Click the pin icon in the header to keep the popup open while interacting with other windows.

## Support
- Report issues or contribute at <https://github.com/DenysMb/Klaro-Plasmoid>.
