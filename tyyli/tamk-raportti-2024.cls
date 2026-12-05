%% tamk-raportti-2024.cls
%% TAMKin raporttipohja LaTeXille (LuaLaTeX + biber): kurssityöt,
%% harjoitustyöt ja muut raportit. Optiolla opinnaytetyo opinnäytetyö
%% (lisäosat tiedostossa tamk-opinnaytetyo.clo).
%% Ulkoasu vastaa TAMKin Word-pohjaa 2024_raporttipohja_300925.docx ja
%% Kirjallisen raportoinnin opasta (osat A–G).
%%
%% Tätä tiedostoa ei tarvitse muokata raporttia kirjoitettaessa.
%% Käyttöohje: README.md.
\NeedsTeXFormat{LaTeX2e}[2024/06/01]
\ProvidesClass{tamk-raportti-2024}[2026/12/03 v2.0 TAMKin raporttipohja]

% ---------------------------------------------------------------------------
% Optiot
%   desimaalipiste   \num, \qty ja S-sarakkeet desimaalipisteellä (oletus: pilkku)
%   tumma            vaalea teksti tummalla pohjalla
%   valmis           lopullinen versio: jäljellä oleva \tayta{...} on virhe;
%                    ilman optiota kansilehdellä on punainen luonnosilmoitus
%   opinnaytetyo     opinnäytetyö: kansilehdellä OPINNÄYTETYÖ, lisäksi
%                    tiivistelmä ja abstract (tamk-opinnaytetyo.clo)
% ---------------------------------------------------------------------------
\newif\iftamk@opinnaytetyo
\DeclareOption{opinnaytetyo}{\tamk@opinnaytetyotrue}
\newif\iftamk@desimaalipiste
\DeclareOption{desimaalipiste}{\tamk@desimaalipistetrue}
\newif\iftamk@tumma
\DeclareOption{tumma}{\tamk@tummatrue}
\newif\iftamk@valmis
\DeclareOption{valmis}{\tamk@valmistrue}
\DeclareOption*{\ClassWarningNoLine{tamk-raportti-2024}%
  {Tuntematon optio '\CurrentOption' ohitetaan}}
\ProcessOptions\relax
\iftamk@tumma\iftamk@valmis
  \ClassWarningNoLine{tamk-raportti-2024}%
    {Lopullinen versio on tumma. Vaalea versio: poista optio tumma}
\fi\fi

\LoadClass[12pt,a4paper,oneside]{report}

\RequirePackage{iftex}
\RequireLuaTeX

% ---------------------------------------------------------------------------
% Mitat. Word: "yksi riviväli" Arialilla = 1,15 x 12 pt = 13,8 pt,
% riviväli 1,5 = 20,7 pt. Tyhjä rivi kappaleiden välissä = 20,7 pt.
% ---------------------------------------------------------------------------
\newlength\tamk@yksirivi \setlength\tamk@yksirivi{13.8pt}
\newlength\tamk@rivi     \setlength\tamk@rivi{20.7pt}
\newlength\tamk@viivanpituus \setlength\tamk@viivanpituus{13.6cm}

% ---------------------------------------------------------------------------
% Kieli ja fontit
% ---------------------------------------------------------------------------
\RequirePackage[finnish]{babel}
\RequirePackage{amsmath}
\RequirePackage{fontspec}
\RequirePackage{unicode-math}

\IfFontExistsTF{Arial}
  {\setmainfont{Arial}[BoldFont=Arial Bold,ItalicFont=Arial Italic,
     BoldItalicFont=Arial Bold Italic]%
   \setsansfont{Arial}[BoldFont=Arial Bold,ItalicFont=Arial Italic,
     BoldItalicFont=Arial Bold Italic]}
  {\IfFontExistsTF{Liberation Sans}
    {\ClassWarningNoLine{tamk-raportti-2024}{Arial puuttuu, kaytetaan Liberation Sans -fonttia}%
     \setmainfont{Liberation Sans}\setsansfont{Liberation Sans}}
    {\ClassWarningNoLine{tamk-raportti-2024}{Arial puuttuu, kaytetaan TeX Gyre Heros -fonttia}%
     \setmainfont{TeX Gyre Heros}\setsansfont{TeX Gyre Heros}}}
\IfFontExistsTF{Consolas}
  {\setmonofont{Consolas}[Scale=MatchLowercase]}
  {\IfFontExistsTF{DejaVu Sans Mono}{\setmonofont{DejaVu Sans Mono}[Scale=MatchLowercase]}{}}
\IfFontExistsTF{Cambria Math}
  {\setmathfont{Cambria Math}}
  {\setmathfont{Latin Modern Math}}

% Peruskoko 12 pt; kaavojen ylä- ja alapuolelle yksi tyhjä rivi (opas G).
\renewcommand\normalsize{%
  \@setfontsize\normalsize{12}{13.8}%
  \abovedisplayskip 20.7\p@ \@plus2\p@ \@minus2\p@
  \abovedisplayshortskip \abovedisplayskip
  \belowdisplayskip \abovedisplayskip
  \belowdisplayshortskip \abovedisplayskip
  \let\@listi\@listI}
\normalsize

\RequirePackage{setspace}
\setstretch{1.5}

