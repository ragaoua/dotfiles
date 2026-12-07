# Homebrew's environment (HOMEBREW_PREFIX, ...), with brew binaries first in
# PATH, ahead of Apple's (e.g. python3). `brew shellenv` is a bash
# script that prints the same lines every time (~15 ms): cache them, and
# refresh the cache when brew itself changes (brew update).
__brew_cache="${XDG_CACHE_HOME:-${HOME}/.cache}/bash/brew_shellenv.bash"
if [[ ! "${__brew_cache}" -nt /opt/homebrew/bin/brew ]]; then
  mkdir -p "${__brew_cache%/*}"
  /opt/homebrew/bin/brew shellenv bash >"${__brew_cache}.tmp" &&
    mv "${__brew_cache}.tmp" "${__brew_cache}"
fi
[[ -r "${__brew_cache}" ]] && . "${__brew_cache}"
unset __brew_cache
