# Desktop utilities for the niri/Wayland stack.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    wdisplays
    nwg-look
    playerctl
    wev
    brightnessctl
    pulsemixer
    wl-clipboard
  ];
}
