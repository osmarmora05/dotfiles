{
  description = "osmarmora05 nvim. Thanks to @Adumh00man";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    wrappers.url = "github:BirdeeHub/nix-wrapper-modules";
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }@inputs:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems =
        f: nixpkgs.lib.genAttrs supportedSystems (system: f (import nixpkgs { inherit system; }));
    in
    {
      packages = forAllSystems (
        pkgs:
        let
          minimalPkgs = with pkgs; [
            lua5_1
            tree-sitter
            ripgrep
            fzf
            luarocks
            gcc
            gnumake
            pkg-config
            marksman
          ];

          lspPkgs = with pkgs; [
            nixd
            nil
          ];
        in
        {
          default = inputs.wrappers.wrappers.neovim.wrap {
            inherit pkgs;
            env = {
              "CONFIG_ROOT" = ./.;
            };
            runtimePkgs = minimalPkgs ++ lspPkgs;
            settings.config_directory = ./.;
          };

          minimal = inputs.wrappers.wrappers.neovim.wrap {
            inherit pkgs;
            env = {
              "CONFIG_ROOT" = ./.;
            };
            runtimePkgs = minimalPkgs;
            settings.config_directory = ./.;
          };
        }
      );
    };
}
