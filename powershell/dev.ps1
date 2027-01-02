# Porte para PowerShell de https://github.com/azumamagus/zsh-setup (dev.zsh, zshrc, pentest.zsh)
# Compartilhado entre PowerShell 7 e Windows PowerShell 5.1
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$pwsh7 = $PSVersionTable.PSVersion.Major -ge 7
function Has($n) { [bool](Get-Command $n -CommandType Application -ErrorAction SilentlyContinue) }

oh-my-posh init $(if ($pwsh7) {'pwsh'} else {'powershell'}) --config "$HOME\.config\powershell\tema.omp.json" | Invoke-Expression
Import-Module Terminal-Icons

# Historico (comando iniciado por espaco nao e gravado)
Set-PSReadLineOption -EditMode Windows -MaximumHistoryCount 50000 -HistoryNoDuplicates -HistorySearchCursorMovesToEnd -BellStyle None
Set-PSReadLineOption -AddToHistoryHandler { param($line) -not $line.StartsWith(' ') }
try { Set-PSReadLineOption -PredictionSource History -PredictionViewStyle InlineView } catch {}   # seta direita aceita
Set-PSReadLineKeyHandler -Key UpArrow   -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward
Set-PSReadLineKeyHandler -Key Tab       -Function MenuComplete
# historico completo, de todas as sessoes (arquivo do PSReadLine). Filtrar: history git
Remove-Item Alias:history -Force -ErrorAction SilentlyContinue
function history([string]$filtro) {
    $n = 0
    Get-Content -LiteralPath (Get-PSReadLineOption).HistorySavePath -Encoding utf8 |
        ForEach-Object { $n++; if (-not $filtro -or $_ -like "*$filtro*") { '{0,5}  {1}' -f $n, $_ } }
}

# digitar o caminho entra na pasta
$ExecutionContext.InvokeCommand.CommandNotFoundAction = {
    param($name, $e)
    if ($name -notlike 'get-*' -and (Test-Path -LiteralPath $name -PathType Container)) {
        $e.CommandScriptBlock = { Set-Location -LiteralPath $name }.GetNewClosure()
    }
}

# fzf: Ctrl+R historico, Ctrl+T arquivos, Alt+C pastas
if (Has fzf) {
    $env:FZF_DEFAULT_OPTS = '--height=40% --layout=reverse --border'
    if (Has fd) { $env:FZF_DEFAULT_COMMAND = 'fd --type f --hidden --exclude .git'; $env:FZF_CTRL_T_COMMAND = $env:FZF_DEFAULT_COMMAND }
    Import-Module PSFzf
    Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'
    Set-PSReadLineKeyHandler -Key Alt+c -ScriptBlock { Invoke-FuzzySetLocation; [Microsoft.PowerShell.PSConsoleReadLine]::InvokePrompt() }
}

if (Has eza) {
    Remove-Item Alias:ls -Force -ErrorAction SilentlyContinue
    # no Windows o eza esconde nomes com "_"; -a mostra, -I continua escondendo dotfiles
    $ver = '-a', '-I', '.*|desktop.ini|Thumbs.db|NTUSER*|ntuser*'
    $global:EzaVer = $ver
    function ls { eza @EzaVer --icons --group-directories-first @args }
    function ll { eza -alh --icons --git --group-directories-first @args }
    function la { eza -a --icons --group-directories-first @args }
    function lt { eza @EzaVer --tree --level=2 --icons --git-ignore @args }
}
if (Has bat) {
    Remove-Item Alias:cat -Force -ErrorAction SilentlyContinue
    function cat { if ($MyInvocation.ExpectingInput) { $input | bat -pp @args } else { bat -pp @args } }
}

if ($pwsh7 -and (Has mise))   { (& mise activate pwsh) | Out-String | Invoke-Expression }
elseif (Has mise)             { $env:PATH = "$env:LOCALAPPDATA\mise\shims;$env:PATH" }
if ($pwsh7 -and (Has direnv)) { if (-not $env:DIRENV_CONFIG) { $env:DIRENV_CONFIG = "$HOME\.config\direnv" }; if (-not $env:XDG_CACHE_HOME) { $env:XDG_CACHE_HOME = "$HOME\.cache" }; if (-not $env:XDG_DATA_HOME) { $env:XDG_DATA_HOME = "$HOME\.local\share" }; (& direnv hook pwsh) | Out-String | Invoke-Expression }
if (Has zoxide)               { Invoke-Expression (& { (zoxide init powershell | Out-String) }) }

function lg  { lazygit @args }
function lzd { lazydocker @args }
function gs  { git status -sb @args }
function glg { git log --oneline --graph --decorate -20 @args }
function ..  { Set-Location .. }
function ... { Set-Location ..\.. }
if (-not (Get-Command composer -ErrorAction SilentlyContinue)) { function composer { docker run --rm -v "$($PWD.Path):/app" composer @args } }

. "$HOME\.config\powershell\pentest.ps1"
. "$HOME\.config\powershell\dotnet.ps1"

# Ajustes so desta maquina
if (Test-Path "$HOME\.config\powershell\local.ps1") { . "$HOME\.config\powershell\local.ps1" }
