export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTTIMEFORMAT='%F %T | '
export HISTCONTROL=ignoredups
shopt -s histappend
# Write each command to the history file as soon as it runs, not only when
# the shell exits
PROMPT_COMMAND="history -a${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
