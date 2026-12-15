# NixOS · GNOME (Yaru)

NixOS 26.11 on a Dell Latitude 5410: GNOME 51 with the Ubuntu **Yaru** theme,
managed with Home Manager. **No flakes** — `/etc/nixos/configuration.nix` is
the entry point and one `nixos-rebuild` builds both system and user setup.

## Layout

```text
/etc/nixos/
├── configuration.nix          # entry point: hostname, keyboard, stateVersion
├── hardware-configuration.nix # generated, don't edit
├── fonts/                     # Kalimati, Kantipur, Preeti (Nepali)
├── system/                    # root-level settings
│   ├── boot.nix               # bootloader, kernel, quiet boot / plymouth
│   ├── nix.nix                # nix settings, garbage collection
│   ├── locale.nix             # timezone, language
│   ├── users.nix              # login account + Home Manager hook-up
│   ├── services.nix           # NetworkManager, nix-ld, optional printing/flatpak
│   ├── hardware.nix           # graphics, CPU, audio, laptop, memory
│   ├── desktop.nix            # GNOME, GDM, Nepali input
│   ├── fonts.nix              # system fonts
│   ├── firefox.nix            # Firefox + policies
│   └── git.nix                # git identity
└── home/                      # user-level settings (Home Manager)
    ├── theme.nix              # Yaru theme + icons, fonts, cursor, light/dark
    ├── gnome.nix              # extensions, dock, input, power, app settings
    ├── wallpaper.nix          # random wallpaper from ~/Pictures/Wallpapers
    ├── update-check.nix       # daily "updates available" notification
    ├── shell.nix              # bash, starship, fastfetch
    ├── apps.nix               # user apps + hidden launchers
    └── xdg.nix                # user folders, file-dialog bookmarks
```

## Common tasks

| I want to… | Do this |
|---|---|
| Change accent colour (folders, buttons) | `accent` in `home/theme.nix` (`""` = Ubuntu orange, or `purple`, `blue`, `red`, `sage`, …) |
| Dock on the left like Ubuntu | uncomment the three lines in `home/gnome.nix` |
| Add wallpapers | drop images into `~/Pictures/Wallpapers` |
| Turn off update notifications | remove `./update-check.nix` from `home/default.nix` |
| New wallpaper now | `wallpaper` (alias) |
| Slower / faster rotation | `interval` in `home/wallpaper.nix` |
| Kernel: newest or LTS | `boot.kernelPackages` in `system/boot.nix` |

Wallpapers are no longer part of this repository; the rotation script just
reads whatever is in `~/Pictures/Wallpapers`.

## Kernel

`system/boot.nix` sets `pkgs.linuxPackages_latest`. Without that line NixOS
uses `linuxPackages` (the LTS kernel, 6.18 on 26.11), while the installer ISO
boots the latest kernel. Use `pkgs.linuxPackages` to go back to LTS.

## Channels

```bash
sudo nix-channel --add https://channels.nixos.org/nixos-26.11 nixos
sudo nix-channel --add https://github.com/nix-community/home-manager/archive/release-26.11.tar.gz home-manager
sudo nix-channel --update
```

## Commands (bash aliases)

| Command | Effect |
|---|---|
| `rebuild` | build and switch now |
| `rebuild-boot` | build, activate on next boot |
| `rebuild-test` | activate temporarily |
| `rebuild-check` | dry run, activates nothing |
| `upgrade` | update channels, rebuild, switch |
| `clean` | delete old generations and garbage-collect |
| `wallpaper` | pick a new random wallpaper |

## Credits

[NixOS](https://nixos.org) · [Home Manager](https://github.com/nix-community/home-manager) ·
[GNOME](https://www.gnome.org) · [Yaru](https://github.com/ubuntu/yaru) ·
[Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) ·
[Bibata](https://github.com/ful1e5/Bibata_Cursor) · [Starship](https://starship.rs) ·
[Fastfetch](https://github.com/fastfetch-cli/fastfetch) · [JetBrains Mono](https://www.jetbrains.com/lp/mono/) ·
[Nerd Fonts](https://www.nerdfonts.com) · [Noto](https://fonts.google.com/noto).
Check the Kalimati, Preeti and Kantipur licences before redistributing the font files.
