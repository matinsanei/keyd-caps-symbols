# keyd-caps-symbols

Turn **Caps Lock** into a hold-only symbol layer on Linux, with
[keyd](https://github.com/rvaiya/keyd).

Caps Lock stops being a toggle. Hold it and the letter keys type programming
symbols. Release it and the keyboard is normal again. No sticky mode, no double
press, and no Shift for brackets, braces or quotes.

![Keyboard diagram: hold Caps Lock, then press a key](assets/keyboard.svg)

## The gesture

| Step | Do this | Result |
|------|---------|--------|
| 1 | Press **Caps Lock** and keep it down | The symbol layer is on. Nothing is typed. |
| 2 | Press a key, for example **E** | You get `(` |
| 3 | Release **Caps Lock** | The layer is off. The next key is normal. |

A short tap of Caps Lock does nothing. It does not turn on Caps Lock.

## Why

- Reaching `(` `)` `{` `}` `[` `]` needs Shift plus a number row or right-hand
  keys. This hurts the right pinky.
- Caps Lock is a wide, easy key that almost nobody needs as a toggle.

## How it works

keyd runs below X11 and Wayland, so the layer works in every application:
editors, terminals, browsers and the text console.

## Install

```bash
git clone https://github.com/matinsanei/keyd-caps-symbols
cd keyd-caps-symbols
./install.sh
```

Or by hand:

```bash
sudo apt install keyd
sudo mkdir -p /etc/keyd
sudo cp default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
sudo keyd.rvaiya reload
```

## Symbol map

Hold **Caps Lock**, then press a key.

### Left hand

| Key | Symbol | Key | Symbol |
|-----|--------|-----|--------|
| Q   | `@`    | A   | `!`    |
| W   | `#`    | S   | `$`    |
| E   | `(`    | D   | `%`    |
| R   | `*`    | F   | `)`    |
| T   | `&`    | G   | `'`    |
| V   | `{`    | Z   | `~`    |
| B   | `?`    | X   | `^`    |
|     |        | C   | `_`    |

### Right hand

| Key | Symbol | Key | Symbol |
|-----|--------|-----|--------|
| Y   | `\|`   | U   | `=`    |
| I   | `+`    | O   | `}`    |
| P   | `\`    | H   | `:`    |
| J   | `-`    | K   | `[`    |
| L   | `;`    | N   | `"`    |
| M   | `]`    |     |        |

### Number row

| Key | Symbol | Key | Symbol |
|-----|--------|-----|--------|
| 1   | `!`    | 2   | `@`    |
| 3   | `#`    | 4   | `$`    |
| 5   | `%`    | 6   | `^`    |
| 7   | `&`    | 8   | `*`    |
| 9   | `(`    | 0   | `)`    |

The keys `,` `.` `/` `;` and the space bar keep their normal behavior inside
the layer.

## Notes

- Use a **US English** keyboard layout while typing code. The symbols are
  defined for the US layout.
- Change the map in `/etc/keyd/default.conf`, then run
  `sudo keyd.rvaiya reload`.
- Never write a symbol as a keysym name like `parenleft`: keyd 2.5 does not
  accept that. Use the literal symbol, e.g. `e = (`.
- If a broken config locks your keyboard, press
  `Backspace` + `Esc` + `Enter` together. keyd stops.

## Tested on

- Ubuntu 26.04, GNOME (Wayland), keyd 2.5.0
- Laptop internal keyboard (AT Translated Set 2 keyboard)

## License

MIT
