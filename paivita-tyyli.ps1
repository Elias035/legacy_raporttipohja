<#
.SYNOPSIS
  Päivittää tämän pohjan tyylitiedostot (tyyli/) olemassa oleviin projekteihin.

.DESCRIPTION
  Korvaa kunkin projektin tyyli/-kansion tämän pohjan versiolla. Muihin
  tiedostoihin ei kosketa. Kansiot, joissa ei ole tyyli/tamk-raportti-2024.cls:ää,
  ohitetaan. Jos projekti on GitHub-repo, muutos commitoidaan ja pushataan
  kuten muutkin.

.EXAMPLE
  .\paivita-tyyli.ps1 D:\raportit\*
.EXAMPLE
  .\paivita-tyyli.ps1 D:\raportit\fysiikka-lab1, D:\raportit\ryhmatyo
#>
param(
  [Parameter(Mandatory = $true, ValueFromRemainingArguments = $true)][string[]]$Projektit
)

$ErrorActionPreference = 'Stop'
$pohja = $PSScriptRoot
$lahde = Join-Path $pohja 'tyyli'

function Hae-Versio([string]$cls) {
  $rivi = Select-String -Path $cls -Pattern '\\ProvidesClass\{[^}]*\}\[([^\]]*)\]' | Select-Object -First 1
  if ($rivi) { $rivi.Matches[0].Groups[1].Value } else { '?' }
}

$uusi = Hae-Versio (Join-Path $lahde 'tamk-raportti-2024.cls')
$polut = $Projektit | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ }
$kansiot = foreach ($p in $polut) {
  $osumat = @(Get-Item -Path $p -Force -ErrorAction SilentlyContinue | Where-Object { $_.PSIsContainer })
  if ($osumat.Count -eq 0) { Write-Host "Ei löydy: $p" -ForegroundColor Yellow }
  $osumat
}

$maara = 0
foreach ($k in $kansiot) {
  $kohde = Join-Path $k.FullName 'tyyli'
  $cls = Join-Path $kohde 'tamk-raportti-2024.cls'
  if ($k.FullName.TrimEnd('\') -eq $pohja.TrimEnd('\')) { continue }
  if (-not (Test-Path $cls)) {
    Write-Host "Ohitettu (ei projekti): $($k.FullName)" -ForegroundColor DarkGray
    continue
  }
  $vanha = Hae-Versio $cls
  Remove-Item -Recurse -Force $kohde
  Copy-Item -Recurse $lahde $kohde
  Write-Host "$($k.FullName): $vanha -> $uusi" -ForegroundColor Green
  $maara++
}
Write-Host "Päivitetty $maara projektia."
