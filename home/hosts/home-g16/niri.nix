# ASUS-specific niri policy and application bindings.
{ config, lib, ... }:
{
  wayland.windowManager.niri = {
    systemd.enable = false;
    portalPackage = null;
    xwaylandSatellitePackage = null;

    settings = {
      input.disable-power-key-handling = { };

      binds = {
        "Mod+Shift+R" = {
          _props = {
            hotkey-overlay-title = "Reboot";
            allow-when-locked = true;
          };
          spawn = [
            "systemctl"
            "reboot"
          ];
        };
        "Mod+Shift+P" = {
          _props = {
            hotkey-overlay-title = "Poweroff";
            allow-when-locked = true;
          };
          spawn = [
            "systemctl"
            "poweroff"
          ];
        };
        XF86KbdBrightnessUp = {
          _props = {
            hotkey-overlay-title = "Keyboard brightness up";
            allow-when-locked = true;
          };
          spawn = [
            "asusctl"
            "-n"
          ];
        };
        XF86KbdBrightnessDown = {
          _props = {
            hotkey-overlay-title = "Keyboard brightness down";
            allow-when-locked = true;
          };
          spawn = [
            "asusctl"
            "-p"
          ];
        };
        "Mod+D" = {
          _props.hotkey-overlay-title = "Discord";
          spawn = [ (if config.local.serein.enable then "serein" else "discord") ];
        };
      };

      _children = [
        {
          output = {
            _args = [ "eDP-1" ];
            "focus-at-startup" = { };
            variable-refresh-rate = { };
          };
        }
        {
          "/-debug" = {
            "render-drm-device" = {
              _args = [ "/dev/dri/renderD129" ];
            };
          };
        }
      ]
      ++ lib.optional config.local.serein.enable {
        window-rule = {
          match._props.app-id = "^cz[.]viceverse[.]serein$";
          background-effect.blur = true;
        };
      };
    };
  };
}
