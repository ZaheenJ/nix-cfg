{ lib, ... }:
let
  workspaceBinds = lib.mergeAttrsList (
    map (number: {
      "Mod+${toString number}".focus-workspace._args = [ number ];
      "Mod+Shift+${toString number}".move-column-to-workspace._args = [ number ];
      "Mod+Ctrl+${toString number}" = {
        _props.repeat = false;
        move-window-to-workspace = {
          _args = [ number ];
          _props.focus = false;
        };
      };
    }) (lib.range 1 9)
  );
in
{
  wayland.windowManager.niri.settings.binds = workspaceBinds // {
    "Mod+O" = {
      _props.repeat = false;
      toggle-overview = { };
    };
    "Mod+Ctrl+Slash" = {
      _props.repeat = false;
      show-hotkey-overlay = { };
    };
    "Mod+B" = {
      _props.repeat = false;
      _props.hotkey-overlay-title = "Toggle bar";
      spawn = [
        "noctalia"
        "msg"
        "bar-toggle"
      ];
    };
    "Mod+Shift+D" = {
      _props.repeat = false;
      power-off-monitors = { };
    };
    "Mod+Escape" = {
      _props.repeat = false;
      _props.allow-inhibiting = false;
      toggle-keyboard-shortcuts-inhibit = { };
    };
    "Mod+R" = {
      _props.repeat = false;
      _props.hotkey-overlay-title = "Application Launcher";
      spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "launcher"
      ];
    };
    "Mod+V" = {
      _props.repeat = false;
      _props.hotkey-overlay-title = "Clipboard Manager";
      spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "clipboard"
      ];
    };
    "Mod+Period" = {
      _props.repeat = false;
      _props.hotkey-overlay-title = "Settings";
      spawn = [
        "noctalia"
        "msg"
        "settings-toggle"
      ];
    };
    "Mod+N" = {
      _props.repeat = false;
      _props.hotkey-overlay-title = "Notification Center";
      spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "control-center"
        "notifications"
      ];
    };
    "Mod+Shift+L" = {
      _props.repeat = false;
      _props.hotkey-overlay-title = "Lock Screen";
      spawn = [
        "noctalia"
        "msg"
        "session"
        "lock"
      ];
    };
    "Mod+Ctrl+Q" = {
      _props.repeat = false;
      quit = { };
    };

    XF86AudioRaiseVolume = {
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "volume-up"
      ];
    };
    XF86AudioLowerVolume = {
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "volume-down"
      ];
    };
    XF86AudioMute = {
      _props.repeat = false;
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "volume-mute"
      ];
    };
    XF86AudioMicMute = {
      _props.repeat = false;
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "mic-mute"
      ];
    };
    XF86AudioPlay = {
      _props.repeat = false;
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "media"
        "toggle"
      ];
    };
    XF86AudioStop = {
      _props.repeat = false;
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "media"
        "stop"
      ];
    };
    XF86AudioPrev = {
      _props.repeat = false;
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "media"
        "previous"
      ];
    };
    XF86AudioNext = {
      _props.repeat = false;
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "media"
        "next"
      ];
    };
    XF86MonBrightnessUp = {
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "brightness-up"
      ];
    };
    XF86MonBrightnessDown = {
      _props.allow-when-locked = true;
      spawn = [
        "noctalia"
        "msg"
        "brightness-down"
      ];
    };

    "Mod+X" = {
      _props.repeat = false;
      close-window = { };
    };
    "Mod+F" = {
      _props.repeat = false;
      maximize-column = { };
    };
    "Mod+Shift+F" = {
      _props.repeat = false;
      expand-column-to-available-width = { };
    };
    "Mod+Ctrl+F" = {
      _props.repeat = false;
      fullscreen-window = { };
    };
    "Mod+Space" = {
      _props.repeat = false;
      toggle-window-floating = { };
    };
    "Mod+Shift+Space" = {
      _props.repeat = false;
      switch-focus-between-floating-and-tiling = { };
    };
    "Mod+Ctrl+T" = {
      _props.repeat = false;
      toggle-column-tabbed-display = { };
    };
    "Mod+Tab" = {
      _props.repeat = false;
      focus-window-previous = { };
    };
    "Mod+Shift+Tab" = {
      _props.repeat = false;
      focus-workspace-previous = { };
    };
    "Mod+H" = {
      focus-column-or-monitor-left = { };
    };
    "Mod+J" = {
      focus-window-or-workspace-down = { };
    };
    "Mod+K" = {
      focus-window-or-workspace-up = { };
    };
    "Mod+L" = {
      focus-column-or-monitor-right = { };
    };
    "Mod+Ctrl+H" = {
      move-column-left-or-to-monitor-left = { };
    };
    "Mod+Ctrl+J" = {
      move-window-down-or-to-workspace-down = { };
    };
    "Mod+Ctrl+K" = {
      move-window-up-or-to-workspace-up = { };
    };
    "Mod+Ctrl+L" = {
      move-column-right-or-to-monitor-right = { };
    };
    "Mod+Alt+H" = {
      focus-monitor-left = { };
    };
    "Mod+Alt+L" = {
      focus-monitor-right = { };
    };
    "Mod+Alt+J" = {
      move-column-to-workspace-down = { };
    };
    "Mod+Alt+K" = {
      move-column-to-workspace-up = { };
    };
    "Mod+Alt+Ctrl+H" = {
      move-workspace-to-monitor-left = { };
    };
    "Mod+Alt+Ctrl+J" = {
      move-workspace-down = { };
    };
    "Mod+Alt+Ctrl+L" = {
      move-workspace-to-monitor-right = { };
    };
    "Mod+Alt+Ctrl+K" = {
      move-workspace-up = { };
    };
    "Mod+WheelScrollDown" = {
      _props.cooldown-ms = 150;
      focus-workspace-down = { };
    };
    "Mod+WheelScrollUp" = {
      _props.cooldown-ms = 150;
      focus-workspace-up = { };
    };
    "Mod+Ctrl+WheelScrollDown" = {
      _props.cooldown-ms = 150;
      move-column-to-workspace-down = { };
    };
    "Mod+Ctrl+WheelScrollUp" = {
      _props.cooldown-ms = 150;
      move-column-to-workspace-up = { };
    };
    "Mod+WheelScrollRight" = {
      focus-column-right = { };
    };
    "Mod+WheelScrollLeft" = {
      focus-column-left = { };
    };
    "Mod+Ctrl+WheelScrollRight" = {
      move-column-right = { };
    };
    "Mod+Ctrl+WheelScrollLeft" = {
      move-column-left = { };
    };
    "Mod+Shift+WheelScrollDown" = {
      focus-column-right = { };
    };
    "Mod+Shift+WheelScrollUp" = {
      focus-column-left = { };
    };
    "Mod+Ctrl+Shift+WheelScrollDown" = {
      move-column-right = { };
    };
    "Mod+Ctrl+Shift+WheelScrollUp" = {
      move-column-left = { };
    };

    "Mod+BracketLeft" = {
      consume-or-expel-window-left = { };
    };
    "Mod+BracketRight" = {
      consume-or-expel-window-right = { };
    };
    "Mod+C" = {
      center-column = { };
    };
    "Mod+Ctrl+C" = {
      center-visible-columns = { };
    };
    "Mod+Minus" = {
      set-column-width = {
        _args = [ "-10%" ];
      };
    };
    "Mod+Equal" = {
      set-column-width = {
        _args = [ "+10%" ];
      };
    };
    "Mod+Ctrl+Minus" = {
      _props.repeat = false;
      switch-preset-column-width-back = { };
    };
    "Mod+Ctrl+Equal" = {
      _props.repeat = false;
      switch-preset-column-width = { };
    };
    "Mod+Shift+Minus" = {
      set-window-height = {
        _args = [ "-10%" ];
      };
    };
    "Mod+Shift+Equal" = {
      set-window-height = {
        _args = [ "+10%" ];
      };
    };
    "Mod+P" = {
      _props.repeat = false;
      set-dynamic-cast-window = { };
    };
    "Mod+Ctrl+P" = {
      _props.repeat = false;
      clear-dynamic-cast-target = { };
    };
    "Mod+S" = {
      _props.repeat = false;
      _props.hotkey-overlay-title = "Capture region";
      spawn = [
        "noctalia"
        "msg"
        "screenshot-region"
        "--no-annotate"
      ];
    };
    "Mod+Shift+S" = {
      _props.repeat = false;
      _props.hotkey-overlay-title = "Capture and annotate region";
      spawn = [
        "noctalia"
        "msg"
        "screenshot-region"
        "--annotate"
      ];
    };
  };
}
