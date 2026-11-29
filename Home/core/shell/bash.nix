# ── Home/core/shell/bash.nix ────────────────────────────────────────────────
# Bash: aliases, history rules and Fastfetch banner.
# The prompt itself is configured in starship.nix.

{ ... }:

{
  programs.bash = {
    enable = true;

    # ── Aliases ─────────────────────────────────────────────────────────────
    shellAliases = {
      # Everyday
      ls = "ls --color=auto";
      ll = "ls -alFh --color=auto";
      la = "ls -A --color=auto";
      grep = "grep --color=auto";
      ".." = "cd ..";
      "..." = "cd ../..";

      # NixOS: rebuild
      # Reads /etc/nixos/configuration.nix, nixpkgs from the `nixos` channel.
      rebuild       = "sudo nixos-rebuild switch";
      rebuild-boot  = "sudo nixos-rebuild boot";
      rebuild-test  = "sudo nixos-rebuild test";
      rebuild-check = "nixos-rebuild dry-build"; # evaluate + show what would build
      # Fetch the newest packages of every channel (nixos + home-manager), then switch.
      upgrade       = "sudo nixos-rebuild switch --upgrade-all";

      # NixOS: cleanup
      clean = "sudo nix-collect-garbage -d";

      reset-generation = ''
        sudo rm -rf -- /nix/var/nix/profiles/system-* &&
        sudo nixos-rebuild boot
      '';

      optimise = "sudo nix-store --optimise";
    };

    # ── History ─────────────────────────────────────────────────────────────
    historyControl = [
      "ignoredups"
      "ignorespace"
      "erasedups"
    ];

    # Unlimited history.
    historySize = -1;
    historyFileSize = -1;

    # Not stored in history: aliases and git commands.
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

      # Git
      "git"
      "git *"
    ];

    # ── Fastfetch ───────────────────────────────────────────────────────────
    initExtra = ''
      if [[ $- == *i* ]]; then
        fastfetch
      fi
    '';
  };

  # ── Default editor ────────────────────────────────────────────────────────
  home.sessionVariables.EDITOR = "nano";
}
