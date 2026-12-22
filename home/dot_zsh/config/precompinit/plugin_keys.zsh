# Bind keys to plugins fns after load

# Backup history search if fzf not installed
if [[ ! $commands[fzf] ]]; then
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
  bindkey '^R'   history-incremental-search-backward
fi
