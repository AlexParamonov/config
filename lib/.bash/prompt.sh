function parse_git_branch {
  local branch
  
  # Get branch name or return if not in git repo
  branch=$(git symbolic-ref --short HEAD 2>/dev/null) || {
    # Check if we're in detached HEAD state
    branch=$(git rev-parse --short HEAD 2>/dev/null) || return
    branch="detached:$branch"
  }
  
  echo "($branch)"
}

prompt_directory() {
  local path='\w'
  case $PWD in
    "$LOCAL_DEV_PROMPT_HOME") printf '%s/' '~' ;;
    "$LOCAL_DEV_PROMPT_HOME"/*) printf '%s/%s/' '~' "${PWD#"$LOCAL_DEV_PROMPT_HOME"/}" ;;
    *) printf '%s' "${path@P}" ;;
  esac
}

prompt_path='\w'
if [[ -n ${LOCAL_DEV_PROMPT_HOME:-} ]]; then
  prompt_path="\$(prompt_directory)"
fi
export PS1="\t ${prompt_path}${YELLOW}\$(parse_git_branch)${NORMAL}\$ "
unset prompt_path
