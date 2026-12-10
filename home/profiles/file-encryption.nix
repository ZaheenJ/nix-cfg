{
  config,
  lib,
  pkgs,
  ...
}:
let
  identity = "${config.xdg.configHome}/age/yubikey.identity";
  ageFolder = pkgs.writeShellApplication {
    name = "age-folder";
    runtimeInputs = with pkgs; [
      age
      coreutils
      gnutar
    ];
    text = builtins.readFile ./file-encryption/age-folder.sh;
  };
  aliases = quote: {
    age_e = "age -e -i ${quote identity}";
    age_d = "age -d -i ${quote identity}";
    age_fe = "${lib.getExe ageFolder} encrypt ${quote identity}";
    age_fd = "${lib.getExe ageFolder} decrypt ${quote identity}";
  };
in
{
  home.packages = with pkgs; [
    age
    age-plugin-fido2prf
  ];

  programs.fish.shellAliases = aliases lib.escapeShellArg;
  programs.nushell.shellAliases = aliases (lib.hm.nushell.toNushell { });
}
