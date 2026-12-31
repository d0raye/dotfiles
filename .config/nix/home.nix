# home-manager によるホームディレクトリの設定
{ username, tmux-themepack, ... }:

{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.${username} = {
      # 互換性維持のための値。home-manager を更新しても、変更履歴を確認せずに上げない
      home.stateVersion = "27.05";

      # ~/.local/share/tmux-themepack に配置し、.config/tmux/tmux.conf から読み込む
      xdg.dataFile."tmux-themepack".source = tmux-themepack;
    };
  };
}
