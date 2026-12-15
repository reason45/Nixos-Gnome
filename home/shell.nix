# Shell: bash (aliases, history), starship prompt, fastfetch banner.
{ ... }:
{
  # ── Bash ──────────────────────────────────────────────────────────────────
  programs.bash = {
    enable = true;
    # Aliases
    shellAliases = {
      # Everyday
      ls = "ls --color=auto";
      ll = "ls -alFh --color=auto";
      la = "ls -A --color=auto";
      grep = "grep --color=auto";
      ".." = "cd ..";
      "..." = "cd ../..";

      # NixOS: rebuild
      rebuild       = "sudo nixos-rebuild switch";
      rebuild-boot  = "sudo nixos-rebuild boot";
      rebuild-test  = "sudo nixos-rebuild test";
      rebuild-check = "nixos-rebuild dry-build"; # evaluate + show what would build
      upgrade       = "sudo nixos-rebuild switch --upgrade-all";

      # NixOS: cleanup
      clean = "sudo nix-collect-garbage -d";
      reset-generation = ''
        sudo rm -rf -- /nix/var/nix/profiles/system-* &&
        sudo nixos-rebuild boot
      '';
      optimise = "sudo nix-store --optimise";

      # Wallpaper: pick a new random one right now
      wallpaper = "systemctl --user start random-wallpaper";
    };

    #History
    historyControl = [
      "ignoredups"
      "ignorespace"
      "erasedups"
    ];

    historyIgnore = [
      # Everyday aliases
      "ls"
      "ls *"
      "ll"
      "ll *"
      "la"
      "la *"
      "grep *"
      ".."
      "..."

      # NixOS aliases
      "rebuild"
      "rebuild-boot"
      "rebuild-test"
      "rebuild-check"
      "upgrade"
      "clean"
      "reset-generation"
      "optimise"
      "wallpaper"
    ];
  };

  home.sessionVariables.EDITOR = "nano";

  # ── Prompt ────────────────────────────────────────────────────────────────
  programs.starship = {
    enable = true; # also hooks starship into bash
    presets = [ "nerd-font-symbols" ];
  };

  # ── System-info banner ────────────────────────────────────────────────────
  programs.fastfetch = {
    enable = true;

    settings = {
      logo = {
        source = "nixos_small";
        padding.right = 2;
      };

      display = {
        color.keys = "blue";
        separator = "  ";
        brightColor = false;
      };

      modules = [
        "break"

        # System Information
        {
          type = "title";
          key = "┌────────────";
        }
        {
          type = "separator";
          key = "├────────────";
        }
        {
          type = "os";
          key = "│  OS";
        }
        {
          type = "host";
          key = "│  Host";
        }
        {
          type = "kernel";
          key = "│  Kernel";
        }
        {
          type = "locale";
          key = "│  Locale";
        }

        # Hardware
        {
          type = "custom";
          key = "│";
          format = "{#bright_cyan}├─────────── Hardware ───────────┤";
        }
        {
          type = "cpu";
          key = "│  CPU";
          format = "{name} @{freq-max}";
          showPeCoreCount = false;
        }
        {
          type = "gpu";
          key = "│  GPU";
        }
        {
          type = "memory";
          key = "│  RAM";
        }
        {
          type = "swap";
          key = "│  SWAP";
        }
        {
          type = "disk";
          key = "│  Disk";
          format = "{size-used} / {size-total} ({size-percentage}) - {filesystem}";
        }
        {
          type = "battery";
          key = "│  Battery";
        }
        {
          type = "custom";
          key = "│";
          format = "{#bright_cyan}└────────────────────────────────┘";
        }

        # Desktop
        {
          type = "custom";
          key = "│";
          format = "{#bright_green}├─────────── Desktop ────────────┤";
        }
        {
          type = "de";
          key = "│  Desktop";
        }
        {
          type = "wm";
          key = "│  Session";
        }
        {
          type = "gpu";
          key = "│  G-Driver";
          format = "{driver}";
        }
        {
          type = "custom";
          key = "│";
          format = "{#bright_green}└────────────────────────────────┘";
        }

        # Uptime
        {
          type = "custom";
          key = "│";
          format = "{#bright_magenta}├─────────── Uptime ─────────────┤";
        }
        {
          type = "uptime";
          key = "│  Uptime";
        }
        {
          type = "disk";
          folders = [ "/" ];
          key = "│  OS Age";
          format = "{create-time:10} [{days} days]";
          condition = {
            "!system" = "macOS";
          };
        }
        {
          type = "custom";
          key = "│";
          format = "{#bright_magenta}└────────────────────────────────┘";
        }

        "break"
      ];
    };
  };
}
