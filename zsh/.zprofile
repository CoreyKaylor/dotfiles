if [[ "$OSTYPE" == darwin* ]]; then
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
fi

# Kiri's docker and kiri commands. Kept ahead of Homebrew so its docker wins.
# typeset -U dedupes and keeps the first (front) entry. Re-running `kiri setup`
# may append its own copy of this to .zshrc; delete it if so.
typeset -U path
path=("$HOME/.kiri/bin" $path)
