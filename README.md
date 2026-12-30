# Blood FX

Makes your windows wobble when you drag them. For Windows 11, 64-bit.

![The Blood FX window in its two modes](assets/screenshot.png)

- **Wobbly**: classic bounce
- **Jelly**: extra loose

One small file, no drivers, no admin rights, no internet access. Windows' own compositor does the bending, so it stays light: about 3% of one processor core while you drag a small window, about 15% for a very large one, and nothing the rest of the time.

## Get it

Download `BloodFX.exe` from the [latest release](https://github.com/Guernica4u/blood-fx/releases/latest) and run it. Its window opens, and the wobble is on.
Closing the window leaves it running; right-click the icon by the clock to quit.
It only starts with Windows if you switch that on.

The file isn't signed, so Windows may warn you the first time: choose "More info", then "Run anyway".

**To remove it**, switch off "Start with Windows", quit it from the icon by the clock, and delete the file. If you used `Install.cmd`, run `Uninstall.cmd`.

## Good to know

- Resizing, apps running as administrator, and windows that draw their own transparency stay stiff.
- Video inside a wobbling window plays at about 20 pictures a second until it settles.
- If Blood FX is ever killed mid-wobble and a window stays invisible, start it again: it brings the window back.
- Keys in the Blood FX window: Tab or the arrow keys move, Space picks, Esc closes.

## Build it

It is written entirely in [Blood](https://github.com/anomalyco/blood).

```
blood test
blood build wobbly.main -o build/BloodFX.exe
```

`Install.cmd` builds it if needed, copies it to `%LOCALAPPDATA%\Programs\BloodFX`, adds a Start menu entry and starts it.
Windows won't let programs in folders labelled low-integrity touch other windows. If it says so, run it from somewhere else, or use `Install.cmd`.

| File | What it does |
|---|---|
| `main.blood` | Notices drags, runs the wobble, icon by the clock |
| `mesh.blood` | The physics: a 4x4 grid of springs. The modes are the two lines at the top |
| `film.blood` | Takes pictures of the window, in the background |
| `stage.blood` | Cuts the picture into tiles and tells the compositor where each one goes |
| `hide.blood` | Hides the real window meanwhile, and rescues it after a crash |
| `panel.blood`, `paint.blood` | The settings window |
| `settings.blood` | The mode and starting with Windows, kept in `HKCU\Software\WobblyWindows` |
| `win.blood` | The Windows functions used |

## License

[MIT](LICENSE)
