# zsh-setup

Configuração de zsh com [oh-my-posh](https://ohmyposh.dev): prompt em duas linhas, cores inspiradas no Tokyo Night.

## Instalação (Ubuntu/Debian)

```bash
git clone https://github.com/azumamagus/zsh-setup.git
cd zsh-setup
./install.sh
```

O script instala o zsh, os plugins, o oh-my-posh e a fonte Meslo Nerd, faz backup dos arquivos existentes e define o zsh como shell padrão. Depois, selecione a fonte **MesloLGM Nerd Font** no terminal e faça logout/login.

Via SSH, a fonte precisa estar no computador onde roda o terminal.

## O que aparece no prompt

- **Esquerda:** sistema, usuário (e host via SSH), pasta, branch e alterações do git.
- **Direita:** código de erro, duração (acima de 2s), Node, Python, PHP, contexto Docker, perfil AWS e hora.
- **`❯`:** fica vermelho quando o último comando falha.

## Como usar

| Ação | Tecla / comando |
|---|---|
| Aceitar sugestão | `→` |
| Buscar no histórico pelo início do comando | `↑` / `↓` |
| Buscar em todo o histórico | `Ctrl+R` |
| Menu de autocompletar | `Tab` |
| Entrar em uma pasta | digite o caminho, sem `cd` |
| Comando fora do histórico | comece com um espaço |
| Listar arquivos | `ll`, `la` |

O atalho `composer` usa Docker.

## Personalização

- Tema: `~/.config/oh-my-posh/theme.omp.json`
- Shell: `~/.zshrc`

Depois de editar, rode `exec zsh`.
