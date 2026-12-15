export KEYTIMEOUT=0
export ZSH="$HOME/.oh-my-zsh"

export GPG_TTY=$(tty)

export EDITOR="ed"
export VISUAL="vim"
export MAKEFLAGS="-j12"
export NPROCESSORS_CONF="12"

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.dotnet/tools:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/Desktop/dev/scripts:$PATH"
export PATH="$HOME/.cargo/bin/:$PATH"

export WORKSTATION="$HOME/Desktop/dev"

export TEXMFOUTPUT="$HOME/.local/state/ltx/"

# if [[ "$TERM" == "kmscon" ]]; then
#   nvim ~
# fi

ZSH_THEME="robbyrussell"

plugins=(
    git
    fzf-tab
    battery
    # vi-mode
)

source $ZSH/oh-my-zsh.sh


[ -f ~/.aliases.sh ] && source ~/.aliases.sh

autoload -Uz vcs_info
precmd() { vcs_info }

zstyle ':vcs_info:git:*' formats '%F{cyan}[%f%F{red}%b%f%F{cyan}]%f'

setopt PROMPT_SUBST
PROMPT='[%~] ${vcs_info_msg_0_}
%F{green}>%f '

bindkey -s ^t "^utmux attach-session\n"


# vfz-widget() {
#   BUFFER='vfz ~'
#   zle accept-line
# }
# zle -N vfz-widget
# bindkey '^F' vfz-widget


zstyle ':completion:*:(vim|nvim):*' ignored-patterns '*.pdf'

_twink() {
  _files -g '*.typ'
}

compdef _twink twink
_sessions() {
    _files -/
}
compdef _sessions tmux-goway

# setxkbmap ca > /dev/null 2>&1
ZVM_CURSOR_STYLE_ENABLED=false
# printf '\e[6 q'

[[ ! -r '/home/fuyu147/.opam/opam-init/init.zsh' ]] || source '/home/fuyu147/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=('/home/fuyu147/.juliaup/bin' $path)
export PATH
# Tab completion for juliaup and julia channel selection
[ -f "/home/fuyu147/.julia/juliaup/completions/zsh.zsh" ] && source "/home/fuyu147/.julia/juliaup/completions/zsh.zsh"

# <<< juliaup initialize <<<

export PATH=$PATH:/home/hiver/.spicetify



# Start ssh-agent if one is not already running
if ! pgrep -u "$USER" ssh-agent >/dev/null; then
  eval "$(ssh-agent -s)" >/dev/null
fi

# Add keys that exist and are not already loaded
for key in ~/.ssh/id_ed25519 ~/.ssh/id_rsa; do
  if [[ -f "$key" ]] && ! ssh-add -l 2>/dev/null | grep -q "$(ssh-keygen -lf "$key" | awk '{print $2}')"; then
    ssh-add "$key" >/dev/null 2>&1
  fi
done
setopt no_beep

ls

[ -f "/home/hiver/.ghcup/env" ] && . "/home/hiver/.ghcup/env" # ghcup-env
