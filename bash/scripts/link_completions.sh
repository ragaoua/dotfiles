#!/bin/bash
# Make Homebrew's bash completions load on demand rather than at every shell
# start (see bash/profile.d/completion.sh).
#
# bash-completion sources every file in /opt/homebrew/etc/bash_completion.d at
# startup, but looks up <user dir>/completions/<command> only when completing
# <command>. Link each file there under the name of every command it completes.
# completion.sh runs it again whenever Homebrew changes bash_completion.d.

set -euo pipefail

readonly compat_dir="/opt/homebrew/etc/bash_completion.d"
readonly core="/opt/homebrew/share/bash-completion/bash_completion"
readonly git_completion="/Library/Developer/CommandLineTools/usr/share/git-core/git-completion.bash"
readonly target_dir="${XDG_DATA_HOME:-${HOME}/.local/share}/bash-completion/completions"

mkdir -p "${target_dir}"

# Start over from the links this script made earlier, so that removed formulas
# don't leave stale ones behind
find "${target_dir}" -type l -lname "${compat_dir}/*" -delete

# For each file, the commands it completes, as "<file> <command>" lines: source
# the files one by one in a clean shell and list the completions each one
# registers. Git's completion goes first because some files (tig) build on it,
# as they do in a login shell (see git/profile.d/git.sh).
/opt/homebrew/bin/bash --norc --noprofile -c '
  . "$1"
  [ -r "$2" ] && . "$2"
  for file in "$3"/*; do
    complete -r
    . "${file}" >/dev/null 2>&1
    complete -p | while read -r line; do echo "${file} ${line##* }"; done
  done
' _ "${core}" "${git_completion}" "${compat_dir}" |
  while read -r file command; do
    [[ "${command}" == *.exe ]] && continue
    ln -sfn "${file}" "${target_dir}/${command}"
    echo "${command} -> ${file}"
  done

# Mark the links as up to date with the completions (see completion.sh)
touch "${target_dir}"
