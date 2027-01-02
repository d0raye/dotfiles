# Nix 本体、ユーザー、パッケージ、シェルの設定
{ pkgs, username, ... }:

{
  # Determinate Nix が Nix 本体を管理するため、nix-darwin 側の管理は無効にする
  nix.enable = false;

  # 互換性維持のための値。nix-darwin を更新しても、変更履歴を確認せずに上げない
  system.stateVersion = 6;

  system.primaryUser = username;
  users.users.${username}.home = "/Users/${username}";

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    bun
    claude-code
    git
    neovim
    nodejs
    ripgrep
    tmux
  ];

  programs.zsh = {
    enable = true;
    promptInit = ""; # プロンプトは Powerlevel10k (.config/zsh/.zshrc) で設定する
  };
}
