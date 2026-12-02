<#
.SYNOPSIS
  Luo uuden kurssityö- tai raporttiprojektin tämän pohjan pohjalta.

.DESCRIPTION
  Projekti saa oman kopion tyylitiedostoista (tyyli/), latexmkrc:stä ja
  VS Coden asetuksista, joten se kääntyy itsenäisesti eikä viittaa tähän
  pohjaan. Omat tiedot tulevat tiedostosta omat-tiedot.tex.
  Tyylin päivitys myöhemmin: paivita-tyyli.ps1.

.EXAMPLE
  .\uusi-projekti.ps1 -Kohde D:\kurssit\fysiikka-lab1 -Opintojakso "Fysiikka 1" -Koodi 5N00XX00

.EXAMPLE
  .\uusi-projekti.ps1 -Kohde D:\kurssit\ryhmatyo -GitHub -Jasenet kayttaja1,kayttaja2
  Luo lisäksi yksityisen GitHub-repon ja kutsuu jäsenet siihen.
#>
param(
  [Parameter(Mandatory = $true)][string]$Kohde,
  [string]$Otsikko,
  [string]$Tyyppi,
  [string]$Opintojakso,
  [string]$Koodi,
  [switch]$GitHub,
  [string[]]$Jasenet
)

$ErrorActionPreference = 'Stop'
$pohja = $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding $false

function Lue-Teksti([string]$polku) {
  [System.IO.File]::ReadAllText($polku, $utf8)
}
function Kirjoita-Teksti([string]$polku, [string]$teksti) {
  $teksti = $teksti -replace "`r`n", "`n"
  [System.IO.File]::WriteAllText($polku, $teksti, $utf8)
}
function Lopeta([string]$viesti) {
  Write-Host $viesti -ForegroundColor Red
  exit 1
}

# Jäsenet voivat tulla yhtenä pilkulla eroteltuna merkkijonona (VS Coden tehtävä)
$jasenlista = @($Jasenet | ForEach-Object { $_ -split '[,\s]+' } | Where-Object { $_ })
if ($jasenlista.Count -gt 0 -and -not $GitHub) {
  Lopeta "-Jasenet vaatii myös valitsimen -GitHub."
}

# ------------------------------------------------------------ tarkistukset
$omat = Join-Path $pohja 'omat-tiedot.tex'
if (-not (Test-Path $omat)) {
  Copy-Item (Join-Path $pohja 'omat-tiedot.esimerkki.tex') $omat
  Lopeta "Täytä ensin omat tietosi tiedostoon $omat ja aja komento uudelleen."
}

$Kohde = [System.IO.Path]::GetFullPath($Kohde)
if ((Test-Path $Kohde) -and @(Get-ChildItem -Force $Kohde).Count -gt 0) {
  Lopeta "Kansio $Kohde on jo olemassa eikä ole tyhjä."
}

if ($GitHub) {
  if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Lopeta ("GitHub CLI (gh) puuttuu. Asenna ja kirjaudu kerran:`n" +
            "  winget install GitHub.cli`n  gh auth login`n" +
            "Avaa sen jälkeen uusi pääte ja aja komento uudelleen.")
  }
  gh auth status *> $null
  if ($LASTEXITCODE -ne 0) { Lopeta "gh ei ole kirjautunut. Aja ensin: gh auth login" }
  if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Lopeta "git puuttuu." }
}

# ------------------------------------------------------------ kopiointi
New-Item -ItemType Directory -Force $Kohde | Out-Null
foreach ($k in 'luvut', 'kuvat', 'koodit', '.vscode') {
  New-Item -ItemType Directory -Force (Join-Path $Kohde $k) | Out-Null
}
Copy-Item -Recurse (Join-Path $pohja 'tyyli') (Join-Path $Kohde 'tyyli')
foreach ($t in 'latexmkrc', '.gitignore', '.gitattributes', 'lahteet.bib',
               'luvut\01-johdanto.tex', 'kuvat\.gitkeep', 'koodit\.gitkeep',
               '.vscode\settings.json', '.vscode\extensions.json') {
  Copy-Item (Join-Path $pohja $t) (Join-Path $Kohde $t)
}

