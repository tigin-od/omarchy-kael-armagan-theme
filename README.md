<div align="center">

<img src="extras/bar/plugins/armagan.logo/kael-armagan-logo.svg" width="88" alt="KAEL // ARMAGAN logo">

# KAEL // ARMAGAN

A cyberpunk theme for [Omarchy](https://omarchy.org) 4. Neon violet and cyan on one side, blood red on the other, inspired by the Breach Protocol terminals of Cyberpunk 2077.

[![License: MIT](https://img.shields.io/badge/License-MIT-b026ff?style=flat-square&labelColor=050008)](LICENSE)
[![Omarchy 4.6.3](https://img.shields.io/badge/Omarchy-4.6.3-00f0ff?style=flat-square&labelColor=050008)](https://omarchy.org)
[![Hyprland 0.57.2](https://img.shields.io/badge/Hyprland-0.57.2-ff0033?style=flat-square&labelColor=050008)](https://hyprland.org)

<img src="preview.jpg" width="920" alt="kael-armagan desktop preview with the HUD bar and hex-matrix wallpaper">

</div>

```bash
omarchy theme install https://github.com/tigin-od/omarchy-kael-armagan-theme.git
```

> Türkçe: Omarchy 4 için siberpunk tema. Renkler, HUD tarzı üst bar, simge seti ve açılış ekranları.

## Features

- **Full palette** in `colors.toml`, with a red-to-violet gradient on the active window border.
- **Shell styling** in `shell.toml` for the bar, menus, launcher, notifications, lock screen and polkit prompt, plus a `btop` theme.
- **Two wallpapers**: a minimal glitch hex matrix and a neon city split in two.
- **HUD top bar** (optional): 11 Quickshell plugins with numbered workspaces, a bracketed clock, `VOL` / `NET` / `BAT` readouts and custom neon icons.
- **App icon set** (optional): a generator that redraws Omarchy's Papercraft icons as terminal tiles.
- **Boot screens** (optional): matching disk-unlock, post-unlock and shutdown screens.
- **Terminal wordmark** (optional): KAEL instead of the OMARCHY logo in Omarchy's install and update terminals.

The bar plugins and icon set only switch on while this theme is active. Pick another theme and you get the stock look back.

## Palette

| | Name | Hex | Use |
| --- | --- | --- | --- |
| <img src="docs/palette/050008.png" width="16" height="16" alt=""> | Background | `#050008` | Near-black base |
| <img src="docs/palette/160a1c.png" width="16" height="16" alt=""> | Surface | `#160a1c` | Raised panels |
| <img src="docs/palette/eceaf5.png" width="16" height="16" alt=""> | Foreground | `#eceaf5` | Main text |
| <img src="docs/palette/8b7a9c.png" width="16" height="16" alt=""> | Muted | `#8b7a9c` | Secondary text |
| <img src="docs/palette/ff0033.png" width="16" height="16" alt=""> | Blood red | `#ff0033` | Accent, active states, errors |
| <img src="docs/palette/b026ff.png" width="16" height="16" alt=""> | Violet | `#b026ff` | Frames and borders |
| <img src="docs/palette/00f0ff.png" width="16" height="16" alt=""> | Cyan | `#00f0ff` | Focus, hover, readouts |
| <img src="docs/palette/fcee0a.png" width="16" height="16" alt=""> | Yellow | `#fcee0a` | Warnings |
| <img src="docs/palette/45e6a8.png" width="16" height="16" alt=""> | Green | `#45e6a8` | Charging, success |
| <img src="docs/palette/9b7bff.png" width="16" height="16" alt=""> | Periwinkle | `#9b7bff` | Blue slot |
| <img src="docs/palette/6b0015.png" width="16" height="16" alt=""> | Crimson | `#6b0015` | Selection |

## Install

```bash
omarchy theme install https://github.com/tigin-od/omarchy-kael-armagan-theme.git
```

Built and used on **Omarchy 4.6.3** with **Hyprland 0.57.2** on a ThinkPad X390.

Keep the installed folder named `kael-armagan`. The extras look for that name.

## Screenshots

<table>
  <tr>
    <td colspan="3" width="50%" align="center">
      <img src="screenshots/desktop-fastfetch.png" alt="Desktop with fastfetch" width="100%">
      <br>
      <sub>Desktop with fastfetch</sub>
    </td>
    <td colspan="3" width="50%" align="center">
      <img src="screenshots/desktop-btop.png" alt="Desktop with btop" width="100%">
      <br>
      <sub>Desktop with btop</sub>
    </td>
  </tr>
  <tr>
    <td colspan="6" align="center">
      <img src="screenshots/bar.png" alt="Top bar close-up" width="100%">
      <br>
      <sub>Top bar close-up</sub>
    </td>
  </tr>
  <tr>
    <td colspan="2" width="34%" align="center">
      <img src="screenshots/weather.png" alt="Weather panel" width="100%">
      <br>
      <sub>Weather panel</sub>
    </td>
    <td colspan="2" width="33%" align="center">
      <img src="screenshots/weather-icons.png" alt="Weather icons" width="100%">
      <br>
      <sub>Custom weather icons</sub>
    </td>
    <td colspan="2" width="33%" align="center">
      <img src="screenshots/bar-states.png" alt="Volume, network and battery states" width="180">
      <br>
      <sub>Volume, network and battery states</sub>
    </td>
  </tr>
  <tr>
    <td colspan="6" align="center">
      <img src="screenshots/launcher.png" alt="Launcher with the Kael icon set" width="100%">
      <br>
      <sub>Launcher with the Kael icon set</sub>
    </td>
  </tr>
  <tr>
    <td colspan="6" align="center">
      <img src="screenshots/icons.jpg" alt="Part of the generated icon set" width="100%">
      <br>
      <sub>Part of the generated icon set</sub>
    </td>
  </tr>
  <tr>
    <td colspan="2" width="34%" align="center">
      <img src="screenshots/boot-unlock.png" alt="Disk unlock screen" width="100%">
      <br>
      <sub>Disk unlock</sub>
    </td>
    <td colspan="2" width="33%" align="center">
      <img src="screenshots/boot-cover.png" alt="Post-unlock cover" width="100%">
      <br>
      <sub>After unlock</sub>
    </td>
    <td colspan="2" width="33%" align="center">
      <img src="extras/boot/shutdown.png" alt="Shutdown screen" width="100%">
      <br>
      <sub>Shutdown</sub>
    </td>
  </tr>
  <tr>
    <td colspan="3" width="50%" align="center">
      <img src="backgrounds/1-glitch-hex-matrix.jpg" alt="Glitch hex matrix wallpaper" width="100%">
      <br>
      <sub>Wallpaper: glitch hex matrix</sub>
    </td>
    <td colspan="3" width="50%" align="center">
      <img src="backgrounds/2-night-city-breach.jpg" alt="Night city breach wallpaper" width="100%">
      <br>
      <sub>Wallpaper: night city breach</sub>
    </td>
  </tr>
</table>

<sub>The eye icon in the bar belongs to a personal widget that is not included. The unlock and post-unlock images are preview renders.</sub>

## Extras

All extras are optional. Run these commands from the installed theme:

```bash
cd ~/.config/omarchy/themes/kael-armagan
```

### HUD top bar

```bash
python3 extras/bar/install.py
```

This copies the plugins to `~/.config/omarchy/plugins/` and swaps them into your existing layout, keeping your widget settings. To undo it:

```bash
python3 extras/bar/install.py --remove
```

| Plugin | What it changes |
| --- | --- |
| `armagan.logo` | `//` mark on the menu button |
| `armagan.hud-label` | Boxed tag showing your username (edit `label` in `shell.json`) |
| `armagan.hud-line` | Neon gradient line under the bar |
| `armagan.workspaces` | `01 02 03` numbering with a red active marker |
| `armagan.clock` | `[ MONDAY // 09:03 ]` in cyan |
| `armagan.weather` | `WX:` readout and 15 custom weather icons |
| `armagan.bluetooth`, `armagan.monitor` | Neon state icons |
| `armagan.audio`, `armagan.network`, `armagan.power` | `VOL:60`, `NET:77`, `BAT:79` readouts that change colour with state |

Most of these are modified copies of Omarchy 4.6.3's own widgets. If one misbehaves after an Omarchy update, remove the extras.

### App icons

Needs `librsvg` and `imagemagick`.

```bash
bash extras/icons/make-kael-icons.sh
omarchy hook install theme-set extras/icons/20-kael-icons
bash ~/.config/omarchy/hooks/theme-set.d/20-kael-icons
```

The generator writes the set to `~/.config/omarchy/icons/kael`. The hook turns it on with this theme and restores your previous set when you leave. The tile frame in `extras/icons/tile.svg` was redrawn for this release, so results differ slightly from the screenshots.

### Boot, unlock and shutdown screens

> [!WARNING]
> This overwrites system files under `/usr/share/omarchy`, `/usr/share/plymouth`, `/var/lib/omarchy` and `/usr/bin`, needs `sudo`, and rebuilds your boot images. A broken boot image can stop your machine from starting. Run `omarchy snapshot create` first and make sure you know how to restore a snapshot. Omarchy updates may revert these files.

```bash
omarchy snapshot create
bash extras/boot/install.sh
```

The installer refuses to run unless your files match stock Omarchy 4.6.3, and it keeps the originals. Unlike the other extras, these screens apply to every theme and show the `ARMAGAN` wordmark. Restore the originals before updating Omarchy:

```bash
bash extras/boot/install.sh --restore
```

### Terminal wordmark

Omarchy prints a green OMARCHY logo and titles the window "Omarchy" whenever it opens an install or update terminal. This swaps both for a KAEL wordmark in the theme colors:

```bash
bash extras/terminal/install.sh
```

It only writes two small scripts to `~/.local/bin`, which comes before `/usr/bin` on Omarchy's PATH, so it needs no `sudo` and survives updates. Undo it with `bash extras/terminal/install.sh --remove`. The title change copies Omarchy's own launcher, so rerun the installer after big Omarchy updates.

### Terminal and Neovim tweaks

Omarchy ignores Lua and terminal configs in themes installed from git, and generates them from `colors.toml` instead. The hand-tuned versions (cyan cursor, extra Neovim highlights) are in [`extras/overrides`](extras/overrides) if you want to copy them into a local, non-git theme folder.

## Built with Grok Bot

I built this in one day with Kael, my Grok Bot assistant.

- **My part:** art direction. I set the brief (hard cyberpunk, two opposing colours, no faces), chose the logo, and reviewed each round on my own laptop.
- **Kael's part:** it inspected how Omarchy 4 handles themes, shell plugins, icons and the boot splash, generated the wallpapers, wrote the configs, QML and SVG icons, installed everything on my ThinkPad, and checked the result with screenshots.
- **Iteration:** when the old Omarchy logo still appeared after unlocking and at shutdown, I sent a phone video of a reboot. Kael traced both screens to their source files and replaced them.
- **Release:** Kael packaged this repository. The theme, plugins, icons and boot screens run on my machine. The install scripts in `extras/` were written for the release and have only been tested outside Omarchy.

## License

[MIT](LICENSE) © 2026 Ali Armağan ([tigin-od](https://github.com/tigin-od)).

Modified Omarchy code in `extras/` remains under Omarchy's MIT license, see [LICENSE-OMARCHY](LICENSE-OMARCHY). App logos shown in the icon screenshots belong to their owners. This project is not affiliated with Omarchy or CD PROJEKT RED.
