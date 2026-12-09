# Named zz-* so /etc/profile sources it after every other profile.d script:
# fzf wraps the completions already registered (e.g. by git.sh) for **<Tab>,
# and a script sourced later would replace the wrapper with its own.
eval "$(fzf --bash)"
alias f="fzf --multi --style=full --preview='fzf-preview.sh {}'"
# alias f="fzf --tmux --preview='bat --style=numbers --color=always {}'"