# latexmk kääntää raportti.tex:n
$rc = Join-Path $Kohde 'latexmkrc'
Kirjoita-Teksti $rc ((Lue-Teksti $rc).Replace("'opinnaytetyo.tex'", "'raportti.tex'"))

# Projektin VS Code -tehtävät (ilman pohjan omia tehtäviä)
Kirjoita-Teksti (Join-Path $Kohde '.vscode\tasks.json') @'
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Avaa raportti.tex",
      "type": "shell",
      "command": "code",
      "args": ["-r", "raportti.tex"],
      "presentation": { "reveal": "never", "close": true },
      "problemMatcher": [],
      "runOptions": { "runOn": "folderOpen" }
    },
    {
      "label": "Käännä (latexmk)",
      "type": "shell",
      "command": "latexmk",
      "problemMatcher": [],
      "group": { "kind": "build", "isDefault": true }
    },
    {
      "label": "Siivoa build/",
      "type": "shell",
      "command": "latexmk",
      "args": ["-C"],
      "problemMatcher": []
    }
  ]
}
'@

# ------------------------------------------------------------ raportti.tex
$tex = Lue-Teksti (Join-Path $pohja 'raportti.tex')
$tex = $tex -replace "`r`n", "`n"

$alku = $tex.IndexOf('% >>> omat tiedot')
$loppuMerkki = '% <<< omat tiedot'
$loppu = $tex.IndexOf($loppuMerkki)
if ($alku -lt 0 -or $loppu -lt $alku) { Lopeta "raportti.tex: omat tiedot -merkinnät puuttuvat." }
$loppu = $loppu + $loppuMerkki.Length + 1   # rivinvaihto mukaan
$omatRivit = ((Lue-Teksti $omat) -replace "`r`n", "`n").Split("`n") |
  Where-Object { $_.Trim() -ne '' -and -not $_.TrimStart().StartsWith('%') }
$tex = $tex.Substring(0, $alku) + (($omatRivit -join "`n") + "`n") + $tex.Substring($loppu)

if ($Otsikko) {
  $tex = $tex.Replace('\otsikko{\tayta{Raportin nimi}}', "\otsikko{$Otsikko}")
}
if ($Tyyppi) {
  $tex = $tex.Replace('\tyyppi{Raportti}', "\tyyppi{$Tyyppi}")
}
if ($Opintojakso) {
  $tex = $tex.Replace('\opintojakso{\tayta{Opintojakson nimi}}', "\opintojakso{$Opintojakso}")
}
if ($PSBoundParameters.ContainsKey('Koodi')) {
  $tex = $tex.Replace('{\tayta{KOODI}}', "{$Koodi}")
}
Kirjoita-Teksti (Join-Path $Kohde 'raportti.tex') $tex

Write-Host "Projekti luotu: $Kohde" -ForegroundColor Green

# ------------------------------------------------------------ GitHub
if ($GitHub) {
  $repo = (Split-Path $Kohde -Leaf) -replace '[^A-Za-z0-9._-]', '-'
  Push-Location $Kohde
  try {
    git init -q -b main
    git add -A
    $viesti = if ($Otsikko) { "Uusi raportti: $Otsikko" } else { "Uusi raportti" }
    git commit -q -m $viesti
    if ($LASTEXITCODE -ne 0) { Lopeta "git commit epäonnistui." }

    gh repo create $repo --private --source . --push
    if ($LASTEXITCODE -ne 0) { Lopeta "GitHub-repon luonti epäonnistui. Paikallinen projekti on valmis." }

    $omistaja = gh api user --jq .login
    foreach ($j in $jasenlista) {
      gh api -X PUT "repos/$omistaja/$repo/collaborators/$j" --silent 2>$null
      if ($LASTEXITCODE -eq 0) {
        Write-Host "  Kutsuttu: $j" -ForegroundColor Green
      } else {
        Write-Host "  Kutsu epäonnistui: $j (tarkista käyttäjänimi)" -ForegroundColor Yellow
      }
    }
    Write-Host "Yksityinen repo: https://github.com/$omistaja/$repo" -ForegroundColor Green
  } finally {
    Pop-Location
  }
}

if (Get-Command code -ErrorAction SilentlyContinue) { code $Kohde }
