# Klaro Plasmoid

Quick translation applet for KDE Plasma powered by [Translate Shell](https://www.soimort.org/translate-shell/).

![Screenshot](./preview.png)

## Features
- Automatic source language detection alongside the full Translate Shell language list.
- Optional auto-translate with configurable delay, plus manual trigger via `Ctrl + Enter`.
- Language swap button that keeps the previous translation around for quick reversals.
- Inline error messaging for command failures and a loading indicator while translating.
- Floating copy buttons that appear when hovering each text area.

## Dependencies
- `translate-shell` (`trans`): required for language detection and translation. Available on most Linux distributions.

## Configuration
- **Auto translate**: enable or disable automatic translations in the plasmoid settings.
- **Auto translate delay**: adjustable delay (milliseconds) to avoid firing new translations while the user is typing.

## Usage
1. Open the plasmoid and type in the source area (focus is automatic).
2. If auto translate is enabled, wait for the configured delay; otherwise press `Ctrl + Enter` to translate manually.
3. Use the swap button to flip source and target languages without retyping.
4. Hover either text area and click the copy icon to send its contents to the clipboard.

## Support
- Report issues or contribute at <https://github.com/DenysMb/Klaro-Plasmoid>.
