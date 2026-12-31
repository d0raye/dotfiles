# macOS のシステム設定。主に標準から変更しているものを書く
#
# - ここに書いた項目は、システム設定アプリで変更しても次回の適用時にこの値へ戻る
# - 項目を削除しても標準値には戻らず、最後に適用した値が残る
{ config, lib, ... }:

let
  # 専用オプションが無いトラックパッド設定。内蔵用と Bluetooth 用の両方に書き込む
  extraTrackpad.TrackpadFiveFingerPinchGesture = 0;

  # キーボードショートカット (システム設定 > キーボード > キーボードショートカット)
  # parameters は [ 文字コード キーコード 修飾キー ]
  #   文字コード: 65535 = 文字の指定なし
  #   修飾キー: 262144 = Control, 1048576 = Command。同時押しは値を合計する
  symbolicHotKeys = {
    # 前の入力ソースを選択 (Control + Space): 無効
    "60" = { enabled = false; parameters = [ 32 49 262144 ]; };
    # 次の入力ソースを選択: Command + Space
    "61" = { enabled = true; parameters = [ 32 49 1048576 ]; };
    # Spotlight 検索を表示 (Command + Space): 入力ソースの切り替えに使うため無効
    "64" = { enabled = false; parameters = [ 65535 49 1048576 ]; };
  };

  # 適用処理は root で動くため、ユーザーの設定として書き込むにはこれを前に付ける
  asUser =
    let
      user = lib.escapeShellArg config.system.primaryUser;
    in
    ''launchctl asuser "$(id -u -- ${user})" sudo --user=${user} --'';

  writeHotKey = id: { enabled, parameters }:
    let
      value = lib.generators.toPlist { escape = true; } {
        inherit enabled;
        value = {
          inherit parameters;
          type = "standard";
        };
      };
    in
    "${asUser} defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add ${id} ${lib.escapeShellArg value}";
in
{
  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToControl = true;
  };

  system.defaults = {
    NSGlobalDomain = {
      # 外観
      AppleInterfaceStyle = "Dark";
      AppleShowAllExtensions = true;
      AppleShowScrollBars = "Always";

      # キーボード (リピートの単位は約 15ms。小さいほど速い)
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      "com.apple.keyboard.fnState" = true; # F1、F2 などを標準のファンクションキーとして使う

      # マウス・トラックパッド
      AppleEnableSwipeNavigateWithScrolls = false;
      "com.apple.swipescrolldirection" = false; # ナチュラルなスクロールを無効にする
      "com.apple.trackpad.forceClick" = false;
      "com.apple.trackpad.scaling" = 1.5;
    };

    ".GlobalPreferences"."com.apple.mouse.scaling" = 1.5;

    dock = {
      autohide = true;
      show-recents = false;
      showDesktopGestureEnabled = false;
      showMissionControlGestureEnabled = false;
      tilesize = 40;
      wvous-br-corner = 1; # 右下のホットコーナーを無効にする

      persistent-apps = [
        "/System/Applications/Apps.app"
        "/Applications/Google Chrome.app"
        "/System/Applications/System Settings.app"
        "/Applications/WezTerm.app"
      ];
    };

    finder = {
      FXPreferredViewStyle = "Nlsv"; # リスト表示
      NewWindowTarget = "Home";
      ShowPathbar = true;
      ShowStatusBar = true;
    };

    trackpad = {
      Clicking = true;
      TrackpadThreeFingerDrag = true;

      # 感圧クリックと触覚フィードバックを無効にする
      ActuateDetents = false;
      ForceSuppressed = true;

      # 使わないジェスチャを無効にする (0 = 無効)
      TrackpadRotate = false;
      TrackpadTwoFingerDoubleTapGesture = false;
      TrackpadTwoFingerFromRightEdgeSwipeGesture = 0;
      TrackpadThreeFingerTapGesture = 0;
      TrackpadThreeFingerHorizSwipeGesture = 0;
      TrackpadThreeFingerVertSwipeGesture = 0;
      TrackpadFourFingerHorizSwipeGesture = 0;
      TrackpadFourFingerPinchGesture = 0;
      TrackpadFourFingerVertSwipeGesture = 0;
    };

    WindowManager = {
      EnableStandardClickToShowDesktop = false; # 壁紙クリックでデスクトップを表示しない
      EnableTiledWindowMargins = false; # タイル表示したウインドウの間に余白を入れない
    };

    controlcenter.BatteryShowPercentage = true;

    # 専用オプションが無い設定
    CustomUserPreferences = {
      NSGlobalDomain = {
        NSCloseAlwaysConfirmsChanges = true; # 書類を閉じるときに変更を保存するか確認する
        "com.apple.scrollwheel.scaling" = 1;
      };
      "com.apple.finder".ShowRecentTags = false;
      "com.apple.AppleMultitouchTrackpad" = extraTrackpad;
      "com.apple.driver.AppleBluetoothMultitouch.trackpad" = extraTrackpad;
    };
  };

  # CustomUserPreferences で書くと他のショートカットの設定が消えるため、-dict-add で対象だけを更新する
  system.activationScripts.postActivation.text = ''
    echo >&2 "keyboard shortcuts..."
    ${lib.concatStringsSep "\n" (lib.mapAttrsToList writeHotKey symbolicHotKeys)}

    # 可能な範囲で、再ログインせずに設定を反映する
    ${asUser} /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u || true
  '';
}
