# Prompt. Only for interactive shells: login shells run with -c (as in
# `bash -l -c …`) have no use for it.
[[ $- == *i* ]] || return 0

# Git part of the prompt: " (branch)", " (branch ⚑)" when there are stashes.
# Reads .git directly with builtins instead of running git, grep and sed on
# every prompt.
__prompt_git() {
  local dir="${PWD}" git_dir common_dir head branch stash

  # Find the repository: walk up until a .git (directory, or file for
  # worktrees and submodules) shows up
  while [[ ! -e "${dir}/.git" ]]; do
    [[ -n "${dir}" ]] || return 0
    dir="${dir%/*}"
  done
  git_dir="${dir}/.git"
  if [[ -f "${git_dir}" ]]; then
    read -r git_dir <"${git_dir}" || return 0
    git_dir="${git_dir#gitdir: }"
    [[ "${git_dir}" == /* ]] || git_dir="${dir}/${git_dir}"
  fi

  # Linked worktrees keep the stash in the main repository
  common_dir="${git_dir}"
  if [[ -f "${git_dir}/commondir" ]]; then
    read -r common_dir <"${git_dir}/commondir"
    [[ "${common_dir}" == /* ]] || common_dir="${git_dir}/${common_dir}"
  fi

  read -r head <"${git_dir}/HEAD" 2>/dev/null || return 0
  [[ "${head}" == "ref: refs/heads/"* ]] && branch="${head#ref: refs/heads/}"
  # Repositories using the reftable format leave a placeholder in HEAD
  [[ "${branch}" == ".invalid" ]] && branch="$(git branch --show-current 2>/dev/null)"

  [[ -s "${common_dir}/logs/refs/stash" ]] && stash="⚑"

  if [[ -n "${branch}" ]]; then
    printf ' (%s)' "${branch}${stash:+ ${stash}}"
  elif [[ -n "${stash}" ]]; then
    printf ' (%s)' "${stash}"
  fi
  return 0
}

if [[ ${EUID} -eq 0 ]]; then __prompt_user_color='\[\e[91m\]'; else __prompt_user_color='\[\e[33m\]'; fi
PS1="[${__prompt_user_color}"'\u\[\e[00m\]@\[\e[36m\]\w\[\e[m\]\[\e[32m\]$(__prompt_git)\[\e[00m\]] $ '
unset __prompt_user_color
