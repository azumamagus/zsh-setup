# PATH
typeset -U path
path=(~/.npm-global/bin ~/.opencode/bin ~/.local/bin $path)

# Histórico
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE AUTO_CD INTERACTIVE_COMMENTS
setopt EXTENDED_HISTORY   # guarda data e hora de cada comando
alias history='fc -il 1'

# Autocompletar com menu, sem diferenciar maiúsculas
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Setas buscam no histórico pelo que já foi digitado
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

# Aliases
alias ls='ls --color=auto'
alias ll='ls -alFh'
alias la='ls -A'
alias grep='grep --color=auto'
alias composer='docker run --rm -v "$(pwd):/app" composer'

# Módulos (antes do prompt, para as variáveis existirem quando ele for desenhado)
for f in ~/.config/zsh/{dev,pentest}.zsh; do
  [[ -r $f ]] && source $f
done
unset f

# Prompt
eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/theme.omp.json)"

# Ajustes só desta máquina (não são sobrescritos pelo instalador)
[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local

# Plugins (syntax-highlighting precisa ser o último)
for p in zsh-autosuggestions zsh-syntax-highlighting; do
  [[ -r /usr/share/$p/$p.zsh ]] && source /usr/share/$p/$p.zsh
done
unset p
