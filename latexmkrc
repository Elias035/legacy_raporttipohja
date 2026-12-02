# latexmk-asetukset TAMKin raporttipohjalle.
# Käännös: latexmk   (LaTeX Workshop käyttää tätä automaattisesti)

use File::Path qw(make_path);

$pdf_mode = 4;                 # LuaLaTeX
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$bibtex_use = 2;               # aja biber tarvittaessa
$biber = 'biber %O %S';
@default_files = ('raportti.tex');   # opinnäytetyössä opinnaytetyo.tex (uusi-projekti.ps1 vaihtaa)

# Kaikki käännöksen tuottamat tiedostot (myös PDF) kansioon build/
$out_dir = 'build';

# Tyylitiedostot (luokka, lähdetyyli, kansikuva) löytyvät kansiosta tyyli/
$ENV{'TEXINPUTS'} = './tyyli//' . $search_path_separator . ($ENV{'TEXINPUTS'} // '');

# \include kirjoittaa jokaiselle tiedostolle oman .aux-tiedoston alikansioon,
# joten alikansioiden täytyy olla olemassa build/-kansiossa.
make_path(map { "$out_dir/$_" } qw(alku luvut liitteet));

$clean_ext = 'bbl run.xml synctex.gz lokv lokd';
