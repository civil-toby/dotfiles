
# Load Homebrew environment
eval "$(brew shellenv)"

# Persinal binaries & scripts dir
export PATH="${HOME}/.local/bin:$PATH"

# Docker completions
FPATH="$HOME/.docker/completions:$FPATH"

# Laod completions
autoload -Uz compinit
compinit

# Aliases
source ~/.aliases

# Ensure GPG works
export GPG_TTY=$(tty)
