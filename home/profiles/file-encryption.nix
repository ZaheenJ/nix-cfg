{
  config,
  lib,
  pkgs,
  ...
}:
let
  gpgCommand =
    name: dependencies: text:
    pkgs.writeShellApplication {
      inherit name text;
      runtimeInputs = [ config.programs.gpg.package ] ++ dependencies;
    };
  gpgFolder = gpgCommand "gpg-folder" [ pkgs.coreutils pkgs.gnutar ] (
    builtins.readFile ./file-encryption/gpg-folder.sh
  );
  gpgFolderCommand =
    name: operation:
    pkgs.writeShellApplication {
      inherit name;
      text = ''exec ${lib.getExe gpgFolder} ${operation} "$@"'';
    };
in
{
  programs.gpg.enable = true;
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-qt;
  };

  home.packages = [
    (gpgCommand "gpg_e" [ ] ''exec gpg --no-symkey-cache --symmetric "$@"'')
    (gpgCommand "gpg_d" [ ] ''exec gpg --no-symkey-cache --decrypt "$@"'')
    gpgFolder
    (gpgFolderCommand "gpg_fe" "encrypt")
    (gpgFolderCommand "gpg_fd" "decrypt")
  ];
}
