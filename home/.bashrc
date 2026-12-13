# this file is symlinked to/from .bashrc and .zshrc
# all content must be viable for both shells

export SHELL_NAME=${SHELL##*/}
export XDG_CONFIG_HOME="$HOME/.config"

# completion systems (must run before tools register completions)
if [[ "$SHELL_NAME" == "bash" ]]; then
  source /usr/share/bash-completion/bash_completion
else
  autoload -Uz compinit && compinit
fi

if [[ $OSTYPE == 'linux' ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  export PKG_CONFIG_PATH="/usr/lib64/pkgconfig:/usr/share/pkgconfig:${PKG_CONFIG_PATH}"
else
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# cargo
export PATH="$HOME/.cargo/bin:$PATH"

# uv tools
export PATH="$HOME/.local/bin:$PATH"

# dprint
export DPRINT_INSTALL="$HOME/.dprint"
export PATH="$DPRINT_INSTALL/bin:$PATH"

# go
export PATH="$HOME/go/bin:$PATH"

# opencode
export ORT_DYLIB_PATH=$(find -L "$HOME/.local/share/cortexkit/aft/onnxruntime" -name libonnxruntime.so -type f 2>/dev/null | head -1)
export OPENCODE_SERVER_URL=http://127.0.0.1:49374
if [ -f "$HOME/.config/opencode/server.env" ]; then
  set -a; . "$HOME/.config/opencode/server.env"; set +a
fi

# rancher desktop
export PATH="$HOME/.rd/bin:$PATH"
if [[ $OSTYPE != 'linux' ]]; then
  export DOCKER_HOST=unix://$HOME/.rd/docker.sock
fi

export EDITOR='hx'
export VISUAL='hx'
export LESS='-FIMRX'

# alias ?='echo $?'
alias k='kubectl'
alias kc='kubectx'
alias lg='lazygit'
alias ll='ls -alh'
alias llr='ls -alhrt'
alias oc='opencode --server "$OPENCODE_SERVER_URL"'
alias y='cd $(yazi --cwd-file=/dev/stdout 2> /dev/null)'

# completions
eval "$(k3d completion $SHELL_NAME)"
eval "$(task --completion $SHELL_NAME)"

# override with local settings
# this must be at the end of the file
if [[ -x "$HOME/.${SHELL_NAME}rc.local" ]]; then
  source "$HOME/.${SHELL_NAME}rc.local"
fi
