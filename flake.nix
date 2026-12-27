{
  description = "Modular Home Manager user configurations - Red's machines";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-utils.url = "github:numtide/flake-utils";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      hyprland,
      stylix,
      flake-utils,
      zen-browser,
      firefox-addons,
      ...
    }@inputs:
    let
      lib = nixpkgs.lib;
      dirContents = lib.readDir ./.;
      userFiles = lib.filterAttrs (
        n: t: (t == "regular" || t == "symlink") && lib.hasSuffix ".nix" n && n != "flake.nix"
      ) dirContents;
      homeModules = lib.mapAttrs' (
        n: _: lib.nameValuePair (lib.removeSuffix ".nix" n) (./${n})
      ) userFiles;
    in
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        mkHomeConfig =
          username: module:
          home-manager.lib.homeManagerConfiguration {
            inherit pkgs;
            extraSpecialArgs = { inherit inputs; };
            modules = [
              { home.username = username; }
              { nixpkgs.config.allowUnfree = true; }
              stylix.homeModules.stylix
              module
            ];
          };
      in
      {
        legacyPackages.homeConfigurations = builtins.mapAttrs mkHomeConfig homeModules;
      }
      // {
        inherit homeModules;
      }
    );
}
