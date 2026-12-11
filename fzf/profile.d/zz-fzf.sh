# Named zz-* so /etc/profile sources it after every other profile.d script:
# fzf wraps the completions already registered (e.g. by git.sh) for **<Tab>,
# and a script sourced later would replace the wrapper with its own.
eval "$(fzf --bash)"
alias f="fzf --multi --style=full --preview='fzf-preview.sh {}'"
# alias f="fzf --tmux --preview='bat --style=numbers --color=always {}'"

# fzf-tab-completion (git submodule): pick bash completions in fzf, on Ctrl-Tab
# (plain Tab keeps readline's completion). Terminals don't send Ctrl-Tab on
# their own: Ghostty and tmux are set to send it as CSI u, "\e[9;5u".
if [[ $- == *i* ]]; then
  . "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/../vendor/fzf-tab-completion/bash/fzf-bash-completion.sh"
  # After each completion, the script looks for leftover child processes with
  # `ps -ef`, which takes ~100 ms on macOS: make it list only the columns it
  # reads (uid, pid, ppid), in ~20 ms
  _fzf_tab_completion() {
    ps() { if [[ $* == -ef ]]; then command ps -A -o uid=,pid=,ppid=; else command ps "$@"; fi; }
    fzf_bash_completion
    unset -f ps
  }
  bind -x '"\e[9;5u": _fzf_tab_completion'
  # Complete the matches' common prefix first, like readline's Tab (_PART: even
  # when that prefix isn't itself a match)
  FZF_COMPLETION_AUTO_COMMON_PREFIX=true
  FZF_COMPLETION_AUTO_COMMON_PREFIX_PART=true
fi
