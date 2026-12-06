<#
.SYNOPSIS
  Atualiza o versoes.json (raiz do site) com a versão nova de uma plataforma.

.DESCRIPTION
  O app consulta https://zappytv.app.br/versoes.json no máximo uma vez por dia para saber se há versão nova.
  Rode este script a cada lançamento, depois de publicar o arquivo (release do GitHub ou loja), e faça commit
  do versoes.json. Veja o README, seção "Arquivo de versões".

  - windows / firetv-direto: passe -Arquivo; o script calcula o SHA-256 e o tamanho e monta o link do release
    (tag windows-vX.Y.Z ou firetv-direto-vX.Y.Z, nomes fixos ZappyTV-windows.msi e ZappyTV-firetv.apk).
  - google / amazon: só versão e código. Atualize o "estavel" só DEPOIS que a loja liberar a versão.

.EXAMPLE
  .\scripts\atualizar-versoes.ps1 -Plataforma windows -Versao 0.1.9 -Codigo 10 -Arquivo C:\caminho\ZappyTV-windows.msi

.EXAMPLE
  .\scripts\atualizar-versoes.ps1 -Plataforma windows -Canal beta -Versao 0.1.10-beta.1 -Codigo 11 -Arquivo .\ZappyTV-windows.msi

.EXAMPLE
  .\scripts\atualizar-versoes.ps1 -Plataforma google -Versao 0.1.9 -Codigo 10
#>
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('windows', 'firetv-direto', 'google', 'amazon')]
    [string]$Plataforma,

    [ValidateSet('estavel', 'beta')]
    [string]$Canal = 'estavel',

    [Parameter(Mandatory = $true)]
    [string]$Versao,

    # versionCode (no Windows, o mesmo número do Android daquela versão).
    [Parameter(Mandatory = $true)]
    [int]$Codigo,

    # Obrigatório para windows e firetv-direto: o MSI ou o APK que foi publicado no release.
    [string]$Arquivo,

    # Opcional: muda a tag do release (padrão windows-vX.Y.Z / firetv-direto-vX.Y.Z).
    [string]$Tag,

    # Opcional: versão (código) mais antiga que ainda funciona. 0 = remove o campo.
    [int]$Minimo = -1
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$caminhoJson = Join-Path $raiz 'versoes.json'
$repo = 'https://github.com/f4biofish/Zappy-TV-Site/releases/download'
$nomes = @{ 'windows' = 'ZappyTV-windows.msi'; 'firetv-direto' = 'ZappyTV-firetv.apk' }

$json = [IO.File]::ReadAllText($caminhoJson) | ConvertFrom-Json

# Grava uma propriedade, criando se não existir.
function Definir($objeto, [string]$nome, $valor) {
    $objeto | Add-Member -NotePropertyName $nome -NotePropertyValue $valor -Force
}

if (-not $json.plataformas.PSObject.Properties[$Plataforma]) {
    Definir $json.plataformas $Plataforma ([pscustomobject]@{})
}
$plat = $json.plataformas.$Plataforma

$entrada = [ordered]@{ versao = $Versao; codigo = $Codigo }

if ($nomes.ContainsKey($Plataforma)) {
    if (-not $Arquivo) { throw "Para $Plataforma passe -Arquivo com o $($nomes[$Plataforma]) publicado." }
    $item = Get-Item -LiteralPath $Arquivo
    if (-not $Tag) { $Tag = "$Plataforma-v$Versao" }
    $entrada.url = "$repo/$Tag/$($nomes[$Plataforma])"
    $entrada.sha256 = (Get-FileHash -Algorithm SHA256 -LiteralPath $item.FullName).Hash.ToLowerInvariant()
    $entrada.tamanhoMb = [int][Math]::Round($item.Length / 1MB)
}

# Mantém o "minimo" que já existia, a não ser que um novo tenha sido passado.
$anterior = $plat.PSObject.Properties[$Canal]
if ($Minimo -gt 0) {
    $entrada.minimo = $Minimo
} elseif ($Minimo -lt 0 -and $anterior -and $anterior.Value.PSObject.Properties['minimo']) {
    $entrada.minimo = $anterior.Value.minimo
}

Definir $plat $Canal ([pscustomobject]$entrada)

# UTF-8 sem BOM: o leitor do app não aceita o BOM que o Set-Content do Windows PowerShell coloca.
$texto = $json | ConvertTo-Json -Depth 10
[IO.File]::WriteAllText($caminhoJson, $texto + "`n", (New-Object System.Text.UTF8Encoding($false)))

Write-Host "versoes.json: $Plataforma/$Canal = $Versao (codigo $Codigo)"
if ($entrada.Contains('url')) {
    Write-Host "  url:    $($entrada.url)"
    Write-Host "  sha256: $($entrada.sha256)"
    Write-Host "  tamanho: $($entrada.tamanhoMb) MB"
}
Write-Host 'Confira com: git diff versoes.json'
