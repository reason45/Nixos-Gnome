# ── System/desktop/niri.nix ─────────────────────────────────────────────────
# niri (system side) plus the session plumbing GNOME used to provide.
# The user config lives in Home/desktop/niri/config.kdl.
{ pkgs, ... }:
{
  programs.niri.enable = true;

  # niri starts it on demand so X11-only apps (Zoom, Filen, ...) work.
  environment.systemPackages = [ pkgs.xwayland-satellite ];

  # ── Session plumbing (GNOME brought these along, niri does not) ───────────
  services.accounts-daemon.enable = true; # user info for the lock screen / DMS
  services.gvfs.enable = true; # trash, mounts and network locations
  services.udisks2.enable = true; # removable drives
  security.polkit.enable = true; # DMS ships its own polkit agent

  # ── Lid ───────────────────────────────────────────────────────────────────
  # Handled by niri (switch-events in config.kdl: lock, then suspend), so
  # logind must not also react to it.
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  # earlyoom (thresholds: System/hardware/memory.nix): never kill the session.
  services.earlyoom.extraArgs = [
    "--avoid"
    "(^|/)(niri|dms|quickshell|dfiles|dcal|dsearch|Xwayland|xwayland-satellite|fcitx5|systemd|dbus-broker|pipewire|wireplumber)$"
  ];
}