% ---------------------------------------------------------------------------
% Sivu: A4, vasen 4 cm, muut 2 cm, ylätunniste 1 cm ylälaidasta
% ---------------------------------------------------------------------------
\RequirePackage[a4paper,left=4cm,right=2cm,top=2cm,bottom=2cm,
  headheight=14pt,headsep=12.7pt,footskip=0.9cm]{geometry}
\setlength\topskip{10.9pt}
\setlength\parindent{\z@}
\setlength\parskip{\tamk@rivi}
\raggedbottom
\clubpenalty=10000
\widowpenalty=10000
\emergencystretch=1.5em

\RequirePackage{xcolor}
% tamkviola: otsikko ja logo, tamkkansitunnus: kansilehden iso taustatunnus
\iftamk@tumma
  % Tumma ulkoasu: vaalea teksti tummanharmaalla pohjalla.
  \definecolor{tamkpohja}{HTML}{1E1E1E}
  \definecolor{tamkperus}{HTML}{E8E8E8}
  \definecolor{tamkviola}{HTML}{C9A2FF}
  \colorlet{tamkkansitunnus}{tamkviola!22!tamkpohja}
  \definecolor{tamkteksti}{HTML}{E8E8E8}
  \definecolor{tamkkoodi}{HTML}{2B2B2B}
  \colorlet{tamkkoodiharmaa}{white!55!black}
  \colorlet{tamkkoodijono}{white!75!black}
  \colorlet{tamkkoodinumero}{white!50!black}
  \pagecolor{tamkpohja}
  \color{tamkperus}
\else
  \definecolor{tamkpohja}{HTML}{FFFFFF}
  \definecolor{tamkviola}{HTML}{4E008E}
  \definecolor{tamkkansitunnus}{HTML}{C3B6D9}
  \definecolor{tamkteksti}{HTML}{171717}
  \definecolor{tamkkoodi}{HTML}{F3F3F3}
  \colorlet{tamkkoodiharmaa}{black!60}
  \colorlet{tamkkoodijono}{black!75}
  \colorlet{tamkkoodinumero}{black!50}
\fi

% ---------------------------------------------------------------------------
% Täytettävät kohdat: \tayta{ohjeteksti}
% Tulostuu punaisena hakasulkeissa ja antaa käännösvaroituksen rivinumeron
% kanssa. Optiolla valmis jokainen jäljellä oleva kohta on virhe.
% ---------------------------------------------------------------------------
\iftamk@tumma
  \definecolor{tamktayta}{HTML}{FF6B6B}
\else
  \definecolor{tamktayta}{HTML}{D00000}
