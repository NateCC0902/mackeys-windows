# MacKeys — macOS-style keyboard for Windows

Make the **Windows key behave like the macOS Command (⌘) key**, while leaving
**Ctrl untouched** (so terminal `Ctrl+C` still works). Includes a one-click
**toggle** to switch between Mac mode and normal Windows — handy for gaming.

Built with [AutoHotkey v2](https://www.autohotkey.com/).

## Requirements

- Windows 10/11
- [AutoHotkey v2](https://www.autohotkey.com/) — `winget install AutoHotkey.AutoHotkey`

## Install

1. Clone or download this repo.
2. Double-click **`MacKeys.ahk`** to start Mac mode.
3. (Optional) Auto-start at login: press `Win+R`, type `shell:startup`, and put a
   shortcut to `MacKeys.ahk` in that folder.

## Switching modes

- **`MacKeysToggle.ahk`** — flips it: if MacKeys is running it closes it
  (→ normal Windows); otherwise it starts it (→ Mac mode). Pin a shortcut to this
  in your Start Menu / taskbar for one-click switching.
- **`Ctrl+Win+Shift+M`** — in-place toggle while MacKeys is running.

## Key bindings

> `Win` acts as **Cmd**. `Ctrl` stays a real Ctrl.

### Clipboard & app shortcuts
| Shortcut | Action |
|----------|--------|
| `Cmd+C` / `V` / `X` | Copy / paste / cut |
| `Cmd+Z` / `Cmd+Shift+Z` | Undo / redo |
| `Cmd+A` | Select all |
| `Cmd+S` `Cmd+F` `Cmd+P` `Cmd+O` | Save / find / print / open |
| `Cmd+N` / `Cmd+Shift+N` | New / new window |
| `Cmd+T` / `Cmd+Shift+T` / `Cmd+W` | New tab / reopen tab / close tab |
| `Cmd+R` | Reload |
| `Cmd+=` `Cmd+-` `Cmd+0` | Zoom in / out / reset |

### Windows & apps
| Shortcut | Action |
|----------|--------|
| `Cmd+Q` | Quit app (Alt+F4) |
| `Cmd+M` / `Cmd+H` | Minimize |
| `Cmd+Tab` | App switcher (hold Win, tap Tab) |
| `` Cmd+` `` | Cycle windows of the same app |

### Text navigation
| Shortcut | Action |
|----------|--------|
| `Cmd+←` / `Cmd+→` | Line start / end |
| `Cmd+↑` / `Cmd+↓` | Document top / bottom |
| `Cmd+Shift+arrows` | Extend selection |
| `Option(Alt)+←` / `→` | Jump word left / right |
| `Cmd+Backspace` | Delete to line start |
| `Option+Backspace` | Delete previous word |
| `Ctrl+A` | Line start (Emacs/readline) |
| `Ctrl+E` / `Ctrl+B` | Line end |

### Browser
| Shortcut | Action |
|----------|--------|
| `Cmd+[` / `Cmd+]` | Back / forward |
| `Cmd+B` | Bold |

## Notes

- `Win+L` (lock) can't be remapped — Windows reserves it at a low level.
- A few Windows shortcuts are intentionally taken over (e.g. `Win+S`, `Win+R`,
  `Win+arrows`). Comment out the relevant line in `MacKeys.ahk` to restore any.

## License

[MIT](LICENSE)
