if [ -n "$BASH_VERSION" ] && [ -r /opt/homebrew/etc/profile.d/bash_completion.sh ]; then
  # Don't load all of /opt/homebrew/etc/bash_completion.d at startup (~40 ms):
  # point the eager-loading "compat" directory at an empty one. Those files are
  # linked by bash/scripts/link_completions.sh into the directory
  # bash-completion loads from on demand, at the first <Tab> after a command.
  BASH_COMPLETION_COMPAT_DIR=/var/empty . /opt/homebrew/etc/profile.d/bash_completion.sh

  # Homebrew adds and removes links in bash_completion.d when installing,
  # upgrading or uninstalling, which updates the directory's mtime: relink when
  # it's newer than the links (or when they don't exist yet)
  if [[ /opt/homebrew/etc/bash_completion.d -nt "${XDG_DATA_HOME:-${HOME}/.local/share}/bash-completion/completions" ]]; then
    "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/../scripts/link_completions.sh" >/dev/null
  fi
fi