\fi
\newcount\tamk@taytamaara
\DeclareRobustCommand\tayta[1]{%
  \global\advance\tamk@taytamaara\@ne
  \iftamk@valmis
    \ClassError{tamk-raportti-2024}{Täyttämätön kohta: #1}%
      {Korvaa \protect\tayta{...} omalla tekstilläsi.}%
  \else
    \ClassWarning{tamk-raportti-2024}{Täyttämätön kohta: #1}%
  \fi
  {\color{tamktayta}[#1]}}
\AtEndDocument{%
  \ifnum\tamk@taytamaara>\z@
    \ClassWarningNoLine{tamk-raportti-2024}%
      {PDF:ssä on \the\tamk@taytamaara\space täyttämätöntä \protect\tayta-kohtaa}%
  \fi}

\RequirePackage{graphicx}
\graphicspath{{kuvat/}}

% Tummat kuvaversiot: optiolla tumma \includegraphics{kaavio} käyttää
% tiedostoa kaavio-tumma (.pdf, .png, .jpg, ...), jos sellainen on olemassa.
% Muuten käytetään alkuperäistä kuvaa.
\newif\iftamk@loytyi  % ehdon ulkopuolella, jotta ohitettu haara pysyy tasapainossa
\iftamk@tumma
  \newcommand\tamk@tummaversio[1]{%
    \gdef\tamk@kuva{#1}%
    \begingroup
      \filename@parse{#1}%
      \ifx\Ginput@path\@undefined\else\let\input@path\Ginput@path\fi
      \edef\tamk@pohja{\filename@area\filename@base-tumma}%
      \global\tamk@loytyifalse
      \ifx\filename@ext\relax
        \@for\tamk@e:=\Gin@extensions\do{%
          \iftamk@loytyi\else
            \IfFileExists{\tamk@pohja\tamk@e}%
              {\xdef\tamk@kuva{\tamk@pohja\tamk@e}\global\tamk@loytyitrue}{}%
          \fi}%
      \else
        \IfFileExists{\tamk@pohja.\filename@ext}%
          {\xdef\tamk@kuva{\tamk@pohja.\filename@ext}}{}%
      \fi
    \endgroup}
  \NewCommandCopy\tamk@includegraphics\includegraphics
  \RenewDocumentCommand\includegraphics{s O{} m}{%
    \tamk@tummaversio{#3}%
    \IfBooleanTF{#1}%
      {\tamk@includegraphics*[#2]{\tamk@kuva}}%
      {\tamk@includegraphics[#2]{\tamk@kuva}}}
\fi
\RequirePackage{eso-pic}
\RequirePackage{pict2e}
\RequirePackage{refcount}
\setrefcountdefault{0}
\RequirePackage{lastpage}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{ragged2e}

% ---------------------------------------------------------------------------
% Metatiedot
% ---------------------------------------------------------------------------
\def\tamk@otsikko{\tayta{Raportin nimi}}
\let\tamk@alaotsikko\@empty
\let\tamk@tekijat\@empty
\def\tamk@tutkintoohjelma{\tayta{Tutkinto-ohjelman nimi}}
\let\tamk@suuntautuminen\@empty
\let\tamk@asiasanat\@empty
\edef\tamk@kk{\the\month}
\edef\tamk@vuosi{\the\year}

\newcommand\otsikko[1]{\gdef\tamk@otsikko{#1}}
\newcommand\alaotsikko[1]{\gdef\tamk@alaotsikko{#1}}
\let\tamk@tekijatpdf\@empty
\newcommand\tekija[2]{%
  \g@addto@macro\tamk@tekijat{\do{#1}{#2}}%
  \ifx\tamk@tekijatpdf\@empty
    \gdef\tamk@tekijatpdf{#1 #2}%
  \else
    \g@addto@macro\tamk@tekijatpdf{, #1 #2}%
  \fi}
\newcommand\tutkintoohjelma[1]{\gdef\tamk@tutkintoohjelma{#1}}
\newcommand\suuntautuminen[1]{\gdef\tamk@suuntautuminen{#1}}
\newcommand\pvm[2]{\gdef\tamk@kk{#1}\gdef\tamk@vuosi{#2}}

% Kansilehden tiedot: \tyyppi{Harjoitustyö}, \opintojakso{Nimi}{KOODI}
\def\tamk@tyyppi{Raportti}
\def\tamk@opintojakso{\tayta{Opintojakson nimi}}
\newcommand\tyyppi[1]{\gdef\tamk@tyyppi{#1}}
\newcommand\opintojakso[2]{%
  \ifx\relax#2\relax\gdef\tamk@opintojakso{#1}%
  \else\gdef\tamk@opintojakso{#1 (#2)}\fi}

\newcommand\tamk@kuukausi{\ifcase\tamk@kk\or
  Tammikuu\or Helmikuu\or Maaliskuu\or Huhtikuu\or Toukokuu\or Kesäkuu\or
  Heinäkuu\or Elokuu\or Syyskuu\or Lokakuu\or Marraskuu\or Joulukuu\fi}

% Tekijät allekkain (kansilehti)
\newcommand\tamk@tekijatallekkain{%
  \begingroup\def\do##1##2{##1 ##2\par}\tamk@tekijat\endgroup}

% Liitteiden sivut kirjataan aux-tiedostoon: \tamk@liitesivu{liite}{sivu}
\newcommand\tamk@liitesivu[2]{%
  \ifcsname tamk@lmin@#1\endcsname\else\global\@namedef{tamk@lmin@#1}{#2}\fi
  \global\@namedef{tamk@lmax@#1}{#2}}

% ---------------------------------------------------------------------------
% Ylä- ja alatunnisteet
% ---------------------------------------------------------------------------
\RequirePackage{fancyhdr}
\fancypagestyle{tamk}{%
  \fancyhf{}%
  \fancyhead[R]{\thepage}%
  \renewcommand\headrulewidth{\z@}%
  \renewcommand\footrulewidth{\z@}}
\fancypagestyle{plain}{\pagestyle{tamk}}
% Liitesivut: sivunumero, monisivuisessa liitteessä alle "1 (3)"
% ja oikeaan alareunaan "(jatkuu)" (opas B).
\fancypagestyle{tamkliite}{%
  \pagestyle{tamk}%
  \fancyhead[R]{\tamk@kirjaaliitesivu\thepage\tamk@liitesivunro}%
  \fancyfoot[R]{\tamk@jatkuu}}

\newcommand\tamk@kirjaaliitesivu{%
  \ifnum\c@chapter>\z@
    \protected@write\@auxout{}{\string\tamk@liitesivu{\the\c@chapter}{\the\c@page}}%
  \fi}
\newcommand\tamk@liiteonmonisivuinen[2]{% #1 tosi, #2 epätosi
  \ifcsname tamk@lmax@\the\c@chapter\endcsname
    \ifnum\csname tamk@lmax@\the\c@chapter\endcsname>\csname tamk@lmin@\the\c@chapter\endcsname\relax
      #1\else #2\fi
  \else #2\fi}
\newcommand\tamk@liitesivunro{%
  \tamk@liiteonmonisivuinen{%
    \makebox[\z@][r]{\raisebox{-\tamk@yksirivi}[\z@][\z@]{%
      \the\numexpr\c@page-\csname tamk@lmin@\the\c@chapter\endcsname+1\relax\
      (\the\numexpr\csname tamk@lmax@\the\c@chapter\endcsname
        -\csname tamk@lmin@\the\c@chapter\endcsname+1\relax)}}}{}}
\newcommand\tamk@jatkuu{%
  \tamk@liiteonmonisivuinen{%
    \ifnum\c@page<\csname tamk@lmax@\the\c@chapter\endcsname\relax(jatkuu)\fi}{}}

\pagestyle{tamk}

% ---------------------------------------------------------------------------
% Otsikot
% Luku (\chapter): lihavoitu, ISOIN KIRJAIMIN, alkaa uudelta sivulta.
% Alaluvut (\section, \subsection): lihavoitu. Väli edellisestä tekstistä
% kaksi tyhjää riviä, otsikon jälkeen yksi (Word-pohjan mitat).
% \paragraph: lihavoitu kappaleotsikko, teksti alkaa heti seuraavalta riviltä.
% ---------------------------------------------------------------------------
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}

\newif\iftamk@liitteet
\newif\iftamk@ekaliite
\newcommand\liitename{Liite}
\newcommand\liitteetname{Liitteet}

% Yleinen sivun yläreunan otsikko (SISÄLLYS, LÄHTEET, ...).
% #1 teksti, #2 lisäväli otsikon jälkeen.
\newcommand\tamk@sivuotsikko[2]{%
  {\parskip\z@\normalfont\bfseries\noindent\MakeUppercase{#1}\par}%
  \nobreak\vskip#2\relax}

\newcommand\tamk@lukuotsikko[2]{%
  {\parskip\z@\normalfont\bfseries\raggedright\hyphenpenalty\@M
   \noindent
   \ifx\relax#1\relax\else\hangindent0.64cm\hangafter\@ne\makebox[0.64cm][l]{#1}\fi
   \MakeUppercase{#2}\par}%
  \nobreak\vskip\tamk@rivi}

\newcommand\tamk@liiteotsikko[1]{%
  {\parskip\z@\normalfont\raggedright\noindent\liitename\ \thechapter. #1\par}%
  \nobreak\vskip-8.4pt\relax}

\newcommand\tamk@liitteetotsikko{%
  \phantomsection
  \addcontentsline{toc}{chapter}{\liitteetname}%
  \tamk@sivuotsikko{\liitteetname}{24.3pt}}

\renewcommand\chapter{%
  \clearpage
  \global\@topnum\z@
  \@afterindentfalse
  \secdef\@chapter\@schapter}
\def\@chapter[#1]#2{%
  \iftamk@liitteet
    \iftamk@ekaliite
      \tamk@liitteetotsikko
      \global\tamk@ekaliitefalse
    \fi
    \refstepcounter{chapter}%
    \addcontentsline{toc}{section}{\liitename\ \thechapter. #1}%
    \chaptermark{#1}%
    \tamk@liiteotsikko{#2}%
  \else
    \refstepcounter{chapter}%
    \addcontentsline{toc}{chapter}{\protect\numberline{\thechapter}#1}%
    \chaptermark{#1}%
    \tamk@lukuotsikko{\thechapter}{#2}%
  \fi
  \@afterheading}
\def\@schapter#1{%
  \tamk@lukuotsikko{}{#1}%
  \@afterheading}

\renewcommand\section{\@startsection{section}{1}{\z@}%
  {\tamk@rivi}{1sp}{\normalfont\bfseries\raggedright\hyphenpenalty\@M}}
\renewcommand\subsection{\@startsection{subsection}{2}{\z@}%
  {\tamk@rivi}{1sp}{\normalfont\bfseries\raggedright\hyphenpenalty\@M}}
\def\tamk@numero@section{\makebox[0.99cm][l]{\thesection}}
\def\tamk@numero@subsection{\makebox[1.27cm][l]{\thesubsection}}
\renewcommand\@seccntformat[1]{%
  \ifcsname tamk@numero@#1\endcsname\csname tamk@numero@#1\endcsname
  \else\csname the#1\endcsname\quad\fi}

\RenewDocumentCommand\paragraph{s o m}{%
  \par
  {\noindent\normalfont\bfseries\raggedright #3\par}%
  \nobreak\vskip-\parskip
  \@afterheading}

% Juokseva numerointi koko työn läpi
\counterwithout{figure}{chapter}
\counterwithout{table}{chapter}
\counterwithout{equation}{chapter}

% ---------------------------------------------------------------------------
% Kansilehti (taustakuva ja tekstien paikat Word-pohjan mukaan).
% tamk-kansi.pdf on läpinäkyvä ja väritön: sivu 1 logo, sivu 2 taustatunnus.
% Värit tulevat väreistä tamkviola ja tamkkansitunnus.
% ---------------------------------------------------------------------------
\newcommand\tamk@kansikuva[2]{% #1 sivu, #2 väri
  {\color{#2}\includegraphics[page=#1,width=\paperwidth,height=\paperheight]%
    {tamk-kansi.pdf}}}
\newcommand\kansilehti{%
  \clearpage
  \thispagestyle{empty}%
  \AddToShipoutPictureBG*{\AtPageLowerLeft{%
    \tamk@kansikuva{2}{tamkkansitunnus}}\AtPageLowerLeft{%
    \tamk@kansikuva{1}{tamkviola}}}%
  \AddToShipoutPictureFG*{\AtPageUpperLeft{%
    \put(\LenToUnit{3cm},\LenToUnit{-477.8pt}){\tamk@kansiotsikot}%
    \put(\LenToUnit{3cm},\LenToUnit{-651.8pt}){\tamk@kansialaosa}}}%
  \iftamk@valmis\else  % punainen ilmoitus, kunnes työ on merkitty valmiiksi
    \AddToShipoutPictureFG*{\AtPageUpperLeft{%
      \put(\LenToUnit{3cm},\LenToUnit{-300pt}){\tamk@luonnosilmoitus}}}%
  \fi
  \null
  \clearpage}

% Kansilehden punainen ilmoitus ilman optiota valmis
\newcommand\tamk@luonnosilmoitus{%
  \begingroup
    \color{tamktayta}\setlength\fboxsep{8pt}\setlength\fboxrule{1.5pt}%
    \fcolorbox{tamktayta}{tamkpohja}{% pohja peittää taustatunnuksen
\parbox[t]{14cm}{\parindent\z@\parskip\z@\raggedright\setstretch{1.2}%
      \fontsize{12}{16}\selectfont
      \iftamk@tumma
        {\bfseries PDF on oletuksena tumma.}\par
        Palautatko tummana? Lisää optio \texttt{valmis}, niin tämä teksti
        poistuu.\par
        Palautatko vaaleana? Poista optio \texttt{tumma} tiedoston
        \texttt{\jobname.tex} \texttt{\string\documentclass}-riviltä.\par
      \else
        {\bfseries Luonnos: työtä ei ole merkitty valmiiksi.}\par
        Lisää optio \texttt{valmis} tiedoston \texttt{\jobname.tex}
        \texttt{\string\documentclass}-riville, niin tämä teksti poistuu.\par
      \fi}}%
  \endgroup}

\newcommand\tamk@kansiotsikot{%
  \vtop{\hsize=14cm\parindent\z@\parskip\z@\raggedright\setstretch{1}%
    \color{tamkviola}%
    \fontsize{26}{34.4}\bfseries\selectfont\tamk@otsikko\par
    \ifx\tamk@alaotsikko\@empty\else
      \fontsize{16}{25.7}\mdseries\selectfont\tamk@alaotsikko\par
    \fi
    \color{tamkteksti}%
    \fontsize{14}{24.15}\mdseries\selectfont
    \vskip\dimexpr60.5pt-24.15pt\relax
    \tamk@tekijatallekkain}}

\newcommand\tamk@kansialaosa{%
  \vtop{\hsize=15cm\parindent\z@\parskip\z@\raggedright\setstretch{1}%
    \color{tamkteksti}\normalsize
    \iftamk@opinnaytetyo
      OPINNÄYTETYÖ\par
    \else
      \MakeUppercase{\tamk@tyyppi}\par
      \tamk@opintojakso\par
    \fi
    \tamk@kuukausi\ \tamk@vuosi\par
    \vskip\tamk@yksirivi
    \tamk@tutkintoohjelma\par
    \ifx\tamk@suuntautuminen\@empty\else Suuntautuminen: \tamk@suuntautuminen\par\fi}}

% ---------------------------------------------------------------------------
% OPINNÄYTETYÖ (optio opinnaytetyo): tiivistelmä, abstract, asiasanat ja
% englanninkieliset tiedot ladataan tiedostosta tamk-opinnaytetyo.clo.
% Ilman optiota niiden käyttö on virhe.
% ---------------------------------------------------------------------------
\newcommand\tamk@vainopinnaytetyo[1]{%
  \ClassError{tamk-raportti-2024}{#1 vaatii option opinnaytetyo}%
    {Käytä \protect\documentclass[opinnaytetyo]{tamk-raportti-2024} tai poista #1.}}
\iftamk@opinnaytetyo
  \input{tamk-opinnaytetyo.clo}
\else
  \newcommand\asiasanat[1]{\tamk@vainopinnaytetyo{\string\asiasanat}}
  \newcommand\keywords[1]{\tamk@vainopinnaytetyo{\string\keywords}}
  \newcommand\englanninotsikko[1]{\tamk@vainopinnaytetyo{\string\englanninotsikko}}
  \newcommand\englanninalaotsikko[1]{\tamk@vainopinnaytetyo{\string\englanninalaotsikko}}
  \newcommand\degreeprogramme[1]{\tamk@vainopinnaytetyo{\string\degreeprogramme}}
  \newcommand\programmeoption[1]{\tamk@vainopinnaytetyo{\string\programmeoption}}
  \NewDocumentEnvironment{tiivistelma}{}{\tamk@vainopinnaytetyo{tiivistelma}}{}
  \RenewDocumentEnvironment{abstract}{}{\tamk@vainopinnaytetyo{abstract}}{}
\fi

% ---------------------------------------------------------------------------
% TEKOÄLYN KÄYTTÖ
%   \begin{tekoaly}{kyllä}  tai  \begin{tekoaly}{ei}
%     \sovellukset{...} \kayttotarkoitus{...} \osiot{...}
%   \end{tekoaly}
% Opinnäytetyössä tekstit ovat Word-pohjan mukaiset ("opinnäytteessä"),
% muissa raporteissa yleiset ("työssä").
% ---------------------------------------------------------------------------
\iftamk@opinnaytetyo
  \def\tamk@ai@otsikko{Tekoälyn käyttö opinnäytteessä}
  \def\tamk@ai@johdanto{Opinnäytteessäni on käytetty tekoälysovelluksia:}
  \def\tamk@ai@ohjesovellukset{Listaa tähän kaikki tekoälysovellukset ja niiden
    versiot, joita olet käyttänyt opinnäytetyöprosessin aikana.}
  \def\tamk@ai@ohjetarkoitus{Kuvaa tähän yksityiskohtaisesti, mihin tarkoitukseen ja
    miten tekoälyä on sovellettu opinnäytteeseen opinnäytetyöprosessin aikana.}
  \def\tamk@ai@ohjeosiot{Luettele tähän kaikki opinnäytteen vaiheet ja osiot, joissa
    tekoälyä on opinnäytetyöprosessin aikana käytetty.}
  \def\tamk@ai@ilmoitus{Ilmoitukseni mukaan olen käyttänyt opinnäytteessäni
    opinnäytetyöprosessin aikana seuraavia tekoälysovelluksia:}
  \def\tamk@ai@vastuu{Olen tietoinen siitä, että olen täysin vastuussa koko
    opinnäytteeni sisällöstä, mukaan lukien osat, joissa on hyödynnetty
    tekoälyä, ja hyväksyn vastuun mahdollisista eettisten ohjeiden rikkomuksista.}
\else
  \def\tamk@ai@otsikko{Tekoälyn käyttö}
  \def\tamk@ai@johdanto{Työssäni on käytetty tekoälysovelluksia:}
  \def\tamk@ai@ohjesovellukset{Listaa tähän kaikki tekoälysovellukset ja niiden
    versiot, joita olet käyttänyt työn aikana.}
  \def\tamk@ai@ohjetarkoitus{Kuvaa tähän yksityiskohtaisesti, mihin tarkoitukseen ja
    miten tekoälyä on sovellettu työssä.}
  \def\tamk@ai@ohjeosiot{Luettele tähän kaikki työn vaiheet ja osiot, joissa
    tekoälyä on käytetty.}
  \def\tamk@ai@ilmoitus{Ilmoitukseni mukaan olen käyttänyt työssäni seuraavia
    tekoälysovelluksia:}
  \def\tamk@ai@vastuu{Olen tietoinen siitä, että olen täysin vastuussa koko
    työni sisällöstä, mukaan lukien osat, joissa on hyödynnetty tekoälyä, ja
    hyväksyn vastuun mahdollisista eettisten ohjeiden rikkomuksista.}
\fi

\newcommand\tamk@ruutu[1]{% #1 = x jos rastitettu
  \begingroup\setlength\unitlength{1pt}\linethickness{0.5pt}%
  \raisebox{-0.5pt}{\begin{picture}(8,8)
    \put(0,0){\framebox(8,8){}}
    \if x#1\put(0,0){\line(1,1){8}}\put(0,8){\line(1,-1){8}}\fi
  \end{picture}}\endgroup}

\newcommand\tamk@ai@kaytetty{}
\NewDocumentEnvironment{tekoaly}{m}{%
  \clearpage
  \def\tamk@ai@kaytetty{#1}%
  \edef\tamk@ai@sovellukset{\noexpand\tayta{\unexpanded\expandafter{\tamk@ai@ohjesovellukset}}}%
  \edef\tamk@ai@tarkoitus{\noexpand\tayta{\unexpanded\expandafter{\tamk@ai@ohjetarkoitus}}}%
  \edef\tamk@ai@osiot{\noexpand\tayta{\unexpanded\expandafter{\tamk@ai@ohjeosiot}}}%
  \def\sovellukset##1{\def\tamk@ai@sovellukset{##1}}%
  \def\kayttotarkoitus##1{\def\tamk@ai@tarkoitus{##1}}%
  \def\osiot##1{\def\tamk@ai@osiot{##1}}%
  \ignorespaces}
  {\tamk@tekoalysivu\clearpage}

\newcommand\tamk@tekoalysivu{%
  \begingroup
  \raggedright
  \tamk@sivuotsikko{\tamk@ai@otsikko}{2.6pt}%
  \tamk@ai@johdanto\par
  \def\tamk@kylla{kyllä}\def\tamk@kyllaa{kylla}\def\tamk@ei{ei}%
  \edef\tamk@vastaus{\tamk@ai@kaytetty}%
  {\parskip\z@\leftskip1.31cm
   \makebox[0.6cm][l]{\tamk@ruutu{\ifx\tamk@vastaus\tamk@ei x\fi}}Ei\par
   \vskip2.3pt
   \makebox[0.6cm][l]{\tamk@ruutu{\ifx\tamk@vastaus\tamk@kylla x\fi
                                  \ifx\tamk@vastaus\tamk@kyllaa x\fi}}Kyllä\par}%
  \ifx\tamk@vastaus\tamk@ei\else
    \vskip11.6pt
    \tamk@ai@ilmoitus\par
    \vskip\tamk@rivi
    Tekoälysovellusten nimet ja versiot: \tamk@ai@sovellukset\par
    \vskip\tamk@rivi
    Käyttötarkoitus: \tamk@ai@tarkoitus\par
    \vskip\tamk@rivi
    Osiot, joissa tekoälyä on käytetty: \tamk@ai@osiot\par
  \fi
  \vfill
  \hrule\@width\tamk@viivanpituus\@height0.6pt\relax
  \prevdepth\z@\parskip\z@\vskip4.9pt
  \tamk@ai@vastuu\par
  \vskip 2\tamk@rivi
  \endgroup}

% ---------------------------------------------------------------------------
% SISÄLLYS
% ---------------------------------------------------------------------------
\RequirePackage{titletoc}
% titletoc määrittelee osittaisia sisällysluetteloita varten komennon \printlist,
% joka peittäisi biblatexin samannimisen komennon. Osittaisia ei käytetä.
\let\printlist\@undefined
\let\ttl@printlist\@undefined
% Pistejohde ulottuu sivunumeroon asti kuten Wordissa
\newcommand\tamk@pisteet{\titlerule*[3.3pt]{.}\nobreak\thecontentspage}
\titlecontents{chapter}[0.6cm]{}
  {\contentslabel{0.6cm}\MakeUppercase}{\hspace*{-0.6cm}\MakeUppercase}
  {\tamk@pisteet}[\addvspace{5pt}]
\titlecontents{section}[1.4cm]{}
  {\contentslabel{0.8cm}}{\hspace*{-0.8cm}}
  {\tamk@pisteet}[\addvspace{5pt}]
\titlecontents{subsection}[2.6cm]{}
  {\contentslabel{1.2cm}}{\hspace*{-1.2cm}}
  {\tamk@pisteet}[\addvspace{5pt}]
\contentsmargin{0.8cm}

\newcommand\sisallysluettelo{%
  \clearpage
  \begingroup
  \setstretch{1}\parskip\z@
  \hsize=\dimexpr\textwidth-1.05cm\relax\linewidth\hsize
  \tamk@sivuotsikko{Sisällys}{36.2pt}%
  \@starttoc{toc}%
  \par\endgroup
  \clearpage}
\renewcommand\tableofcontents{\sisallysluettelo}

% ---------------------------------------------------------------------------
% ERITYISSANASTO / LYHENTEET JA TERMIT
%   \begin{lyhenteet}{Erityissanasto}  \item[TAMK] Tampereen ...  \end{lyhenteet}
% ---------------------------------------------------------------------------
\newcommand\tamk@lyhennenimi[1]{#1\hfil}
\NewDocumentEnvironment{lyhenteet}{m}{%
  \clearpage
  \tamk@sivuotsikko{#1}{42.3pt}%
  \begin{list}{}{%
    \setlength\leftmargin{4.6cm}\setlength\labelwidth{4.6cm}%
    \setlength\labelsep\z@\setlength\itemindent\z@
    \setlength\topsep\z@\setlength\partopsep\z@
    \setlength\itemsep\z@\setlength\parsep\z@
    \let\makelabel\tamk@lyhennenimi}}
  {\end{list}}

% ---------------------------------------------------------------------------
% LÄHTEET
% ---------------------------------------------------------------------------
\newcommand\lahdeluettelo{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{Lähteet}%
  \tamk@sivuotsikko{Lähteet}{31.2pt}%
  \begingroup
  \setstretch{1}\RaggedRight
  \begin{refcontext}[sorting=nyt]
    \printbibliography[heading=none]
  \end{refcontext}
  \endgroup}

% ---------------------------------------------------------------------------
% LIITTEET: \appendix, sen jälkeen jokainen liite omana \chapter{...}
% ---------------------------------------------------------------------------
\renewcommand\appendix{%
  \clearpage
  \global\tamk@liitteettrue
  \global\tamk@ekaliitetrue
  \setcounter{chapter}{0}%
  \gdef\thechapter{\arabic{chapter}}%
  \pagestyle{tamkliite}}

% ---------------------------------------------------------------------------
% Kuvatekstit ja kelluvat ympäristöt
%   table  -> TAULUKKO 1. Otsikko.  (otsikko yläpuolelle)
%   kuva   -> KUVA 1. Otsikko.      (valokuvat, kuvankaappaukset)
%   kuvio  -> KUVIO 1. Otsikko.     (kaaviot, kuvaajat; sama kuin figure)
%   koodi  -> KOODI 1. Otsikko.     (ohjelmakoodi)
% Otsikon loppupiste lisätään automaattisesti.
% ---------------------------------------------------------------------------
\RequirePackage{caption}
\captionsetup{font={normalsize,stretch=1},labelfont=up,textfont=up,
  labelsep=period,textformat=period,justification=justified,
  singlelinecheck=false,skip=10pt}
\captionsetup[table]{position=top}
\RequirePackage{newfloat}
\DeclareFloatingEnvironment[fileext=lokv,listname={Kuvat},name=KUVA,
  placement=htbp,within=none]{kuva}
\DeclareFloatingEnvironment[fileext=lokd,listname={Koodit},name=KOODI,
  placement=htbp,within=none]{koodi}
\NewDocumentEnvironment{kuvio}{O{htbp}}{\begin{figure}[#1]}{\end{figure}}
\def\fps@figure{htbp}
\def\fps@table{htbp}
\setlength\intextsep{\tamk@rivi}
\setlength\textfloatsep{\tamk@rivi}
\setlength\floatsep{\tamk@rivi}
% Kelluvat mieluummin tekstin joukkoon; pelkät kelluvat sivut alkavat ylhäältä
\renewcommand\topfraction{0.85}
\renewcommand\bottomfraction{0.6}
\renewcommand\textfraction{0.1}
\renewcommand\floatpagefraction{0.75}
\setcounter{topnumber}{3}
\setcounter{totalnumber}{4}
\setlength\@fptop{\z@}
\setlength\@fpsep{\tamk@rivi}
\setlength\@fpbot{\z@ \@plus 1fil}
% setspace tekee kelluvista rivivälin 1; Wordin taulukoissa rivin korkeus
% vastaa riviväliä 1,5
\AddToHook{env/table/begin}{\renewcommand\arraystretch{1.5}\sisetup{mode=text}}

\addto\captionsfinnish{%
  \def\tablename{TAULUKKO}%
  \def\figurename{KUVIO}%
  \def\contentsname{SISÄLLYS}%
  \def\bibname{LÄHTEET}%
  \def\appendixname{Liite}}

% ---------------------------------------------------------------------------
% Luettelot: viiva, ei tyhjää riviä johdantolauseen ja luettelon välissä
% ---------------------------------------------------------------------------
\RequirePackage{enumitem}
% LaTeX lisää ennen ensimmäistä kohtaa ulomman \parskipin; se perutaan.
\newlength\tamk@listaparskip
\AddToHook{env/itemize/before}{\setlength\tamk@listaparskip{\parskip}}
\AddToHook{env/enumerate/before}{\setlength\tamk@listaparskip{\parskip}}
\AddToHook{env/description/before}{\setlength\tamk@listaparskip{\parskip}}
\setlist{topsep=\z@,partopsep=\z@,parsep=\z@,itemsep=\z@,
  before=\vspace{-\tamk@listaparskip}}
\setlist[itemize]{label=\textendash,leftmargin=0.63cm,labelindent=\z@,labelsep=*}
\setlist[itemize,2]{label=\textendash,leftmargin=0.63cm}
\setlist[enumerate]{label=\arabic*.,leftmargin=0.63cm,labelindent=\z@,labelsep=*}

% ---------------------------------------------------------------------------
% Pitkä lainaus (yli 3 riviä): sisennys 2,3 cm, riviväli 1, ei lainausmerkkejä
% ---------------------------------------------------------------------------
\renewenvironment{quote}{%
  \par
  \begingroup
  \setstretch{1}\setlength\parskip{\tamk@yksirivi}%
  \leftskip2.3cm\rightskip\z@
  \vskip\dimexpr\tamk@rivi-\tamk@yksirivi\relax}
  {\par\endgroup}
\let\quotation\quote
\let\endquotation\endquote

% ---------------------------------------------------------------------------
% Numerot ja yksiköt (siunitx). Lähteessä aina desimaalipiste:
% \num{2.5} -> 2,5   \qty{22.5}{\volt} -> 22,5 V
% ---------------------------------------------------------------------------
\RequirePackage{siunitx}
\sisetup{
  mode=match,
  output-decimal-marker={,},
  group-separator={\,},
  exponent-product=\cdot,
  list-pair-separator={ ja },
  list-final-separator={ ja },
  range-phrase={--},
  range-units=single}
\iftamk@desimaalipiste\sisetup{output-decimal-marker={.}}\fi

% Pystyt d, e ja i kaavoissa (opas G)
\newcommand\dd{\mathop{}\!\mathrm{d}}
\newcommand\ee{\mathrm{e}}
\newcommand\ii{\mathrm{i}}

% ---------------------------------------------------------------------------
% Ohjelmakoodi (listings)
% ---------------------------------------------------------------------------
\RequirePackage{listings}
\lstdefinelanguage{JavaScript}{
  morekeywords={async,await,break,case,catch,class,const,continue,default,
    delete,do,else,export,extends,false,finally,for,function,if,import,in,
    instanceof,let,new,null,return,super,switch,this,throw,true,try,typeof,
    undefined,var,void,while,yield},
  sensitive=true,
  morecomment=[l]{//},morecomment=[s]{/*}{*/},
  morestring=[b]",morestring=[b]',morestring=[b]`}
\lstdefinestyle{tamk}{
  basicstyle=\ttfamily\small\setstretch{1},
  backgroundcolor=\color{tamkkoodi},
  keywordstyle=\bfseries\color{tamkviola},
  commentstyle=\itshape\color{tamkkoodiharmaa},
  stringstyle=\color{tamkkoodijono},
  numbers=left,numberstyle=\scriptsize\color{tamkkoodinumero},numbersep=8pt,
  xleftmargin=2.2em,framexleftmargin=2.2em,
  frame=tb,framerule=\z@,framesep=4pt,
  aboveskip=\z@,belowskip=\z@,
  columns=fixed,basewidth=0.55em,keepspaces=true,
  breaklines=true,showstringspaces=false,tabsize=4,upquote=true,
  extendedchars=true,inputpath=koodit}
\lstset{style=tamk}
\lst@AddToHook{TextStyle}{\def\lst@basicstyle{\ttfamily}}

% ---------------------------------------------------------------------------
% Lähdeviitteet: oma TAMK-tyyli (tamk.bbx, tamk.cbx)
% ---------------------------------------------------------------------------
\RequirePackage[autostyle]{csquotes}
\RequirePackage[backend=biber,style=tamk]{biblatex}
\RequirePackage{xurl}

% ---------------------------------------------------------------------------
% PDF: linkit ja metatiedot
% ---------------------------------------------------------------------------
\RequirePackage[hidelinks,bookmarksnumbered,pdfdisplaydoctitle,unicode]{hyperref}
\pdfstringdefDisableCommands{\def\tayta#1{[#1]}}
\AtBeginDocument{%
  \hypersetup{
    pdftitle={\tamk@otsikko},
    pdfauthor={\tamk@tekijatpdf},
    pdfsubject={\iftamk@opinnaytetyo Opinnäytetyö\else
      \tamk@tyyppi, \tamk@opintojakso\fi, Tampereen ammattikorkeakoulu},
    pdfkeywords={\tamk@asiasanat}}}

\endinput
