# Roblox Macro

AutoHotkey v2 script to automate repeated key presses for a Roblox client.

## Requirements
- Windows
- AutoHotkey v2 (https://www.autohotkey.com/)
- If Roblox runs elevated (Administrator), run this script elevated as well.

## Files
- `Roblox Macro.ahk` — main AutoHotkey v2 script
- `.vscode/launch.json` — optional VS Code debug config

## Purpose
Automates repeated key sequences (default: E and W/arrow keys) for configurable steps and cycles.

## Usage
1. Start Roblox and ensure the window title contains "Roblox".
2. Run the script by double-clicking `Roblox Macro.ahk` or press F5 in VS Code with the AutoHotkey debugger.
3. Script activates the Roblox window, performs key sequences, then exits.

## Configuration
Edit `Roblox Macro.ahk`:
- `rounds := 2 * 4` — number of cycles
- `pumpkinSteps := 8` — steps per cycle

Change keys by replacing SendInput lines:
- Up arrow: `SendInput "{Up down}"` / `SendInput "{Up up}"`
- Left arrow: `SendInput "{Left down}"` / `SendInput "{Left up}"`
- Diagonal: send both down then both up.

## Troubleshooting
- If the script can't find the window, run Window Spy to confirm the title and adjust `WinExist` or `SetTitleMatchMode`.
- If key sends are ignored, try `SendInput` (preferred), `SendPlay`, or run the script as Administrator to match Roblox elevation.
- Add small `Sleep` delays (e.g., 30–100 ms) between down/up events for reliability.

## Ethics
Use automation only where allowed by the game's terms of service.

## License
MIT