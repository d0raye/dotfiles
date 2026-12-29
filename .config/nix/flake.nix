{
  description = "d0rpro nix-darwin configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
  };

  outputs = inputs@{ self, nixpkgs, nix-darwin, nix-homebrew }: {
    darwinConfigurations."d0rpro" = nix-darwin.lib.darwinSystem {
      system = "aarch64-darwin";
      modules = [
        nix-homebrew.darwinModules.nix-homebrew
        {
          nix-homebrew = {
            enable = true;
            enableRosetta = false;
            user = "d0raye";
            autoMigrate = true;
          };
        }

        ({ pkgs, ... }: {
          # Determinate Nix が Nix 本体を管理するため、nix-darwin 側の管理は無効にする
          nix.enable = false;

          # 互換性維持のための値。nix-darwin を更新しても、変更履歴を確認せずに上げない
          system.stateVersion = 6;

          system.primaryUser = "d0raye";
          nixpkgs.config.allowUnfree = true;

          environment.systemPackages = with pkgs; [
            claude-code
            git
            neovim
            ripgrep
            tmux
          ];

          homebrew = {
            enable = true;
            # ここに書いていない Homebrew パッケージも削除しない
            onActivation.cleanup = "none";

            brews = [
              # nixpkgs 版は依存の romkatv_libgit2 がビルドできないため Homebrew 版を使う (2026-12 時点)
              # 読み込みは .config/zsh/.zshrc で行う
              "powerlevel10k"
            ];
            casks = [
              "font-udev-gothic-nf"
              "google-chrome"
              "google-drive"
              "karabiner-elements"
              "keyboardcleantool"
              "microsoft-office"
              "slack"
              "wezterm"
            ];
          };

          programs.zsh.enable = true;
        })
      ];
    };
  };
}
