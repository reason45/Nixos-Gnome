# Daily desktop notification when the NixOS channel has newer packages than
# the ones you are running. It only notifies; it never updates anything.
#
# To install the updates, run:  upgrade
{ osConfig, pkgs, ... }:
let
  channel = "nixos-${osConfig.system.nixos.release}";

  check = pkgs.writeShellScript "update-check" ''
    set -u
    state="$HOME/.cache/update-check-last"

    # Offline or channel unreachable: stay quiet and try again tomorrow.
    latest="$(${pkgs.curl}/bin/curl -fsS --max-time 20 \
      https://channels.nixos.org/${channel}/git-revision)" || exit 0
    running="$(/run/current-system/sw/bin/nixos-version --revision)"

    [ -n "$latest" ] && [ "$latest" != "$running" ] || exit 0
    # Already told you about this exact update.
    [ "$(cat "$state" 2>/dev/null)" != "$latest" ] || exit 0

    ${pkgs.libnotify}/bin/notify-send -i software-update-available \
      "NixOS updates available" \
      "Open a terminal and run:  upgrade"
    mkdir -p "$(dirname "$state")"
    echo "$latest" > "$state"
  '';
in
{
  systemd.user.services.update-check = {
    Unit.Description = "Notify when NixOS updates are available";
    Service = {
      Type = "oneshot";
      ExecStart = "${check}";
    };
  };

  systemd.user.timers.update-check = {
    Unit.Description = "Check for NixOS updates daily";
    Timer = {
      OnStartupSec = "5min"; # shortly after login, once Wi-Fi is up
      OnCalendar = "daily";
      Persistent = true;
      Unit = "update-check.service";
    };
    Install.WantedBy = [ "timers.target" ];
  };
}
