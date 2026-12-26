# Switch power profile, brightness, and refresh rate with the power source.
{ pkgs, ... }:
let
  powerWatcher = pkgs.writeScript "power-watcher.fish" ''
    #!${pkgs.fish}/bin/fish

    function power_source
        for ps in /sys/class/power_supply/*
            if test (cat $ps/type) = Mains; and test (cat $ps/online) = 1
                echo yes
                return
            end
        end
        echo no
    end

    function refresh_rate --argument-names online
        set -l hz 60
        test "$online" = yes; and set hz 240
        ${pkgs.niri}/bin/niri msg output eDP-1 mode "2560x1600@$hz.000"
    end

    function apply --argument-names online
        if test "$online" = yes
            ${pkgs.power-profiles-daemon}/bin/powerprofilesctl set performance
            ${pkgs.brightnessctl}/bin/brightnessctl -d intel_backlight s 50%
        else
            ${pkgs.power-profiles-daemon}/bin/powerprofilesctl set power-saver
            ${pkgs.brightnessctl}/bin/brightnessctl -d intel_backlight s 10%
        end
        refresh_rate $online
    end

    set -l last (power_source)
    # Kanshi may reapply a layout after startup or a monitor change.
    if contains -- --refresh-only $argv
        refresh_rate $last
        exit $status
    end
    apply $last

    ${pkgs.upower}/bin/upower --monitor-detail | while read -l line
        string match -rq 'online:\s+(yes|no)$' -- $line; or continue
        set -l state (power_source)
        if test "$state" != "$last"
            set last $state
            apply $state
        end
    end
  '';
in
{
  systemd.user.services.power-watcher = {
    Unit = {
      Description = "AC/battery power profile, brightness, and refresh-rate switching";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${powerWatcher}";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
