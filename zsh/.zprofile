# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/iris/.docker/bin"
# End of Docker Desktop section.

if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export PATH="$HOME/.local/bin:$PATH"
