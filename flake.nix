{
  description = "Multi-host NixOS and nix-darwin + home-manager configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-darwin.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Keep the Mac's Home Manager revision independent from the laptop's.
    home-manager-darwin = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    nix-plist-manager = {
      url = "github:SushyDev/nix-plist-manager";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # gj1118's Helix fork adds code folding, inline blame, and popup UI options.
    helix = {
      url = "github:gj1118/helix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helix-darwin = {
      url = "github:gj1118/helix";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    # Gaze face-auth package and NixOS module.
    gaze = {
      url = "github:GunduLabs/gaze";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    serein = {
      url = "github:ViceVerse-cz/Serein";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    aven = {
      url = "https://github.com/raine/aven/releases/download/v0.1.57/aven-nix.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-darwin,
      nix-darwin,
      home-manager,
      home-manager-darwin,
      lanzaboote,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      gazePackage = inputs.gaze.packages.${system}.gaze.overrideAttrs (oldAttrs: {
        # nixpkgs requires aws-lc-sys to link against its system library.
        buildInputs = oldAttrs.buildInputs ++ [ nixpkgs.legacyPackages.${system}.aws-lc ];
      });
    in
    {
      nixosConfigurations.home-g16 = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/home-g16
          lanzaboote.nixosModules.lanzaboote
          home-manager.nixosModules.home-manager
          {
            services.gaze.package = gazePackage;
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = {
                inherit inputs;
                avenPackage = inputs.aven.packages.${system}.default;
                helixInput = inputs.helix;
              };
              users.zaheenj = import ./home/hosts/home-g16.nix;
              # When a real file exists where hm wants a symlink (e.g. seeded
              # configs later made declarative), back it up instead of failing.
              backupFileExtension = "hm-bak";
            };
          }
        ];
      };

      darwinConfigurations.mandubumz-server = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/mandubumz-server
          home-manager-darwin.darwinModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = {
                inherit inputs;
                helixInput = inputs.helix-darwin;
              };
              users.mandubumz = import ./home/hosts/mandubumz-server.nix;
              backupFileExtension = "hm-bak";
            };
          }
        ];
      };

      packages.${system}.gaze = gazePackage;

      # `nix fmt` support
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;
      formatter.aarch64-darwin = nixpkgs-darwin.legacyPackages.aarch64-darwin.nixfmt-tree;

      checks.${system} =
        let
          pkgs = inputs.self.nixosConfigurations.home-g16.pkgs;
          piPackages = pkgs.callPackage ./pkgs/pi-extensions { };
        in
        import ./checks {
          inherit pkgs;
          piPackageDir = "${piPackages}/node_modules/billion-context";
        };
      checks.aarch64-darwin = import ./checks {
        pkgs = inputs.self.darwinConfigurations.mandubumz-server.pkgs;
      };
    };
}
