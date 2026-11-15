{ inputs, pkgs, ... }:
{
  imports = [
    # GU605MY = same platform as this GU605MI (4090 vs 4070, both Ada).
    # Brings: hwdb key fixes, nvidia dynamicBoost, early-KMS i915, Intel
    # media/compute runtimes (+32-bit), prime offload + bus IDs, asusd.
    inputs.nixos-hardware.nixosModules.asus-zephyrus-gu605my
    ./hardware-configuration.nix
    ./hardware.nix
    ./boot.nix
    ./performance.nix
    ../../modules/nixos/core.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/desktop-niri.nix
    ../../modules/nixos/desktop-plasma.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/tailscale.nix
    inputs.gaze.nixosModules.default
  ];

  networking.hostName = "home-g16";

  users.users.zaheenj = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "input"
    ];
    shell = pkgs.fish;
  };

  system.stateVersion = "26.05";
}
