{ importNpmLock, nodejs }:
importNpmLock.buildNodeModules {
  npmRoot = ./.;
  inherit nodejs;
  derivationArgs = {
    npmFlags = [ "--legacy-peer-deps" ];
    postInstall = ''
      node ${./.}/patch-output-budget.mjs "$out/node_modules/billion-context"
    '';
  };
}
