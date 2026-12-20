# dotfiles

Personal dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Included Packages

- `nvim` (`~/.config/nvim`)
- `ghostty` (`~/.config/ghostty`)
- `zsh` (`~/.zshrc`, `~/.zprofile`, `~/.zshenv`, `~/.config/zsh/`, `~/.config/fsh/`)
- `starship` (`~/.config/starship.toml`)
- `fastfetch` (`~/.config/fastfetch`)
- `yazi` (`~/.config/yazi`)
- `rime-ice` (`~/Library/Rime`, git submodule `iDvel/rime-ice`, macOS only)
- `rime` (`~/Library/Rime`, `~/.local/bin`, `~/Library/LaunchAgents`, personal Rime patches & scripts, macOS only)

## Usage

### Initial setup on a new machine

```bash
git clone https://github.com/yubai7063/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Install packages via Homebrew / Linuxbrew (macOS casks are skipped automatically on Linux)
brew bundle --file=Brewfile

# Link all dotfiles to $HOME
./install.sh
```

### Manage individual packages

```bash
# Link a package
stow -v nvim

# Unlink a package
stow -D -v nvim
```
