{ config, lib, ... }:
let
  powerWatcher = lib.head config.systemd.user.services.power-watcher.Service.ExecStart;
  refreshRate = "${powerWatcher} --refresh-only";
  laptop = "eDP-1";
  samsung = "Samsung Electric Company C32R50x H4CX605453Y";
  dell = "Dell Inc. DELL D2721H 7C0JQ23";
  acer = "Acer Technologies MG275U X2 163002EF12X00";
in
{
  services.kanshi = {
    enable = true;
    settings = [
      {
        profile = {
          name = "mobile";
          exec = refreshRate;
          outputs = [
            {
              criteria = laptop;
              status = "enable";
              position = "0,0";
              scale = 1.5;
            }
          ];
        };
      }
      {
        profile = {
          name = "monitor-left";
          exec = refreshRate;
          outputs = [
            {
              criteria = samsung;
              status = "enable";
              position = "0,0";
              scale = 1.0;
            }
            {
              criteria = laptop;
              status = "enable";
              position = "1920,0";
              scale = 1.5;
            }
          ];
        };
      }
      {
        profile = {
          name = "dorm";
          exec = refreshRate;
          outputs = [
            {
              criteria = dell;
              status = "enable";
              mode = "1920x1080@60Hz";
              position = "0,0";
              scale = 1.0;
              transform = "normal";
            }
            {
              criteria = laptop;
              status = "enable";
              position = "1920,0";
              scale = 1.5;
              transform = "normal";
              adaptiveSync = true;
            }
            {
              criteria = acer;
              status = "enable";
              mode = "2560x1440@210Hz";
              # Niri rounds the laptop's scaled width up to 1707 for overlap checks.
              position = "3627,0";
              scale = 1.25;
              transform = "normal";
              adaptiveSync = true;
            }
          ];
        };
      }
    ];
  };
}
