{
  description = "d0rpro nix-darwin configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    # nixpkgs の tmuxPlugins に無いため、リポジトリを直接取得する
    tmux-themepack = {
      url = "github:jimeh/tmux-themepack";
      flake = false;
    };
  };

  outputs = { nix-darwin, home-manager, nix-homebrew, tmux-themepack, ... }:
    let
      username = "d0raye";
    in
    {
      darwinConfigurations."d0rpro" = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";

        # 各モジュールの引数として渡す値
        specialArgs = { inherit username tmux-themepack; };

        modules = [
          ./system.nix

          nix-homebrew.darwinModules.nix-homebrew
          ./homebrew.nix

          ./macos.nix

          home-manager.darwinModules.home-manager
          ./home.nix
        ];
      };
    };
}
