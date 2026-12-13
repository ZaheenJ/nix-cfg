{ pkgs, ... }:
let
  inherit (pkgs) discord;

  # This release needs an explicit module path when its updater cannot initialize in the Nix store.
  discordWithBundledModules = discord.override {
    unwrappedDiscord = discord.unwrappedDiscord.overrideAttrs (oldAttrs: {
      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.jq ];
      postInstall = oldAttrs.postInstall + ''
        discord_root="$out/opt/Discord"
        build_info="$discord_root/resources/build_info.json"
        jq -e --arg modules "$discord_root/modules" \
          '.disableUpdater = true | .localModulesRoot = $modules' \
          "$build_info" > build-info.json
        mv build-info.json "$build_info"
      '';
    });
  };
in
{
  home.packages = [ (if discord.version == "1.0.171" then discordWithBundledModules else discord) ];
}
