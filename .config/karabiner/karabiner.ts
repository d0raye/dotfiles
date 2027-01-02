// Karabiner-Elements のキー変更の定義
//
// `bun run build` で karabiner.json の "Default profile" に書き込む
// (ルールは丸ごと置き換わる。デバイス設定などは karabiner.json 側の値が残る)
import {
  ifApp,
  ifInputSource,
  ifKeyboardType,
  map,
  rule,
  writeToProfile,
} from 'karabiner.ts'

const ifAnsiOrIso = ifKeyboardType(['ansi', 'iso'])
const ifJis = ifKeyboardType(['jis'])
const ifWezTerm = ifApp('^com\\.github\\.wez\\.wezterm')
const ifJapanese = ifInputSource([{ language: 'ja' }])

const rules = [
  // JIS 配列では、[ の位置のキーコードが close_bracket になる
  rule('Ctrl+[ also sends Eisuu (for Vim)').manipulators([
    map('open_bracket', 'control')
      .to('open_bracket', 'control')
      .to('japanese_eisuu')
      .condition(ifAnsiOrIso),
    map('close_bracket', 'control')
      .to('close_bracket', 'control')
      .to('japanese_eisuu')
      .condition(ifJis),
  ]),

  rule('Ctrl+] also sends Eisuu (for Neovim terminal mode)', ifAnsiOrIso).manipulators([
    map('close_bracket', 'control')
      .to('close_bracket', 'control')
      .to('japanese_eisuu'),
  ]),

  rule('Esc also sends Eisuu (for Vim)').manipulators([
    map('escape').to('escape').to('japanese_eisuu'),
  ]),

  rule('Ctrl+O also sends Eisuu (for Claude Code transcript)', ifWezTerm).manipulators([
    map('o', 'control')
      .to('o', 'control')
      .to('japanese_eisuu'),
  ]),

  rule('Ctrl+K converts to Katakana (WezTerm)', ifWezTerm, ifJapanese).manipulators([
    map('k', 'control').to('f7'),
  ]),

  rule('Ctrl+L converts to full-width alphanumerics (WezTerm)', ifWezTerm, ifJapanese).manipulators([
    map('l', 'control').to('f9'),
  ]),

  rule('Option+L sleeps the display (like Win+L on Windows)').manipulators([
    map('l', 'option').toConsumerKey('eject', ['control', 'shift']),
  ]),
]

const dryRun = process.argv.includes('--dry-run')
writeToProfile(dryRun ? '--dry-run' : 'Default profile', rules, {}, {
  // Simple modifications は上のルールより先に適用される
  // macOS (hidutil) 側で変換すると Karabiner のルールが Control と認識できないため、ここで変換する
  simple_modifications: [map('caps_lock').to('left_control')],
})
