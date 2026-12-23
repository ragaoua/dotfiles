# dotfiles

## Global prerequisites

```bash
brew install make stow

sudo mkdir -p /etc/profile.d
# Source scripts in /etc/profile.d, for instance:
cat >>/etc/profile <<EOF
if [ -d /etc/profile.d ] ; then
	for script in /etc/profile.d/*.sh ; do
		if [ -r "$script" ] ; then
			. "$script"
		fi
	done
fi
EOF

sudo mkdir -p /usr/local/bin # Make sure it's in the PATH
```

## AeroSpace

```bash
brew install --cask nikitabobko/tap/aerospace
brew install FelixKratz/formulae/borders FelixKratz/formulae/sketchybar jq
make aerospace
```

## Bash

```bash
make bash
```

Then:

- Add `stty werase undef` to "`/etc/bashrc`."

## Command Palette

```bash
brew install fzf jq
make command_palette
```

## Csql

Prerequisites: [kp](#kp)

```bash
brew install libpq fzf
gcloud components install cloud-sql-proxy
make kp csql
```

## Envx

```bash
brew install gnupg
make envx

# If needed, create a key first: gpg --full-generate-key
envx init <gpg-id>
```

## Fzf

```bash
brew install fzf gawk grep gnu-sed coreutils
git submodule update --init fzf/vendor/fzf-tab-completion
make fzf
```

Ctrl-Tab opens
[fzf-tab-completion](https://github.com/lincheney/fzf-tab-completion) (bash
completions picked in fzf). It relies on the Ghostty and tmux configs
(`make ghostty tmux`) to send Ctrl-Tab to the shell.

To update fzf-tab-completion:

```bash
git submodule update --remote fzf/vendor/fzf-tab-completion
```

## Ghostty

```bash
brew install --cask ghostty
brew install tmux
make ghostty
```

### Theme

Install a theme. e.g:

```bash
mkdir -p "$HOME/.config/ghostty/themes"
curl \
    "https://raw.githubusercontent.com/catppuccin/ghostty/refs/heads/main/themes/catppuccin-macchiato.conf" \
    -o "$HOME/.config/ghostty/themes/catppuccin-macchiato"
```

### Background

Put a file named "background.png" in the "$HOME/.config/ghostty/" directory. It
will be picked up by the config to use as the background. If missing, keeps the
default background.

Then reload the Ghostty config (Cmd + Shift + ,).

## Git

```bash
make git
```

## Hex

Prerequisites: [OpenCode](#opencode), `claude code`, `terminal-notifier`

Quit Hex, move any existing `~/Library/Application Support/hex/settings.json`
out of the way, then:

```bash
make hex
```

The config uses OpenCode (for meeting transcripts summarization and dictation
rewrite), so make sure to set it up properly.

## Hunk

```bash
brew install hunk

# Move the existing config `~/.config/hunk/config.toml` out of the way
mv "${HOME}/.config/hunk/config.toml" "${HOME}/.config/hunk/config.toml.bak"
make hunk
```

## Karabiner

```bash
brew install --cask karabiner-elements
make karabiner
```

## Kp

```bash
brew install --cask keepassxc
brew install gnupg fzf
make kp
```

```bash
# If needed, create a key first: gpg --full-generate-key

# Init kp once (again whenever the keepass db's password changes)
kp init <gpg-key-id>
# kp points at ~/.local/share/kp/db.kdbx by default; create a db there,
# override with KEEPASS_DB, or symlink a db at that location
mkdir -p "$HOME/.local/share/kp" && ln -s <db-path> "$HOME/.local/share/kp/db.kdbx"
```

## Kubernetes

```bash
brew install kubectl
make kubernetes
```

## macOS

The macOS configuration contains:

- `NSWindowShouldDragOnGesture`, stored in
  `macos/config/GlobalPreferences.plist`.
- The Caps Lock delay override, stored in a LaunchAgent plist that reapplies it
  whenever you log in.

Install and apply the configuration with:

```bash
make macos
```

The LaunchAgent will also run automatically at future logins. The current global
preference may require affected applications to be restarted.

## Neovim

This config has been heavily inspired by the
[kickstart project](https://github.com/nvim-lua/kickstart.nvim), but it isn't a
fork per say. I wanted to write the config myself and make sure I understand
(almost) every piece of code / config my neovim setup uses. Plus, I did want to
make sure the config isn't bloated with stuff and keymaps and settings I'm not
gonna be using.

The kickstart config commit : 3338d39. If anything breaks in the future (maybe
due to a neovim update or a plugin update), take a look at the kickstart github
and see if maybe they addressed it.

### Installation

```bash
# ripgrep for telescope, npm for installing mason packages
brew install ripgrep npm
```

(Eventually) backup the current config :

```bash
mv "${HOME}/.config/nvim" "${HOME}/.config/nvim.bak"
mv "${HOME}/.local/share/nvim" "${HOME}/.local/share/nvim.bak"
mv "${HOME}/.local/state/nvim" "${HOME}/.local/state/nvim.bak"
mv "${HOME}/.cache/nvim" "${HOME}/.cache/nvim.bak"
```

Then:

```bash
brew install neovim
make nvim
```

## Notes

```bash
make notes
make tmux
```

## OpenCode

(Eventually) backup the current config :

```bash
mv "${HOME}/.config/opencode" "${HOME}/.config/opencode.bak"
mv "${HOME}/.local/share/opencode" "${HOME}/.local/share/opencode.bak"
mv "${HOME}/.local/state/opencode" "${HOME}/.local/state/opencode.bak"
mv "${HOME}/.cache/opencode" "${HOME}/.cache/opencode.bak"
```

Then:

```bash
brew install opencode
make opencode
```

## Podman

```bash
brew install podman
make podman
```

## Secrets

```bash
brew install gnupg fzf
make secrets

# If needed, create a key first: gpg --full-generate-key
secrets init <gpg-id>
```

## Tig

```bash
brew install tig
make tig
```

## Tmux

```bash
brew install tmux fzf fd
make tmux
```

## Todo

```bash
make todo
make tmux
```
