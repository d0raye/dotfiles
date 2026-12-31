# Homebrew 本体 (nix-homebrew) と、Homebrew で入れるパッケージ
{ username, ... }:

{
  nix-homebrew = {
    enable = true;
    enableRosetta = false;
    user = username;
    autoMigrate = true;
  };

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
}
