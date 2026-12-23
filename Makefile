SHELL := /bin/bash

.PHONY: all
all:
	@echo "Please define the targets explicitly"

.PHONY: aerospace
aerospace:
	stow --no-folding --dir aerospace --target "$(HOME)" home
	@echo "AeroSpace config installed"

.PHONY: bash
bash:
	stow --no-folding --dir bash --target "$(HOME)" home
	sudo stow --dir bash --target /etc/profile.d profile.d
	@echo "Bash config installed"

.PHONY: command_palette
command_palette:
	sudo stow --no-folding --dir command_palette --target "/usr/local/bin" bin
	stow --no-folding --dir command_palette --target "$(HOME)" home
	sudo stow --dir command_palette --target /etc/profile.d profile.d
	@echo "Command palette installed"

.PHONY: csql
csql:
	sudo stow --no-folding --dir csql --target "/usr/local/bin" bin
	@echo "Csql installed"

.PHONY: envx
envx:
	sudo stow --no-folding --dir envx --target "/usr/local/bin" bin
	sudo stow --dir envx --target /etc/profile.d profile.d
	@echo "Envx installed"

.PHONY: fzf
fzf:
	sudo stow --dir fzf --target /etc/profile.d profile.d
	@echo "Fzf config installed"

.PHONY: ghostty
ghostty:
	stow --no-folding --dir ghostty --target "$(HOME)" home
	sudo stow --dir ghostty --target /etc/profile.d profile.d
	@echo "Ghostty config installed. Reload Ghostty with [Cmd + Shift + ,]"

.PHONY: git
git:
	sudo stow --dir git --target /etc/profile.d profile.d
	@echo "Git config installed"

.PHONY: karabiner
karabiner:
	stow --no-folding --dir karabiner --target "$(HOME)" home
	@echo "Karabiner config installed"

.PHONY: kp
kp:
	sudo stow --no-folding --dir kp --target "/usr/local/bin" bin
	sudo stow --dir kp --target /etc/profile.d profile.d
	@echo "Kp installed"

.PHONY: kubernetes
kubernetes:
	sudo stow --dir kubernetes --target /etc/profile.d profile.d
	@echo "Kubernetes config installed"

.PHONY: macos
macos:
	stow --no-folding --dir macos --target "$(HOME)" home
	defaults write -g NSWindowShouldDragOnGesture -bool true
	if launchctl print "gui/$$(id -u)/com.github.ragaoua.dotfiles.hidutil" >/dev/null 2>&1; then \
		launchctl bootout "gui/$$(id -u)/com.github.ragaoua.dotfiles.hidutil"; \
	fi
	launchctl bootstrap "gui/$$(id -u)" \
		"$(HOME)/Library/LaunchAgents/com.github.ragaoua.dotfiles.hidutil.plist"
	@echo "macOS config installed and applied"

.PHONY: nvim
nvim:
	stow --no-folding --dir nvim --target "$(HOME)" home
	sudo stow --dir nvim --target /etc/profile.d profile.d
	@echo "Neovim config installed"

.PHONY: notes
notes:
	sudo stow --no-folding --dir notes --target "/usr/local/bin" bin
	sudo stow --dir notes --target /etc/profile.d profile.d
	@echo "Notes installed"

.PHONY: opencode
opencode:
	stow --no-folding --dir opencode --target "$(HOME)" home
	@echo "OpenCode config installed"

.PHONY: podman
podman:
	sudo stow --dir podman --target /etc/profile.d profile.d
	@echo "Podman config installed"

.PHONY: secrets
secrets:
	sudo stow --no-folding --dir secrets --target "/usr/local/bin" bin
	sudo stow --dir secrets --target /etc/profile.d profile.d
	@echo "Secrets installed"

.PHONY: tig
tig:
	stow --no-folding --dir tig --target "$(HOME)" home
	@echo "Tig config installed"

.PHONY: tmux
tmux:
	stow --no-folding --dir tmux --target "$(HOME)" home
	sudo stow --no-folding --dir tmux --target "/usr/local/bin" bin
	tmux source-file "$(HOME)/.config/tmux/tmux.conf"
	@echo "Tmux config installed and applied"

.PHONY: todo
todo:
	sudo stow --no-folding --dir todo --target "/usr/local/bin" bin
	@echo "Todo installed"

.PHONY: hex
hex:
	stow --no-folding --dir hex --target "$(HOME)" home
	sudo stow --no-folding --dir hex --target "/usr/local/bin" bin
	if launchctl print "gui/$$(id -u)/com.github.ragaoua.dotfiles.hex-meeting-todos" >/dev/null 2>&1; then \
		launchctl bootout "gui/$$(id -u)/com.github.ragaoua.dotfiles.hex-meeting-todos"; \
	fi
	launchctl bootstrap "gui/$$(id -u)" \
		"$(HOME)/Library/LaunchAgents/com.github.ragaoua.dotfiles.hex-meeting-todos.plist"
	@echo "Hex config installed. Restart Hex to apply"

.PHONY: hunk
hunk:
	sudo stow --no-folding --dir hunk --target "/usr/local/bin" bin
	stow --no-folding --dir hunk --target "$(HOME)" home
	@echo "Hunk config installed"
