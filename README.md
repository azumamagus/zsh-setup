<div align="center">

# ⚡ zsh-setup

**Terminal bonito e produtivo para desenvolvimento e segurança ofensiva, instalado com um comando.**

<p>
  <img alt="Zsh" src="https://img.shields.io/badge/Zsh-5.9-89e051?style=for-the-badge&logo=zsh&logoColor=white">
  <img alt="oh-my-posh" src="https://img.shields.io/badge/oh--my--posh-tema_pr%C3%B3prio-7aa2f7?style=for-the-badge&logo=windowsterminal&logoColor=white">
  <img alt="Ubuntu 24.04" src="https://img.shields.io/badge/Ubuntu-24.04-E95420?style=for-the-badge&logo=ubuntu&logoColor=white">
  <img alt="Shell Script" src="https://img.shields.io/badge/Shell-Script-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white">
</p>
<p>
  <img alt="Modo dev" src="https://img.shields.io/badge/modo-dev-9ece6a?style=for-the-badge">
  <img alt="Modo pentest" src="https://img.shields.io/badge/modo-pentest_autorizado-f7768e?style=for-the-badge">
  <img alt="Último commit" src="https://img.shields.io/github/last-commit/azumamagus/zsh-setup?style=for-the-badge">
  <img alt="Estrelas" src="https://img.shields.io/github/stars/azumamagus/zsh-setup?style=for-the-badge">
</p>

