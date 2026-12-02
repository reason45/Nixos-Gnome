{ ... }:
{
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
    ];
  };
  home.sessionVariables.EDITOR = "nano"; #Default Editor Nano
}
