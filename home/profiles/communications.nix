{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  cfg = config.local.serein;
in
{
  options.local.serein = {
    enable = lib.mkEnableOption "Serein";
    package = lib.mkOption {
      type = lib.types.package;
      default = inputs.serein.packages.${pkgs.stdenv.hostPlatform.system}.serein;
      description = "Serein package used by the communications profile.";
    };
  };

  config = {
    home.packages =
      (with pkgs; [
        teams-for-linux
        slack
        zoom-us
      ])
      ++ lib.optional cfg.enable cfg.package;

    # Discord URLs open/focus Serein; navigating to their target is not yet supported.
    xdg.desktopEntries."cz.viceverse.serein" = lib.mkIf cfg.enable {
      name = "Serein";
      comment = "Experimental unofficial native Discord client";
      exec = "${cfg.package}/bin/serein %u";
      icon = "serein";
      terminal = false;
      categories = [
        "Network"
        "InstantMessaging"
      ];
      mimeType = [ "x-scheme-handler/discord" ];
      settings.StartupWMClass = "cz.viceverse.serein";
    };

    xdg.mimeApps.defaultApplications = {
      "x-scheme-handler/discord" = lib.mkIf cfg.enable "cz.viceverse.serein.desktop";
      "x-scheme-handler/slack" = "slack.desktop";
      "x-scheme-handler/msteams" = "teams-for-linux.desktop";
      "x-scheme-handler/zoommtg" = "Zoom.desktop";
      "x-scheme-handler/zoomus" = "Zoom.desktop";
      "x-scheme-handler/zoomphonecall" = "Zoom.desktop";
      "x-scheme-handler/tel" = "Zoom.desktop";
      "x-scheme-handler/callto" = "Zoom.desktop";
    };
  };
}
