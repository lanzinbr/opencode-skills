<#
.SYNOPSIS
  Instala o catalogo de skills opencode-skills (506 skills no formato SKILL.md).

.DESCRIPTION
  Baixa o zip da ultima release de https://github.com/lanzinbr/opencode-skills,
  extrai e copia as pastas de skills para o destino escolhido.
  Sem -Force, skills que ja existem no destino sao mantidas (idempotente).
  Funciona no Windows PowerShell 5.1+ e no PowerShell 7+ (Windows, Linux, macOS).

.PARAMETER Dest
  Pasta de destino. Se informado, sobrescreve o preset de -Agent.

.PARAMETER Agent
  Preset de destino: opencode (padrao), claude, copilot, codex ou agents.
  codex e agents apontam para ~/.agents/skills.

.PARAMETER Force
  Sobrescreve (substitui a pasta inteira) as skills que ja existem no destino.

.PARAMETER ZipUrl
  URL alternativa do zip. Padrao: asset opencode-skills.zip da ultima release.

.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.ps1 | iex"

.EXAMPLE
  .\install.ps1 -Agent claude -Force

.EXAMPLE
  .\install.ps1 -Dest 'C:\temp\skills-teste'
#>
[CmdletBinding()]
param(
    [string]$Dest,
    [ValidateSet('opencode', 'claude', 'copilot', 'codex', 'agents')]
    [string]$Agent = 'opencode',
    [switch]$Force,
    [string]$ZipUrl = 'https://github.com/lanzinbr/opencode-skills/releases/latest/download/opencode-skills.zip'
)

$ErrorActionPreference = 'Stop'

# Quando executado via "irm ... | iex" ou scriptblock, $PSCommandPath vem vazio.
$script:IsFileInvocation = -not [string]::IsNullOrEmpty($PSCommandPath)

function Get-UserHome {
    if ($HOME) { return [string]$HOME }
    if ($env:USERPROFILE) { return $env:USERPROFILE }
    if ($env:HOME) { return $env:HOME }
    throw 'Nao foi possivel determinar a pasta do usuario (HOME).'
}

function Get-AgentDest {
    param([string]$AgentName)
    $userHome = Get-UserHome
    switch ($AgentName) {
        'opencode' {
            $p = Join-Path $userHome '.config'
            $p = Join-Path $p 'opencode'
            return (Join-Path $p 'skills')
        }
        'claude' {
            $p = Join-Path $userHome '.claude'
            return (Join-Path $p 'skills')
        }
        'copilot' {
            $p = Join-Path $userHome '.copilot'
            return (Join-Path $p 'skills')
        }
        'codex' {
            $p = Join-Path $userHome '.agents'
            return (Join-Path $p 'skills')
        }
        'agents' {
            $p = Join-Path $userHome '.agents'
            return (Join-Path $p 'skills')
        }
        default {
            throw "Agente desconhecido: $AgentName"
        }
    }
}

function Save-Zip {
    param([string]$Url, [string]$Path)

    $oldProgress = $ProgressPreference
    $ProgressPreference = 'SilentlyContinue'
    try {
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        } catch { }

        $lastError = $null
        try {
            if (Test-Path -LiteralPath $Path) { Remove-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue }
            Invoke-WebRequest -Uri $Url -OutFile $Path -UseBasicParsing -TimeoutSec 300 -Headers @{ 'User-Agent' = 'opencode-skills-installer' }
            if ((Test-Path -LiteralPath $Path) -and ((Get-Item -LiteralPath $Path).Length -gt 0)) { return }
            $lastError = 'arquivo baixado vazio'
        } catch {
            $lastError = $_.Exception.Message
        }

        $curl = Get-Command curl.exe -ErrorAction SilentlyContinue
        if (-not $curl) {
            $curl = Get-Command curl -CommandType Application -ErrorAction SilentlyContinue
        }
        if ($curl) {
            if (Test-Path -LiteralPath $Path) { Remove-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue }
            & $curl.Source -fsSL --retry 3 --connect-timeout 20 -o $Path $Url
            if ($LASTEXITCODE -eq 0 -and (Test-Path -LiteralPath $Path) -and ((Get-Item -LiteralPath $Path).Length -gt 0)) { return }
            $lastError = "curl retornou exit $LASTEXITCODE"
        }

        try {
            if (Test-Path -LiteralPath $Path) { Remove-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue }
            $wc = New-Object Net.WebClient
            $wc.Headers.Add('User-Agent', 'opencode-skills-installer')
            $wc.DownloadFile($Url, $Path)
            if ((Test-Path -LiteralPath $Path) -and ((Get-Item -LiteralPath $Path).Length -gt 0)) { return }
            $lastError = 'arquivo baixado vazio'
        } catch {
            if (-not $lastError) { $lastError = $_.Exception.Message }
        }

        if (-not $lastError) { $lastError = 'falha desconhecida' }
        throw "Nao foi possivel baixar o zip em $Url ($lastError)"
    } finally {
        $ProgressPreference = $oldProgress
    }
}