[Instalação](#instalação) • [Desenvolvimento](#desenvolvimento) • [Pentest](#pentest) • [Melhorias futuras](#melhorias-futuras)

</div>

> [!WARNING]
> As funções de pentest são para laboratórios, CTFs e sistemas com **autorização explícita** do responsável. Testar sistemas sem permissão é crime.

## Sumário

- [Instalação](#instalação)
- [Windows (PowerShell)](#windows-powershell-7-e-51)
- [O prompt](#o-prompt)
- [Atalhos básicos](#atalhos-básicos)
- [Desenvolvimento](#desenvolvimento)
- [Pentest](#pentest)
- [Personalização](#personalização)
- [Solução de problemas](#solução-de-problemas)
- [Desinstalação](#desinstalação)
- [Melhorias futuras](#melhorias-futuras)

## Instalação

Requisitos: Ubuntu 24.04 (ou derivado com `apt`), `sudo` e internet.

```bash
git clone https://github.com/azumamagus/zsh-setup.git
cd zsh-setup
./install.sh
```

O instalador:

1. instala zsh, plugins e ferramentas via `apt`;
2. instala oh-my-posh, a fonte Meslo Nerd e o [mise](https://mise.jdx.dev) pelos instaladores oficiais (`curl | sh`; leia o `install.sh` antes, se preferir);
3. faz backup (`*.bak-DATA`) dos arquivos que vai substituir;
4. define o zsh como shell padrão.

Depois, selecione a fonte **MesloLGM Nerd Font** no terminal e faça logout/login. Via SSH, a fonte precisa estar no computador onde roda o terminal.

Para atualizar: `git pull && ./install.sh`.

## Windows (PowerShell 7 e 5.1)

A pasta `powershell/` tem o porte das funções do zsh, com o mesmo tema. Não há instalador: siga os passos abaixo, na raiz do repositório.

```powershell
'junegunn.fzf','ajeetdsouza.zoxide','eza-community.eza','sharkdp.bat','sharkdp.fd','BurntSushi.ripgrep.MSVC','JanDeDobbeleer.OhMyPosh' |
    ForEach-Object { winget install -e --id $_ }
# repita nos dois PowerShell
Install-Module PSReadLine, Terminal-Icons, PSFzf -Scope CurrentUser -Force -SkipPublisherCheck
$cfg = "$HOME\.config\powershell"; New-Item -ItemType Directory -Force $cfg
Copy-Item powershell\*.ps1 $cfg
Copy-Item theme.omp.json "$cfg\tema.omp.json"
Add-Content $PROFILE '. "$HOME\.config\powershell\dev.ps1"'
```

### .NET e .NET Framework

Comandos do `dotnet.ps1`, para projetos modernos e legados (Windows Forms incluído). `dnhelp` mostra a lista no terminal.

| Comando | Faz |
|---|---|
| `Tab` após `dotnet` | completa subcomandos e opções |
| `dnr`, `dnb`, `dnt`, `dnw` | `run`, `build`, `test`, `watch run` |
| `dnoutdated`, `dnvuln` | pacotes desatualizados ou vulneráveis (projetos estilo SDK) |
| `dnclean` | apaga `bin` e `obj`, com confirmação |
| `msb`, `msbr` | build e rebuild em Release com o MSBuild do Visual Studio |
| `nrestore` | restaura pacotes, inclusive `packages.config` |
| `vst Testes.dll` | testes com `vstest.console` |
| `sln` | abre a solução da pasta |
| `netfx` | .NET Framework instalado e targeting packs |

`msb`, `msbr`, `nrestore` e `vst` exigem o Visual Studio ou as Build Tools. O `dnclean` mantém pastas com arquivos versionados no git; DLLs copiadas à mão para `bin` são apagadas, então confira antes com `dnclean -WhatIf`.


Use uma Nerd Font no terminal. Opcionais: `ffuf`, `nmap`, `lazygit`, `lazydocker`, `mise` e `direnv`. Ajustes da máquina vão em `~\.config\powershell\local.ps1`.

## O prompt

![Prompt com branch git, alterações, erro, duração e versão do Node](docs/img/prompt.png)

<sub>Imagem ilustrativa gerada a partir da saída real do tema, com dados de demonstração.</sub>

```text
 bruno  ~/projeto  10.10.14.7  10.10.10.5  main                 1m 12s  22.1.0  14:32
❯
```

| Posição | Informação | Quando aparece |
|---|---|---|
| Esquerda | sistema, usuário, pasta | sempre (`@host` via SSH) |
| Esquerda | IP da VPN e alvo | com `pentest on` |
| Esquerda | branch e alterações | em repositórios git |
| Direita | código de erro | comando falhou |
| Direita | duração | acima de 2 s |
| Direita | Node, Python, PHP | em projetos dessas linguagens |
| Direita | SDK do .NET e framework alvo (`net8.0-windows`, `v4.8`) | em projetos .NET |
| Direita | contexto Docker, perfil AWS | quando definidos |
| Direita | hora | sempre |

## Atalhos básicos

| Ação | Tecla / comando |
|---|---|
| Aceitar sugestão | `→` |
| Buscar no histórico pelo início do comando | `↑` / `↓` |
| Menu de autocompletar | `Tab` |
| Entrar em uma pasta | digite o caminho, sem `cd` |
| Não gravar um comando no histórico | comece com um espaço |
| Histórico com data e hora | `history` |

## Desenvolvimento

### fzf: busca aproximada

| Tecla | Faz |
|---|---|
| `Ctrl+R` | busca no histórico |
| `Ctrl+T` | insere um arquivo no comando |
| `Alt+C` | entra em uma subpasta |

Exemplo: digite `code ` e pressione `Ctrl+T`.

### zoxide: pular entre pastas

Aprende as pastas que você visita.

```bash
cd ~/projetos/loja-api   # visite uma vez
z loja                   # volta de qualquer lugar
zi                       # escolhe em uma lista
```

### eza e bat: ver arquivos

```bash
ll                 # lista detalhada com ícones e status do git
lt                 # árvore de 2 níveis
cat app.js         # com cores
bat -n app.js      # com números de linha
```

### ripgrep e fd: busca rápida

```bash
rg "TODO" src/           # texto dentro dos arquivos
rg -t js "fetch\("       # só em JavaScript
fd config                # arquivos pelo nome
fd -e php                # por extensão
```

### direnv: variáveis por projeto

```bash
cd meu-projeto
echo 'export DATABASE_URL=postgres://localhost/dev' > .envrc
direnv allow       # obrigatório após cada alteração
```

As variáveis são carregadas ao entrar e removidas ao sair. Coloque `.envrc` no `.gitignore`.

### mise: versões de linguagens

```bash
mise use node@22           # neste projeto
mise use -g python@3.12    # global
mise ls                    # o que está instalado
```

### lazygit e lazydocker

```bash
lg     # git: espaço adiciona, c faz commit, P envia, q sai
lzd    # containers, logs e imagens
```

## Pentest

![Modo pentest com IP da VPN, alvo e pasta de trabalho](docs/img/pentest.png)

<sub>Imagem ilustrativa gerada a partir da saída real do tema, com dados de demonstração (IPs fictícios).</sub>

Tudo começa desligado. O estado e o alvo valem para todos os terminais.

```bash
pentest on       # mostra IP da VPN (tun0, tun1, wg0) e alvo no prompt
pentest          # mostra o estado
pentest off
```

### Fluxo de exemplo (laboratório)

```bash
pentest on
mkengagement lab-htb          # ~/engagements/lab-htb/{recon,exploits,loot,notes,logs}
settarget 10.10.10.5
rec                           # grava a sessão em logs/
nmap-quick                    # resultados em recon/
fuzz http://$TARGET
serve 8000                    # compartilha a pasta atual pela VPN
exit                          # encerra a gravação
cleartarget
```

### Referência

| Comando | Faz |
|---|---|
| `settarget <alvo>` | define `$TARGET` (IP, domínio ou CIDR) |
| `cleartarget` | remove o alvo |
| `mkengagement <nome>` | cria a estrutura do trabalho (acesso só seu) e entra nela |
| `rec` | grava o terminal em `logs/` ou `~/.local/share/zsh-logs/` |
| `nmap-quick [alvo]` | 1000 portas TCP principais, versões e scripts padrão |
| `nmap-full [alvo]` | todas as portas TCP |
| `nmap-udp [alvo]` | 100 portas UDP principais (pede `sudo`) |
| `fuzz [url]` | descoberta de diretórios com ffuf |
| `serve [porta] [ip]` | servidor HTTP no IP da VPN ou, sem VPN, em `127.0.0.1` |

A wordlist padrão do `fuzz` é a `common.txt` do [SecLists](https://github.com/danielmiessler/SecLists), que **não é instalada** pelo script:

```bash
git clone --depth 1 https://github.com/danielmiessler/SecLists.git ~/SecLists
echo 'export WORDLIST=~/SecLists/Discovery/Web-Content/common.txt' >> ~/.zshrc.local
```

> [!IMPORTANT]
> Históricos, gravações e a pasta `engagements` podem conter senhas e dados de clientes. Nunca os envie para um repositório e apague-os conforme o acordo do trabalho.

## Personalização

| Arquivo | Conteúdo |
|---|---|
| `~/.zshrc.local` | seus ajustes; o instalador não mexe |
| `~/.zshrc` | configuração principal |
| `~/.config/zsh/dev.zsh` | ferramentas de desenvolvimento |
| `~/.config/zsh/pentest.zsh` | funções de pentest |
| `~/.config/oh-my-posh/theme.omp.json` | prompt |

Depois de editar, rode `exec zsh`.

## Solução de problemas

| Problema | Solução |
|---|---|
| Ícones viram quadrados | selecione a MesloLGM Nerd Font no terminal |
| Continua abrindo bash | faça logout/login; confira com `echo $SHELL` |
| `CONFIG URL FETCH FAILED` | o `--config` deve apontar para um arquivo de tema existente |
| IP da VPN não aparece | rode `pentest on` e confira a interface com `ip a` |

## Desinstalação

```bash
chsh -s /bin/bash
ls ~/.zshrc.bak-*      # restaure um backup, se quiser
```

## Melhorias futuras

Ideias ainda **não implementadas**. Sugestões são bem-vindas nas issues.

### Pentest ofensivo

Somente dentro do escopo autorizado.

- [ ] SecLists no instalador (wordlists prontas)
- [ ] `httpx`, `subfinder` e `nuclei` para reconhecimento e verificação web
- [ ] Burp Suite ou Caido, e mitmproxy, para interceptar requisições
- [ ] Container Exegol ou Kali para isolar ferramentas pesadas
- [ ] Layout de `tmux` por trabalho (recon, shell e notas)
- [ ] Comando `report` para gerar um esqueleto de relatório a partir das notas

### Desenvolvimento web

- [ ] Atalhos do `gh` para abrir PRs e acompanhar o CI
- [ ] `httpie` e `jq` para testar APIs e filtrar JSON
- [ ] `mkcert` para HTTPS local
- [ ] `pnpm` ou `bun`
- [ ] Comando `killport` para liberar uma porta presa

### Desenvolvimento desktop

- [ ] Rust com Tauri
- [ ] `build-essential`, `cmake` e `gdb`
- [ ] Flutter
- [ ] `distrobox` para testar em outras distribuições

Prioridade sugerida: `tmux`, SecLists, `jq` com `httpie` e `killport`.
