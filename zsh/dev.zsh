# Ferramentas de desenvolvimento (cada uma só é ativada se estiver instalada)

# Ubuntu/Debian instalam bat e fd com outros nomes
(( $+commands[batcat] )) && alias bat='batcat'
(( $+commands[fdfind] )) && alias fd='fdfind'
(( $+commands[batcat] || $+commands[bat] )) && alias cat="${commands[batcat]:-${commands[bat]}} -pp"

if (( $+commands[eza] )); then
  alias ls='eza --icons --group-directories-first'
  alias ll='eza -alh --icons --git --group-directories-first'
  alias la='eza -a --icons --group-directories-first'
  alias lt='eza --tree --level=2 --icons --git-ignore'
fi

# fzf: Ctrl+R (histórico), Ctrl+T (arquivos), Alt+C (pastas)
if (( $+commands[fzf] )); then
  export FZF_DEFAULT_OPTS='--height=40% --layout=reverse --border'
  if (( $+commands[fdfind] )); then
    export FZF_DEFAULT_COMMAND='fdfind --type f --hidden --exclude .git'
    export FZF_CTRL_T_COMMAND=$FZF_DEFAULT_COMMAND
  fi
  for f in /usr/share/doc/fzf/examples/{key-bindings,completion}.zsh; do
    [[ -r $f ]] && source $f
  done
  unset f
fi

(( $+commands[mise] ))   && eval "$(mise activate zsh)"
(( $+commands[direnv] )) && eval "$(direnv hook zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

alias lg='lazygit'
alias lzd='lazydocker'
