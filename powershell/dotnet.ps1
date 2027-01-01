# .NET moderno (SDK) e legado (.NET Framework / Windows Forms). "dnhelp" lista os comandos.

# Tab no comando dotnet
Register-ArgumentCompleter -Native -CommandName dotnet -ScriptBlock {
    param($word, $ast, $cursor)
    dotnet complete --position $cursor "$ast" | ForEach-Object { [System.Management.Automation.CompletionResult]::new($_, $_, 'ParameterValue', $_) }
}

function dnr { dotnet run @args }
function dnb { dotnet build @args }
function dnt { dotnet test @args }
function dnw { dotnet watch run @args }
function dnoutdated { dotnet list @args package --outdated }                         # projetos estilo SDK
function dnvuln     { dotnet list @args package --vulnerable --include-transitive }  # projetos estilo SDK

# Apaga bin/obj ao lado de arquivos de projeto. Pede confirmacao; -WhatIf so mostra.
# Pastas com arquivos versionados no git (ex.: DLLs em bin de projeto legado) sao mantidas.
function dnclean {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')] param()
    $dirs = @(Get-ChildItem -Recurse -File -Include *.csproj, *.vbproj, *.fsproj -ErrorAction SilentlyContinue |
        ForEach-Object { Join-Path $_.DirectoryName 'bin'; Join-Path $_.DirectoryName 'obj' } |
        Sort-Object -Unique | Where-Object { Test-Path -LiteralPath $_ })
    if (-not $dirs) { 'nada para limpar'; return }
    foreach ($d in $dirs) {
        if ((Get-Command git -ErrorAction SilentlyContinue) -and (git -C $d ls-files . 2>$null)) { Write-Warning "mantida (tem arquivos no git): $d"; continue }
        if ($PSCmdlet.ShouldProcess($d, 'apagar')) { Remove-Item -LiteralPath $d -Recurse -Force }
    }
}

# --- .NET Framework (usa o Visual Studio mais recente) ---
function Find-VsTool([string]$padrao) {
    $vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
    if (-not (Test-Path $vswhere)) { throw 'Visual Studio nao encontrado' }
    $achado = & $vswhere -latest -prerelease -products * -find $padrao | Select-Object -First 1
    if (-not $achado) { throw "nao encontrado no Visual Studio: $padrao" }
    $achado
}
function msb      { & (Find-VsTool 'MSBuild\**\Bin\MSBuild.exe') /m /v:minimal @args }
function msbr     { msb /t:Rebuild /p:Configuration=Release @args }
function nrestore { msb /t:Restore /p:RestorePackagesConfig=true @args }   # packages.config e PackageReference
function vst      { & (Find-VsTool '**\TestPlatform\vstest.console.exe') @args }   # vst caminho\Testes.dll

# Abre a solucao da pasta atual no programa associado (Visual Studio)
function sln {
    $s = @(Get-ChildItem -File | Where-Object Extension -in '.sln', '.slnx')
    if ($s.Count -eq 1) { Invoke-Item -LiteralPath $s[0].FullName }
    elseif ($s) { Write-Warning "varias solucoes: $($s.Name -join ', ')" }
    else { Write-Warning 'nenhuma solucao nesta pasta' }
}

# .NET Framework instalado e targeting packs disponiveis para compilar
function netfx {
    $r = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -ErrorAction SilentlyContinue
    "runtime: $($r.Version) (release $($r.Release))"
    $packs = Get-ChildItem "${env:ProgramFiles(x86)}\Reference Assemblies\Microsoft\Framework\.NETFramework" -Directory -ErrorAction SilentlyContinue |
        Where-Object Name -match '^v[\d.]+$' | Sort-Object { [version]$_.Name.TrimStart('v') }
    "targeting packs: $($packs.Name -join ', ')"
}

function dnhelp {
@'
dnr dnb dnt dnw      run, build, test, watch
dnoutdated dnvuln    pacotes desatualizados / vulneraveis (SDK)
dnclean [-WhatIf]    apaga bin e obj, com confirmacao
msb msbr             MSBuild / Rebuild Release
nrestore             restaura pacotes (inclui packages.config)
vst <dll>            testes com vstest.console
sln                  abre a solucao da pasta
netfx                versoes do .NET Framework
'@
}
