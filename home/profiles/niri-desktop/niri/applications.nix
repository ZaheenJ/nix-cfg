{ config, lib, ... }:
{
  wayland.windowManager.niri.settings = lib.mkMerge [
    (lib.mkIf config.programs.ghostty.enable {
      binds."Mod+T" = {
        _props.repeat = false;
        _props.hotkey-overlay-title = "Open Terminal";
        spawn = [ "ghostty" ];
      };
      _children = [
        {
          window-rule = {
            match._props.app-id = "ghostty$";
            background-effect.blur = true;
          };
        }
      ];
    })
    (lib.mkIf config.programs.firefox.enable {
      binds = {
        "Mod+W" = {
          _props.repeat = false;
          _props.hotkey-overlay-title = "Web browser: Firefox";
          spawn = [ "firefox" ];
        };
        "Mod+I" = {
          _props.repeat = false;
          _props.hotkey-overlay-title = "Incognito web browser: Firefox";
          spawn = [
            "firefox"
            "--private-window"
          ];
        };
        "Mod+Y" = {
          _props.repeat = false;
          _props.hotkey-overlay-title = "Youtube";
          spawn = [
            "firefox"
            "--new-window"
            "youtube.com"
          ];
        };
      };
      _children = [
        {
          window-rule = {
            match._props = {
              app-id = "firefox$";
              title = "^Picture-in-Picture$";
            };
            open-floating = true;
          };
        }
      ];
    })
    (lib.mkIf (config.programs.rmpc.enable && config.programs.ghostty.enable) {
      binds."Mod+M" = {
        _props.repeat = false;
        _props.hotkey-overlay-title = "Music player: rmpc";
        spawn = [
          "ghostty"
          "-e"
          "rmpc"
        ];
      };
    })
    (lib.mkIf config.programs.zathura.enable {
      binds."Mod+Z" = {
        _props.repeat = false;
        _props.hotkey-overlay-title = "PDF Reader: zathura";
        spawn = [ "zathura" ];
      };
      _children = [
        {
          window-rule = {
            match._props.app-id = "zathura$";
            background-effect.blur = true;
          };
        }
      ];
    })
  ];
}
