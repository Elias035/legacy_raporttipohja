# TAMKin raporttipohja (LaTeX)

LaTeX-pohja kurssitöille, harjoitustöille ja muille raporteille. Se vastaa TAMKin Word-raporttipohjaa (`2024_raporttipohja_300925.docx`) ja Kirjallisen raportoinnin oppaita A–G. Pohjassa ovat valmiina kansilehti, sisällysluettelo, lähdeluettelo, liitteet, TAMKin viittaustyyli sekä tarvittaessa tekoälysivu ja erityissanasto.

Samalla pohjalla kirjoitetaan myös opinnäytetyö. Siihen tulevat lisäksi tiivistelmä ja abstract (ks. *Opinnäytetyö*).

## Vaatimukset

- LaTeX-jakelu, jossa on LuaLaTeX, biber ja latexmk. Suositus on TeX Live (<https://tug.org/texlive/>), jolla pohja on kehitetty ja testattu. MiKTeX toimii myös.
- Fontit Arial, Cambria Math ja Consolas, jotka tulevat Windowsin ja Officen mukana. Jos niitä ei ole, pohja käyttää korvaavia fontteja (Liberation Sans tai TeX Gyre Heros, Latin Modern Math, DejaVu Sans Mono).
- Suositus: VS Code ja LaTeX Workshop -laajennus

## Aloitus

1. Hae pohja: GitHubissa *Use this template* tai *Code → Download ZIP*, tai `git clone`.
2. Avaa kansio VS Codessa (*File → Open Folder*) ja tallenna `raportti.tex`, jolloin työ kääntyy.
3. Täytä tietolohko päätiedoston alussa, ja korvaa muut punaiset `[…]`-kohdat omalla tekstilläsi (ks. *Täytettävät kohdat*).
4. Kirjoita lukuja kansioon `luvut/` ja lisää ne päätiedostoon (ks. *Kansiot*).

Jos kirjoitat useita raportteja, luo kullekin oma projektikansio skriptillä (ks. *Uusi projekti*). Opinnäytetyö luodaan samalla skriptillä.

## Kääntäminen

```
latexmk
```

Komento ajaa LuaLaTeXin ja biberin niin monta kertaa kuin tarvitaan. Valmis PDF on tiedosto `build/raportti.pdf` (opinnäytetyössä `build/opinnaytetyo.pdf`). Kaikki väliaikaiset tiedostot menevät kansioon `build/`, joten projektin juurikansio pysyy siistinä. Komento `latexmk -c` siivoaa väliaikaiset tiedostot.

**VS Code:** avaa koko kansio (*File → Open Folder*). Kansiossa `.vscode/` ovat valmiina:

- VS Code ehdottaa LaTeX Workshop -laajennuksen asentamista, jos sitä ei ole.
- Kansiota avattaessa päätiedosto aukeaa automaattisesti. Ensimmäisellä kerralla VS Code kysyy, sallitaanko kansion automaattiset tehtävät: valitse *Allow*.
- Tallennus kääntää työn. PDF-esikatselu (Ctrl+Alt+V) aukeaa oikealle puolelle kansiosta `build/`.
- SyncTeX toimii: Ctrl+klikkaus PDF:ssä vie lähdekoodiin.
- Pitkät rivit rivitetään näytöllä, eikä haku etsi kansiosta `build/`.
- Ctrl+Shift+B kääntää, ja tehtävä *Siivoa build/* tyhjentää käännöskansion.

Kääntäminen pelkällä `lualatex`-komennolla ei toimi, koska tyylitiedostot ovat kansiossa `tyyli/` ja latexmk kertoo LaTeXille niiden sijainnin.

## Kansiot

```
raportti.tex       päätiedosto: tietolohko ja lukujen järjestys
lahteet.bib        lähteet
alku/              tekoälysivu ja erityissanasto (opinnäytetyössä myös tiivistelmä ja abstract)
luvut/             yksi tiedosto lukua kohti: 01-johdanto.tex, 02-luvun-nimi.tex …
liitteet/          yksi tiedosto liitettä kohti: liite-01.tex, liite-02.tex …
kuvat/             kuvat, alikansio luvuittain: kuvat/02-luvun-nimi/…
koodit/            ohjelmakooditiedostot, alikansio luvuittain
tyyli/             luokka, viittaustyyli ja kansikuva (älä muokkaa)
build/             käännöksen tulokset ja PDF (syntyy automaattisesti)
```

Pohjan kansiossa `opinnaytetyo/` ovat opinnäytetyön lisätiedostot. Skripti kopioi ne opinnäytetyöprojektiin (ks. *Opinnäytetyö*), eikä niitä muokata pohjassa.

Käytännöt:

- **Uusi luku:** luo tiedosto, esimerkiksi `luvut/02-luvun-nimi.tex`, ja lisää päätiedostoon rivi `\include{luvut/02-luvun-nimi}`. Liitteet lisätään samalla tavalla `\appendix`-rivin jälkeen.
- **Numeroetuliite** (`01-`, `02-` …) pitää tiedostot lukujärjestyksessä. Luvun kuvien ja koodien alikansio nimetään samoin kuin luvun tiedosto.
- **Polut:** kansioita `kuvat/` ja `koodit/` ei kirjoiteta polkuihin. Kirjoita siis `\includegraphics{02-luvun-nimi/kuvan-nimi}` ja `\lstinputlisting{02-luvun-nimi/koodi.py}`.
- **Viittausnimien etuliitteet:** `luku:`, `kuva:`, `kuvio:`, `taulukko:`, `koodi:`, `yht:` ja `liite:`. Esimerkki: `\label{kuvio:kuvion-nimi}` ja tekstissä `kuvio~\ref{kuvio:kuvion-nimi}`.
- **Vain yhden luvun kääntäminen:** poista päätiedostosta rivin `\includeonly{luvut/01-johdanto}` kommenttimerkki ja vaihda tilalle haluamasi luku. Käännös on nopeampi, ja sivu- ja kuvanumerot pysyvät edellisen täyden käännöksen mukaisina. Palauta kommenttimerkki ennen lopullista käännöstä.

## Täytettävät kohdat

Kaikki kohdat, jotka on vaihdettava omaan tekstiin, on merkitty komennolla `\tayta{…}`, esimerkiksi `\otsikko{\tayta{Raportin nimi}}`. Korvaa koko `\tayta{…}`, ei pelkkää sen sisältöä: `\otsikko{Oma työn nimi}`.

- PDF:ssä täyttämätön kohta näkyy punaisena hakasulkeissa.
- Jokaisesta jäljellä olevasta kohdasta tulee käännösvaroitus "Täyttämätön kohta: …". Varoitukset näkyvät VS Coden Problems-paneelissa. Käännöksen lopussa tulee yhteenveto kohtien määrästä.
- Kun työ on valmis, käännä optiolla `\documentclass[valmis]{tamk-raportti-2024}`. Silloin jokainen jäljellä oleva `\tayta` on virhe, eikä PDF:ää synny.
- Omaan muistiinpanoon voi käyttää samaa komentoa: `\tayta{tarkista luku}`.

## Tietolohko

Täytä päätiedoston alussa oleva lohko. Kansilehti ja PDF:n tiedot muodostuvat siitä automaattisesti.

| Komento | Merkitys |
|---|---|
| `\otsikko{…}`, `\alaotsikko{…}` | työn nimi ja alaotsikko; alaotsikko on valinnainen |
| `\tyyppi{Harjoitustyö}` | kansilehden asiakirjatyyppi, tulostuu isoin kirjaimin; oletus Raportti |
| `\opintojakso{Fysiikka 1}{5N00XX00}` | kansilehdellä "Fysiikka 1 (5N00XX00)"; koodin voi jättää tyhjäksi: `{}` |
| `\tekija{Etunimi}{Sukunimi}` | yksi rivi jokaista tekijää kohti |
| `\tutkintoohjelma{…}`, `\suuntautuminen{…}` | tutkinto-ohjelma ja suuntautuminen; poista suuntautumisen rivi, jos sitä ei ole |
| `\pvm{3}{2026}` | valinnainen: lukitsee kuukauden ja vuoden; ilman sitä käytetään käännöspäivän kuukautta ja vuotta |

Opinnäytetyön tietolohkossa ei ole tyyppiä eikä opintojaksoa, mutta siinä on tiivistelmän ja abstractin tiedot (ks. *Opinnäytetyö*).

## Tekstin kirjoittaminen

Kirjoita tavallista LaTeXia. Pohja muotoilee tekstin TAMKin ohjeiden mukaiseksi.

- **Otsikot:** `\chapter`, `\section` ja `\subsection` tuottavat numeroidut otsikot. `\paragraph{…}` tuottaa kappaleotsikon, jota ei numeroida eikä näytetä sisällysluettelossa.
- **Luettelot:** `itemize` ja `enumerate`.
- **Pitkät lainaukset:** `quote`. Tutkimusaineiston lainaus kursivoidaan kirjoittamalla `\begin{quote}\itshape …`.
- **Taulukot:** `table`-ympäristö. Otsikko on taulukon yläpuolella, ja rivien väli ja ruudukko tulevat pohjasta. Desimaaliluvut kirjoitetaan pisteellä, ja `S`-sarake tasaa ne. Lisää esimerkkejä: [esimerkkipohjan luku](https://github.com/Elias035/TAMK_raporttipohja_LaTeX_2024/blob/0ff760d/luvut/02-teoria.tex).

  ```latex
  \begin{table}[htbp]
    \caption{Aineiden pH-arvoja}
    \label{taulukko:ph}
    \begin{tabularx}{\linewidth}{|l|X|S[table-format=2.1]|}
      \hline
      Nro & Aine  & {pH} \\ \hline
      1   & maito & 6.2  \\ \hline
      2   & saippua & 9.8 \\ \hline
    \end{tabularx}
  \end{table}
  ```
- **Kuvat:** valokuvat ja kuvankaappaukset kirjoitetaan `kuva`-ympäristöön (KUVA 1.). Kaaviot ja kuvaajat kirjoitetaan `kuvio`-ympäristöön (KUVIO 1.). Molemmat toimivat kuten `figure`, ja otsikko tulee kuvan alle. Kuvaajan nimi kirjoitetaan otsikkoon: `(Kuva: Etunimi Sukunimi 2024)`. Anna jokaiselle kuvalle vaihtoehtoinen teksti `alt`-avaimella. Kuvatiedosto on tässä `kuvat/02-luvun-nimi/kaavio.png`:

  ```latex
  \begin{kuvio}[htbp]
    \includegraphics[width=12cm, alt={Kaavion sisällön kuvaus}]{02-luvun-nimi/kaavio}
    \caption{Kaavion otsikko}
    \label{kuvio:kaavio}
  \end{kuvio}
  ```
  **Tumma versio kuvasta:** tallenna samaan kansioon tiedosto, jonka nimen loppuun on lisätty `-tumma`, esimerkiksi `kaavio-tumma.png`. Optiolla `tumma` sitä käytetään automaattisesti. Ilman optiota käytetään alkuperäistä kuvaa. Jos tummaa versiota ei ole, alkuperäinen kuva näkyy molemmissa tiloissa.
- **Ohjelmakoodi:** `koodi`-ympäristö (KOODI 1.), jonka sisällä on `lstlisting` tai `\lstinputlisting`. Lyhyt koodi tekstin seassa kirjoitetaan komennolla `\lstinline{…}`.
- **Yhtälöt:** `equation` tuottaa numeroidun yhtälön ja `equation*` numeroimattoman. Luvut ja yksiköt kirjoitetaan `siunitx`-paketin komennoilla `\qty{22.5}{\volt}` ja `\num{1234.5}`. Lähteeseen kirjoitetaan aina desimaalipiste, ja pohja tulostaa pilkun. Pystyt d, e ja i: `\dd`, `\ee`, `\ii`.
- **Erityissanasto:** tiedostossa `alku/lyhenteet.tex` on ympäristö `\begin{lyhenteet}{Erityissanasto}` tai `{Lyhenteet ja termit}`, jonka sisällä kukin termi kirjoitetaan muodossa `\item[lyhenne] selitys`. Raportissa sanasto otetaan käyttöön poistamalla päätiedoston rivin `\include{alku/lyhenteet}` kommenttimerkki. Opinnäytetyössä rivi on valmiina; jos sanastoa ei tarvita, poista tiedosto ja sen `\include`-rivi.
- **Tekoälysivu:** tiedostossa `alku/tekoaly.tex` valitaan `\begin{tekoaly}{kyllä}` tai `{ei}`. Kun vastaus on kyllä, täytä kentät `\sovellukset`, `\kayttotarkoitus` ja `\osiot`. Raportissa sivu otetaan käyttöön poistamalla rivin `\include{alku/tekoaly}` kommenttimerkki, ja sen otsikko on "Tekoälyn käyttö". Opinnäytetyössä sivu on valmiina, ja sen tekstit ovat TAMKin opinnäytetyöpohjan mukaiset.
- **Liitteet:** `\appendix`-rivin jälkeen jokainen `\chapter{…}` muuttuu muotoon "Liite N. Otsikko". LIITTEET-otsikko, sisällysluettelon rivit sekä monisivuisen liitteen merkinnät "1 (3)" ja "(jatkuu)" tulevat automaattisesti.

## Lähdeviitteet

| Kirjoitat | Tulos |
|---|---|
| `\parencite[15]{korpela2018}` | (Korpela 2018, 15) |
| `\textcite{kekale2020}` | Kekäle ja Puusa (2020) |
| `\lviite[41--43]{kekale2020}` | (Kekäle & Puusa 2020, 41–43.), kun viite päättää kappaleen ja seisoo virkkeiden jälkeen |
| `Hannikaisen \vuosi{hannikainen2020} mukaan` | Hannikaisen (2020) mukaan |
| `\parencite{kuisma2019,franssila2010}` | lähteet järjestyvät automaattisesti vanhimmasta uusimpaan |
| `\parencites[5]{franssila2010}[34]{kuisma2019}` | lähteet, joilla on omat sivunumerot; **kirjoita ne itse vuosijärjestykseen** |

Kolmen tai neljän tekijän lähteessä kaikki nimet näkyvät ensimmäisessä viitteessä ja myöhemmin muoto "Haapakoski ym.". Kun tekijöitä on yli neljä, muotoa "ym." käytetään heti. Saman tekijän saman vuoden julkaisut erotetaan muodolla 2020a, 2020b, ja jos vuosi puuttuu, tulostuu n.d.

Lähdeluettelo tulostuu komennolla `\lahdeluettelo`, ja siihen tulevat vain ne lähteet, joihin tekstissä viitataan. Jokainen lähde kirjoitetaan tiedostoon `lahteet.bib` omana merkintänään. Avain (tässä `korpela2018`) on oma valintasi, ja sillä lähteeseen viitataan tekstissä:

```bibtex
@book{korpela2018,
  author    = {Korpela, A. and Toinen, B.},
  year      = {2018},
  title     = {Teoksen nimi},
  subtitle  = {Alaotsikko},
  location  = {Tampere},
  publisher = {Kustantaja},
}
```

Muut tyypit: `@article` (lehtiartikkeli, kentät `journaltitle`, `volume`, `number`, `pages`), `@incollection` (artikkeli kokoomateoksessa, kentät `editor` ja `booktitle`), `@online` (verkkosivu, kentät `url` ja `urldate`), `@report` (raportti tai julkaisusarja, kentät `series` ja `number`). Esimerkki jokaisesta tyypistä: [esimerkkipohjan lahteet.bib](https://github.com/Elias035/TAMK_raporttipohja_LaTeX_2024/blob/0ff760d/lahteet.bib). Tärkeimmät erikoistapaukset:

- **Yhteisö tekijänä:** `author = {{Sosped-säätiö}}` (kaksinkertaiset aaltosulkeet).
- **Verkkolähde:** `urldate = {2022-09-12}` tuottaa merkinnän "Viitattu 12.9.2022."
- **Vaatii käyttöoikeuden:** `keywords = {kayttooikeus}`.
- **DOI:** `doi = {10.…}`. Kun DOI on annettu, se näytetään URL:n sijaan.
- **Laki:** `@legislation` kenttinä `title`, `date` ja `number`. Viite on (Elintarvikelaki 297/2021).
- **EU-direktiivi:** `@legislation` ilman `number`-kenttää, kenttinä `journaltitle` ja `date`.
- **Standardi:** `@standard`, jossa standardin tunnus on tekijänä: `author = {{SFS 5989}}`.
- **Opinnäytetyö:** `@thesis`. **Luento, haastattelu tai muu harvinainen lähde:** `@misc`, kuvaus kentässä `howpublished`.

## Luokan valinnat

Luokka on `tamk-raportti-2024`. Optiot yhdistetään pilkulla, esimerkiksi `\documentclass[tumma,desimaalipiste]{tamk-raportti-2024}`.

- `opinnaytetyo`: opinnäytetyö (ks. *Opinnäytetyö*). Opinnäytetyöprojektissa optio on valmiina.
- `desimaalipiste` tulostaa desimaalipisteen pilkun sijaan, esimerkiksi tekniikan aloilla.
- `tumma`: vaalea teksti tummanharmaalla pohjalla. Kansilehden logo ja taustatunnus ovat tummaan sopivissa väreissä. Tumman PDF:n voi myös palauttaa. Raporttipohjassa optio on oletuksena päällä. Vaalean PDF:n saat poistamalla sen. Omille kuville voi tehdä tummat versiot (ks. *Kuvat*). Muuten valkoisella pohjalla olevat kuvat jäävät valkoisiksi.
- `valmis`: lopullinen versio. Ilman tätä optiota kansilehdellä on punainen luonnosilmoitus. Optio poistaa ilmoituksen, ja jäljellä olevat `\tayta`-kohdat ovat virheitä (ks. *Täytettävät kohdat*). Jos myös `tumma` on päällä, PDF pysyy tummana ja käännös varoittaa siitä.
- **Saavutettava (tagattu) PDF:** poista päätiedoston ensimmäiseltä riviltä `\DocumentMetadata{…}` kommenttimerkki. Rivin on oltava ennen `\documentclass`-riviä. Toiminto on LaTeXin uusi ja kokeellinen ominaisuus. Muista silloin myös kuvien `alt`-tekstit.

## Uusi projekti

Jokainen raportti on oma kansionsa, jossa on oma kopio tyylitiedostoista. Projekti toimii siis itsenäisesti eikä automaattisesti riipu tästä pohjasta sen jälkeen kun projekti on kerran luotu.

Työkalu ajetaan VS Codessa, kun tämä pohjakansio on auki:

 *Ctrl+Shift+P → Tasks: Run Task → Uusi projekti*

**Omien tietojen alustus:** (kun käytät työkalua ensimmäisen kerran)
- Työkalu luo tiedoston `omat-tiedot.tex` ja pysähtyy.
- Täytä tähän tiedostoon nimesi, tutkinto-ohjelmasi ja suuntautumisesi ja tallenna se.
- Aja työkalu uudelleen. Tiedoston sisältö kopioituu tästä lähtien automaattisesti jokaisen uuden projektin tietolohkoon.

*(Tiedosto ei mene versionhallintaan. Se pysyy ainoastaan paikallisena tiedostona.)*

**Uuden projektin luonti:**
- Työkalu kysyy järjestyksessä:
  - **kansio**, johon projekti luodaan, esimerkiksi `D:\raportit\sähkötekniikan_perusteet\portfolio`. Kansio ei saa olla olemassa, tai sen on oltava tyhjä.
  - **tyyppi**: *raportti* tai *opinnäytetyö* (ks. *Opinnäytetyö*).
  - **GitHub-repo**: *ei* tai *kyllä* (ks. *GitHub-repo*).
  - **jäsenet**: GitHub-käyttäjät, jotka kutsutaan repoon. Jätä tyhjäksi, jos repoa ei luoda tai sitä ei jaeta muille.
- Uusi kansio aukeaa VS Codeen, ja `raportti.tex` aukeaa automaattisesti. Tallennus kääntää sen tiedostoon `build/raportti.pdf`.
- Täytä päätiedoston tietolohko (ks. *Tietolohko*). Omat tietosi ovat siinä jo valmiina.
- Tekoälysivu, erityissanasto ja liitepohja ovat raportissa valmiina mutta kommentoituina. Ne otetaan käyttöön päätiedoston kommenttimerkit poistamalla.

Saman voi tehdä myös päätteessä. Ainoa pakollinen valitsin on `-Kohde`:

```
powershell -ExecutionPolicy Bypass -File uusi-projekti.ps1 -Kohde D:\raportit\sähkötekniikan_perusteet\portfolio
```

- `-Opinnaytetyo`: opinnäytetyöprojekti (ks. *Opinnäytetyö*).
- `-GitHub`: projektista tehdään yksityinen GitHub-repo (ks. *GitHub-repo*).
- `-Jasenet kayttaja1,kayttaja2`: kutsuu GitHub-käyttäjät repoon. Vaatii valitsimen `-GitHub`.

### GitHub-repo

Valitsimella `-GitHub` (VS Coden tehtävässä *kyllä*) skripti tekee kansiosta git-repon ja luo siitä **yksityisen** GitHub-repon. Valitsimella `-Jasenet` repo jaetaan muille, esimerkiksi ryhmätyön jäsenille:

```
powershell -ExecutionPolicy Bypass -File uusi-projekti.ps1 -Kohde D:\raportit\sähkötekniikan_perusteet\labra_1 -GitHub -Jasenet kayttaja1,kayttaja2
```

- Jokainen projekti on oma repo, joten kukin näkee vain ne raportit, joihin hänet on kutsuttu.
- Jos tekijöitä on useita, lisää muiden `\tekija`-rivit päätiedostoon.
- Edellyttää GitHub CLI:tä. Asenna ja kirjaudu kerran: `winget install GitHub.cli` ja `gh auth login`.
- Käyttäjän voi lisätä myöhemmin GitHubissa: *Settings → Collaborators → Add people*.

## Opinnäytetyö

Opinnäytetyöprojekti luodaan samalla skriptillä valitsimella `-Opinnaytetyo` (VS Coden tehtävässä tyypiksi *opinnäytetyö*):

```
powershell -ExecutionPolicy Bypass -File uusi-projekti.ps1 -Kohde D:\raportit\opinnaytetyo -Opinnaytetyo -GitHub
```

Projekti on muuten samanlainen kuin raportti, mutta:

- Päätiedosto on `opinnaytetyo.tex`, ja siinä on luokan optio `opinnaytetyo`. PDF on tiedosto `build/opinnaytetyo.pdf`.
- Kansilehdellä lukee tyypin ja opintojakson sijaan OPINNÄYTETYÖ.
- Kansiossa `alku/` ovat lisäksi tiivistelmä (`tiivistelma.tex`) ja abstract (`abstract.tex`). Niihin kirjoitetaan vain teksti, ja otsikkotiedot tulevat tietolohkosta. Tekoälysivu ja erityissanasto ovat päätiedostossa valmiina.
- Tiivistelmän sivumäärä ja liitteiden sivumäärä lasketaan automaattisesti. Ne ovat oikein toisesta käännöksestä alkaen, ja latexmk hoitaa tämän itse.

Opinnäytetyön tietolohkon lisäkomennot:

| Komento | Merkitys |
|---|---|
| `\asiasanat{…}` | tiivistelmän asiasanat |
| `\englanninotsikko`, `\englanninalaotsikko`, `\degreeprogramme`, `\programmeoption`, `\keywords` | samat tiedot englanniksi abstractia varten |

Nämä komennot ja ympäristöt `tiivistelma` ja `abstract` toimivat vain optiolla `opinnaytetyo`. Ilman sitä niistä tulee selkeä virheilmoitus. Pohjan kansiossa `opinnaytetyo/` ovat opinnäytetyön päätiedosto, tiivistelmä ja abstract, ja luokan opinnäytetyöosat ovat tiedostossa `tyyli/tamk-opinnaytetyo.clo`.

## Tyylin päivittäminen projekteihin

Uudet ominaisuudet (esimerkiksi uusi kuvatyyppi) lisätään tämän pohjan tiedostoon `tyyli/tamk-raportti-2024.cls` (opinnäytetyön osat tiedostoon `tyyli/tamk-opinnaytetyo.clo`). Nosta samalla `\ProvidesClass`-rivin versionumeroa. Päivitys viedään projekteihin komennolla:

```
powershell -ExecutionPolicy Bypass -File paivita-tyyli.ps1 D:\raportit\*
```

tai tehtävällä *Päivitä tyyli projekteihin*. Skripti korvaa kunkin projektin `tyyli/`-kansion ja tulostaa version vanha → uusi. Se ei koske muihin tiedostoihin, ja kansiot, jotka eivät ole projekteja, ohitetaan. Projekti, jota ei päivitetä, kääntyy edelleen vanhalla tyylillä. Jos projekti on GitHub-repo, päivitys commitoidaan ja pushataan kuten muutkin muutokset.

## Git

Tiedostot `.gitignore` ja `.gitattributes` ovat valmiina. Versionhallintaan menevät vain lähdetiedostot, ja kansio `build/` sekä LaTeXin väliaikaiset tiedostot jätetään pois.

## Tunnetut rajoitukset

- Komento `\parencites`, jossa lähteillä on omat sivunumerot, ei järjestä lähteitä automaattisesti.
- Kansikuva (`tyyli/tamk-kansi.pdf`) on muunnettu Word-pohjasta, eikä sitä ole tarkoitus muokata.
