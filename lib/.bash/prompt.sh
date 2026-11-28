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

# \w abbreviates $HOME on its own, and a local-dev container shows its state directory at this same
# host home path, so the working directory needs no rewriting here.
export PS1="\t \w${YELLOW}\$(parse_git_branch)${NORMAL}\$ "
