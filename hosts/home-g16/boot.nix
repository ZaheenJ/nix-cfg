{ pkgs, lib, ... }:
{
  imports = [ ../../modules/nixos/boot.nix ];

  # Secure Boot via lanzaboote, signing with the pre-existing sbctl keys
  # (copied from Arch's /var/lib/sbctl at install time). systemd-boot (the
  # lzbt-signed copy in EFI/systemd) is the sole boot manager and auto-detects
  # Windows. Never run `bootctl install` here.
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = false;
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    # Keep generations few on the ESP shared with Windows.
    configurationLimit = 4;
  };

  # lanzaboote's loader.conf reads this option; the default "keep" stays in
  # the firmware's low-res console mode and doesn't clear the BGRT logo,
  # making the menu render over a giant pixelated OEM logo.
  boot.loader.systemd-boot.consoleMode = "max";

  environment.systemPackages = [ pkgs.sbctl ];
}
