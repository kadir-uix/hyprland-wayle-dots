# hyprland-wayle-dots

A warm, dark Hyprland desktop: a floating [Wayle](https://github.com/wayle-rs/wayle) sidebar of pill-shaped groups, 23 switchable color themes, a Fuzzel launcher, translucent blurred windows, and a dotted wave greeting in fish.

The default theme is **cloud-horizon**: near-black sky, warm cloud browns and a burnt-orange highlight.

![Desktop with the cloud-horizon theme, the Wayle sidebar on the left and the fish wave greeting in a terminal](screenshots/desktop.jpg)

## What's included

| Folder | Goes to | What it is |
|---|---|---|
| `wayle/config.toml` | `~/.config/wayle/` | Left floating bar: workspace dots with the active workspace's app icons, media, tray, VRAM, Bluetooth, mic, volume, theme button, notifications, clock |
| `wayle/styles/index.scss` | `~/.config/wayle/styles/` | Pill padding, workspace dots and active pill, faded buttons, glass panels, square cover art |
| `wayle/themes/` | `~/.config/wayle/themes/` | 23 palettes, including cloud-horizon and dark-glass |
| `wayle/scripts/theme-picker` | `~/.config/wayle/scripts/` | Fuzzel menu with color previews that marks the active theme; applies a theme to Wayle, Hyprland's window borders, Fuzzel, and (with caelestia-cli) GTK and Qt apps |
| `wayle/scripts/app-colors` | `~/.config/wayle/scripts/` | Used by the theme picker: colors GTK apps (Thunar included) and Qt apps through caelestia-cli's templates |
| `wayle/icons/` | `~/.local/share/wayle/icons/hicolor/scalable/actions/` | A red "muted" volume icon |
| `hypr/wayle.lua` | your Hyprland config | Super-tap launcher, fast layer animations, theme border colors, bar blur, autostart |
| `hypr/hyprpaper.conf` | `~/.config/hypr/` | Wallpaper (bring your own image) |
| `fuzzel/fuzzel.ini`, `fuzzel/colors.ini` | `~/.config/fuzzel/` | Launcher look; the theme picker rewrites `colors.ini` |
| `foot/foot.ini` | `~/.config/foot/` | Translucent terminal |
| `fish/` | `~/.config/fish/` | Wave greeting and the fastfetch preset |
| `caelestia/hypr-vars.lua` | `~/.config/caelestia/` | Window opacity and blur, for Caelestia users only |

## Take only what you need

Every piece works on its own. Open a link, copy the file, and put it where the last column says.

| Piece | Files | Put it in |
|---|---|---|
| Wayle bar config | [`wayle/config.toml`](wayle/config.toml) | `~/.config/wayle/` |
| Wayle styles (pills, workspace dots, active pill, glass panels) | [`wayle/styles/index.scss`](wayle/styles/index.scss) | `~/.config/wayle/styles/` |
| cloud-horizon color theme | [`wayle/themes/cloud-horizon.toml`](wayle/themes/cloud-horizon.toml) | `~/.config/wayle/themes/` |
| All 23 color themes | [`wayle/themes/`](wayle/themes) | `~/.config/wayle/themes/` |
| Theme picker (Fuzzel menu) | [`wayle/scripts/theme-picker`](wayle/scripts/theme-picker) and [`wayle/scripts/app-colors`](wayle/scripts/app-colors) | `~/.config/wayle/scripts/` |
| Fuzzel launcher | [`fuzzel/fuzzel.ini`](fuzzel/fuzzel.ini) and [`fuzzel/colors.ini`](fuzzel/colors.ini) | `~/.config/fuzzel/` (keep both: `fuzzel.ini` includes `colors.ini`) |
| Foot terminal | [`foot/foot.ini`](foot/foot.ini) | `~/.config/foot/` |
| Fish wave greeting | [`fish/functions/fish_greeting.fish`](fish/functions/fish_greeting.fish) and [`fish/greeting.txt`](fish/greeting.txt) | `~/.config/fish/functions/` and `~/.config/fish/` |
| fastfetch layout | [`fish/functions/fastfetch.fish`](fish/functions/fastfetch.fish), plus the [LierB preset](https://github.com/LierB/fastfetch) | `~/.config/fish/functions/` |
| Hyprland extras (Super launcher, animations, bar blur) | [`hypr/wayle.lua`](hypr/wayle.lua) | your Hyprland config |
| Wallpaper setup | [`hypr/hyprpaper.conf`](hypr/hyprpaper.conf) | `~/.config/hypr/` |

The cloud-horizon colors, if you want them in another app:

| Role | Color |
|---|---|
| Background | `#030303` |
| Surface | `#110f0e` |
| Raised surface | `#1e1714` |
| Text | `#ecdccf` |
| Muted text | `#a68a72` |
| Highlight | `#c8691a` |
| Red | `#c23a1c` |
| Yellow | `#cf975e` |
| Green | `#8f9a6b` |
| Blue | `#787987` |

To download one file from a terminal, use its raw link, for example:

```sh
curl -fLo ~/.config/fuzzel/fuzzel.ini --create-dirs \
  https://raw.githubusercontent.com/kadir-uix/hyprland-wayle-dots/main/fuzzel/fuzzel.ini
```

## Requirements

- Hyprland with a Lua config (written on 0.57.2)
- Wayle 0.7.1 (Arch: `wayle-bin` from the AUR)
- Fuzzel, foot, fish, fastfetch, hyprpaper
- Python 3.11 or newer (theme picker)
- Optional: [caelestia-cli](https://github.com/caelestia-dots/cli), for theming GTK apps (Thunar included) and Qt apps with the picker. Without it the bar, window borders and Fuzzel still switch.
- Fonts: Inter, JetBrains Mono Nerd Font; icon theme: Papirus-Dark
- NVIDIA GPU with `nvidia-smi` for the VRAM pill (or remove it, see below)

## Install

Back up your own files first: these steps overwrite them.

1. Clone the repo:

   ```sh
   git clone https://github.com/kadir-uix/hyprland-wayle-dots
   cd hyprland-wayle-dots
   ```

2. Copy the configs:

   ```sh
   mkdir -p ~/.config/{wayle,fuzzel,foot,hypr,fish} ~/.local/share/wayle/icons/hicolor/scalable/actions
   cp -r wayle/config.toml wayle/styles wayle/themes wayle/scripts ~/.config/wayle/
   cp wayle/icons/*.svg ~/.local/share/wayle/icons/hicolor/scalable/actions/
   cp fuzzel/fuzzel.ini fuzzel/colors.ini ~/.config/fuzzel/
   cp foot/foot.ini ~/.config/foot/
   cp hypr/hyprpaper.conf ~/.config/hypr/
   cp -r fish/functions fish/greeting.txt ~/.config/fish/
   ```

3. Install the bar icons (Material Symbols and Simple Icons):

   ```sh
   wayle icons install material apps bluetooth bluetooth_connected bluetooth_disabled \
       bluetooth_searching mic mic_off queue_music notifications notifications_off \
       notifications_unread palette schedule volume_down volume_up grid_view
   wayle icons install simple-icons nordvpn
   ```

4. Get the fastfetch preset. The `groups` preset is by [LierB](https://github.com/LierB/fastfetch) and is not copied here:

   ```sh
   git clone https://github.com/LierB/fastfetch ~/.local/share/fastfetch
   ```

5. Add the Hyprland part: copy `hypr/wayle.lua` to `~/.config/hypr/` and load it at the end of your config with `dofile(os.getenv("HOME") .. "/.config/hypr/wayle.lua")`, or paste in the parts you want. It starts Wayle and hyprpaper at login.

6. Put a wallpaper path in `~/.config/hypr/hyprpaper.conf`, then log out and back in. The wallpaper in the screenshot is by [@Macbaconai](https://x.com/Macbaconai/status/1866207809840324739).

## Make it yours

- **Themes:** click the palette button in the bar, or run `~/.config/wayle/scripts/theme-picker <name>`. A pick updates the bar, window borders and Fuzzel right away. With caelestia-cli it also rewrites `gtk.css` and `thunar.css` in `~/.config/gtk-3.0` and `gtk-4.0`, and `~/.config/qtengine/caelestia.colors`; back those up if you have your own. GTK and Qt apps change when they next start. Add a theme by copying any file in `themes/` and changing the colors. Themes named `*-glass` get translucent pills.
- **Second monitor:** `config.toml` has a smaller layout for a monitor named `DP-1`. Rename it to your monitor or delete that block.
- **No NVIDIA GPU:** delete the `vram` block at the end of `config.toml` and `"custom-vram"` from the layout.
- **Tray icons:** the NordVPN and OpenDeck overrides in `config.toml` are examples; match your own apps.
- **Animations:** `hypr/wayle.lua` uses Caelestia's `emphasizedDecel` and `emphasizedAccel` curves. Without Caelestia, use your own curve names.
- **Window look:** windows use 0.93 opacity, blur size 4 with 2 passes, and no shadows. Caelestia users can copy `caelestia/hypr-vars.lua`; others set these in Hyprland's `decoration` section.
- **Auto-hide bar:** see [wayle-auto-hide](https://github.com/kadir-uix/wayle-auto-hide).

## Credits

- [Wayle](https://github.com/wayle-rs/wayle), the bar.
- fastfetch layout: the `groups` preset by [LierB](https://github.com/LierB/fastfetch).
- Greeting art: a braille rendering of a dotted version of Hokusai's *The Great Wave off Kanagawa*.
- Icons: Material Symbols by Google (Apache 2.0) and Simple Icons. The red muted icon is a recolored Material Symbols icon.
- Wallpaper by [Mac Baconai (@Macbaconai)](https://x.com/Macbaconai/status/1866207809840324739). It is not included here: download it from the original post.
