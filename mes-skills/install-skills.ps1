<#
  Installe tous les skills listes dans skills.txt.

  Utilisation :
    .\install-skills.ps1            -> installation globale (tous les projets)
    .\install-skills.ps1 -Projet    -> installation dans le projet courant uniquement
#>
param(
    [switch]$Projet
)

$liste = Join-Path $PSScriptRoot "skills.txt"
if (-not (Test-Path $liste)) {
    Write-Host "skills.txt introuvable a cote du script." -ForegroundColor Red
    exit 1
}

$ok = @(); $echecs = @()

foreach ($ligne in Get-Content $liste) {
    $ligne = $ligne.Trim()
    if ($ligne -eq "" -or $ligne.StartsWith("#")) { continue }

    $parts  = $ligne.Split("|")
    $depot  = $parts[0].Trim()
    $noms   = if ($parts.Count -gt 1) { $parts[1].Trim() } else { "" }

    $cmd = @("skills", "add", $depot)
    if ($noms -ne "") { $cmd += "--skill"; $cmd += $noms.Split(" ", [StringSplitOptions]::RemoveEmptyEntries) }
    if (-not $Projet) { $cmd += "-g" }

    Write-Host "`n>>> npx $($cmd -join ' ')" -ForegroundColor Cyan
    & npx @cmd

    if ($LASTEXITCODE -eq 0) { $ok += $depot } else { $echecs += $depot }
}

Write-Host "`n===== Resultat =====" -ForegroundColor Yellow
Write-Host "Reussis : $($ok.Count)" -ForegroundColor Green
$ok | ForEach-Object { Write-Host "  + $_" -ForegroundColor Green }
if ($echecs.Count -gt 0) {
    Write-Host "Echecs : $($echecs.Count)  (verifie le nom avec : npx skills find <nom>)" -ForegroundColor Red
    $echecs | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
}