function Expand-ZipFile {
    param([string]$ZipPath, [string]$Destination)

    $lastError = $null

    $expand = Get-Command Expand-Archive -ErrorAction SilentlyContinue
    if ($expand) {
        try {
            Expand-Archive -LiteralPath $ZipPath -DestinationPath $Destination -Force -ErrorAction Stop
            if (Test-Path -LiteralPath (Join-Path $Destination 'skills')) { return }
            $lastError = 'zip extraido mas sem a pasta skills/'
        } catch {
            $lastError = $_.Exception.Message
        }
    }

    $tar = Get-Command tar.exe -ErrorAction SilentlyContinue
    if (-not $tar) {
        $tar = Get-Command tar -CommandType Application -ErrorAction SilentlyContinue
    }
    if ($tar) {
        try {
            if (-not (Test-Path -LiteralPath $Destination)) {
                New-Item -ItemType Directory -Path $Destination -Force | Out-Null
            }
            & $tar.Source -xf $ZipPath -C $Destination
            if ($LASTEXITCODE -eq 0 -and (Test-Path -LiteralPath (Join-Path $Destination 'skills'))) { return }
            $lastError = "tar retornou exit $LASTEXITCODE"
        } catch {
            $lastError = $_.Exception.Message
        }
    }

    try {
        Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction Stop
        if (Test-Path -LiteralPath $Destination) {
            Remove-Item -LiteralPath $Destination -Recurse -Force -ErrorAction SilentlyContinue
        }
        [System.IO.Compression.ZipFile]::ExtractToDirectory($ZipPath, $Destination) | Out-Null
        if (Test-Path -LiteralPath (Join-Path $Destination 'skills')) { return }
        $lastError = 'zip extraido mas sem a pasta skills/'
    } catch {
        if (-not $lastError) { $lastError = $_.Exception.Message }
    }

    if (-not $lastError) { $lastError = 'falha desconhecida' }
    throw "Nao foi possivel extrair o zip $ZipPath ($lastError)"
}

$tmpDir = $null
$exitCode = 0

try {
    $destDir = if ($Dest) { $Dest } else { Get-AgentDest -AgentName $Agent }

    Write-Host 'opencode-skills installer'
    Write-Host ("  Origem:  " + $ZipUrl)
    Write-Host ("  Destino: " + $destDir)

    if ((Test-Path -LiteralPath $destDir) -and -not (Test-Path -LiteralPath $destDir -PathType Container)) {
        throw "O destino existe e nao e uma pasta: $destDir"
    }

    $tmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ('osk-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
    New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null

    $zipPath = Join-Path $tmpDir 'opencode-skills.zip'
    $extractDir = Join-Path $tmpDir 'extract'
    $srcSkills = Join-Path $extractDir 'skills'

    Write-Host 'Baixando o zip da release...'
    Save-Zip -Url $ZipUrl -Path $zipPath
    $zipSize = (Get-Item -LiteralPath $zipPath).Length
    Write-Host ("  Zip:     {0} ({1:N1} MB)" -f $zipPath, ($zipSize / 1MB))

    Write-Host 'Extraindo...'
    Expand-ZipFile -ZipPath $zipPath -Destination $extractDir
    if (-not (Test-Path -LiteralPath $srcSkills -PathType Container)) {
        throw 'O zip baixado nao contem a pasta skills/.'
    }

    if (-not (Test-Path -LiteralPath $destDir)) {
        New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    }

    $added = 0
    $updated = 0
    $skipped = 0
    $total = 0

    $skillDirs = @(Get-ChildItem -LiteralPath $srcSkills -Directory | Sort-Object -Property Name)
    foreach ($dir in $skillDirs) {
        if (-not (Test-Path -LiteralPath (Join-Path $dir.FullName 'SKILL.md') -PathType Leaf)) { continue }
        $total++
        $target = Join-Path $destDir $dir.Name
        if (Test-Path -LiteralPath $target) {
            if ($Force) {
                Remove-Item -LiteralPath $target -Recurse -Force
                Copy-Item -LiteralPath $dir.FullName -Destination $target -Recurse -Force
                $updated++
            } else {
                $skipped++
            }
        } else {
            Copy-Item -LiteralPath $dir.FullName -Destination $target -Recurse -Force
            $added++
        }
    }

    if ($total -eq 0) {
        throw 'Nenhuma skill (pasta com SKILL.md) foi encontrada no zip.'
    }

    Write-Host ''
    Write-Host 'Resumo:'
    Write-Host ("  Destino:          " + $destDir)
    Write-Host ("  Skills no pacote: " + $total)
    Write-Host ("  Novas:            " + $added)
    Write-Host ("  Atualizadas:      " + $updated)
    Write-Host ("  Ignoradas:        " + $skipped)
    if (($skipped -gt 0) -and (-not $Force)) {
        Write-Host '  Dica: use -Force para sobrescrever as skills que ja existem.'
    }
    Write-Host 'Concluido.'
} catch {
    $exitCode = 1
    Write-Host ''
    Write-Host ("ERRO: " + $_.Exception.Message)
} finally {
    if ($tmpDir -and (Test-Path -LiteralPath $tmpDir)) {
        Remove-Item -LiteralPath $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}

if ($script:IsFileInvocation) {
    exit $exitCode
}
if ($exitCode -ne 0) {
    throw 'Falha na instalacao das skills.'
}
