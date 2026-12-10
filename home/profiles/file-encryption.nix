{
  config,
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
  gpgFolderCommand =
    name: operation:
    gpgCommand name [ pkgs.coreutils pkgs.gnutar ] ''
      operation=${operation}
      ${builtins.readFile ./file-encryption/gpg-folder.sh}
    '';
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
    (gpgFolderCommand "gpg_fe" "encrypt")
    (gpgFolderCommand "gpg_fd" "decrypt")
  ];
}
