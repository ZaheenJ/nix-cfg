{ lib, pkgs, ... }:
{
  services.desktopManager.plasma6 = {
    enable = true;
    enableQt5Integration = false;
  };

  programs.kde-pim.enable = false;
  services.orca.enable = false;
  services.flatpak.enable = true;

  # Keep the standard Plasma session, excluding the module's optional apps.
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    aurorae
    plasma-browser-integration
    plasma-workspace-wallpapers
    konsole
    (lib.getBin qttools)
    ark
    elisa
    gwenview
    okular
    kate
    ktexteditor
    khelpcenter
    dolphin
    baloo-widgets
    dolphin-plugins
    spectacle
    ffmpegthumbs
    krdp
    kconfig
    qtbase
    plasma-keyboard
    qtvirtualkeyboard
    union
    qrca
    qtsensors
    discover
  ];
}
