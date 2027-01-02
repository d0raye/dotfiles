# dotfiles

Personal dotfiles for macOS with XDG Base Directory support.

## Installation

```bash
git clone https://github.com/d0raye/dotfiles.git ~/dotfiles
cd ~/dotfiles
./scripts/install.sh
exec zsh
```

## Nix (macOS)

System packages and Homebrew apps are managed with [nix-darwin](https://github.com/nix-darwin/nix-darwin) in `.config/nix/`. [home-manager](https://github.com/nix-community/home-manager) runs as a nix-darwin module and manages some files in the home directory.

- `flake.nix` - Inputs, host name, user name, and the list of modules
- `system.nix` - Nix, user, system packages, and zsh
- `homebrew.nix` - Homebrew packages and apps
- `macos.nix` - macOS system settings (Dock, Finder, keyboard, trackpad, etc.)
- `home.nix` - home-manager

Install [Determinate Nix](https://docs.determinate.systems/) first, then apply the configuration for the first time:

```bash
sudo nix run github:nix-darwin/nix-darwin#darwin-rebuild -- switch --flake ~/dotfiles/.config/nix#d0rpro
```

After editing these files, apply the changes:

```bash
sudo darwin-rebuild switch --flake ~/dotfiles/.config/nix#d0rpro
```

To update package versions, update `flake.lock` and then apply again:

```bash
nix flake update --flake ~/dotfiles/.config/nix
```

Notes:

- The host name (`d0rpro`) and user name (`d0raye`) are hardcoded in `flake.nix`. Change them when using another machine.
- Settings listed in `macos.nix` are reset to those values on every apply, even if changed in System Settings.
- Run `git add` on new files under `.config/nix/` before applying. Nix cannot see untracked files.

## Karabiner-Elements

Key remapping rules are written in TypeScript with [karabiner.ts](https://github.com/evan-liu/karabiner.ts) in `.config/karabiner/karabiner.ts`. After editing it, regenerate `karabiner.json`:

```bash
cd ~/dotfiles/.config/karabiner
bun install
bun run dry-run  # Print the generated rules without writing
bun run build    # Write to karabiner.json
```

`build` replaces all complex modification rules and the "For all devices" simple modifications in `Default profile`, so changes made in the Karabiner-Elements app are lost. Other settings, such as per-device settings, are kept.

## Uninstall

```bash
./scripts/install.sh uninstall
```

## Structure

```
dotfiles/
├── .config/
│   ├── nvim/          # Neovim (Lua + Lazy.nvim)
│   ├── wezterm/       # WezTerm terminal
│   ├── tmux/          # Tmux
│   ├── karabiner/     # Karabiner-Elements
│   ├── nix/           # nix-darwin + Homebrew (flake)
│   └── zsh/           # Zsh config (XDG compliant)
│       ├── .zshrc
│       └── .p10k.zsh
├── home/
│   └── .zshenv        # Sets ZDOTDIR for XDG support
└── scripts/
    └── install.sh     # Symlink installer
```

## Local Overrides

Create these files for machine-specific settings (not tracked in git):

- `~/.config/zsh/.zshenv.local`
- `~/.config/zsh/.zshrc.local`
