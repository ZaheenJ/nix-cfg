# Home Manager profile for the personal ASUS laptop.
{ lib, pkgs, ... }:
let
  enableLocalAi = false;
in
{
  imports = [
    ../profiles/base.nix
    ../profiles/cloud-ai-tools.nix
    ../profiles/cli-extras.nix
    ../profiles/desktop-agnostic.nix
    ../profiles/browser-extras.nix
    ../profiles/password-manager.nix
    ../profiles/file-encryption.nix
    ../profiles/communications.nix
    ../profiles/media.nix
    ../profiles/music.nix
    ../profiles/gaming.nix
    ../profiles/personal-sync.nix
    ../profiles/niri-desktop.nix
    ./home-g16/power.nix
    ./home-g16/serein.nix
    ./home-g16/discord.nix
    ./home-g16/monitoring.nix
    ./home-g16/kanshi.nix
    ./home-g16/niri.nix
    ./home-g16/noctalia.nix
  ]
  ++ lib.optionals enableLocalAi [
    ../profiles/local-ai-client.nix
    ./home-g16/pi-sandbox.nix
  ];

  home.username = "zaheenj";
  home.homeDirectory = "/home/zaheenj";
  home.stateVersion = "26.05";

  home.packages = [ pkgs.bubblewrap ];

  local.serein.enable = false;
  xdg.mimeApps.defaultApplications."x-scheme-handler/discord" = lib.mkDefault "discord.desktop";

  # Session paths and variables are loaded explicitly by the shared shell modules.
  programs.nushell.loadSessionVariables = false;

  local.nushell.abbreviations = {
    gpg_e = "gpg --no-symkey-cache --symmetric";
    gpg_d = "gpg --no-symkey-cache --decrypt";
    gpg_fe = "gpg-folder encrypt";
    gpg_fd = "gpg-folder decrypt";
  };

  programs.ssh.settings.mandu = {
    hostname = "mandubumz-server";
    user = "mandubumz";
  };

  programs.taskwarrior.extraConfig = ''
    # Include machine-local sync credentials (WingTask)
    include ~/.config/task/sync.rc
  '';
}
