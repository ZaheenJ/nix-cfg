{ avenPackage, pkgs, ... }:
{
  home.packages = with pkgs; [
    avenPackage
    tickrs
    xkcdpass
    figlet
    termdown
  ];
}
