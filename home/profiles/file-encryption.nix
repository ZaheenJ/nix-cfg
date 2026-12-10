{ pkgs, ... }:
{
  home.packages = with pkgs; [
    age
    age-plugin-fido2prf
  ];
}
