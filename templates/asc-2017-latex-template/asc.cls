%%
%% This is file `asc.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% asc.dtx  (with options: `class')
%%
%% Welcome to the ASC LaTeX package.
%%
%% For further details and support, read the Users Manual, asc.pdf.
%%
%% This software is released under the terms of the LaTeX Project Public
%% License.  Copyright (C) 2012 by Tim Hartman.
%%
\NeedsTeXFormat{LaTeX2e}[1999/12/01]
\ProvidesClass{asc}
   [2012/07/13 v0.1 ASC conference document class]

\newif\if@doublespacing
\newif\if@marginnotessize
\newif\if@pageno
\newif\if@asctitlepage
\newif\if@asctitlepagetoc
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\DeclareOption{doublespacing}{\@doublespacingtrue}
\DeclareOption{marginnotessize}{\@marginnotessizetrue}
\DeclareOption{pageno}{\@pagenotrue}
\DeclareOption{nopageno}{\@pagenofalse}
\DeclareOption{titlepage}{\@asctitlepagetrue}
\DeclareOption{notitlepage}{\@asctitlepagefalse}
\@asctitlepagetocfalse
\DeclareOption{toc}{\@asctitlepagetoctrue}
\ExecuteOptions{nopageno,titlepage}
\ProcessOptions
\LoadClass[12pt,letterpaper]{article}%
\RequirePackage{etoolbox}
\if@pageno\else
\RequirePackage{nopageno}
\fi
\if@marginnotessize
\RequirePackage[left=0.65in,right=2.23in,top=0.75in,bottom=0.93in,marginparwidth=1.8in]{geometry}
\else
\RequirePackage[left=1.32in,right=1.56in,top=0.75in,bottom=0.93in]{geometry}
\fi
\if@doublespacing
    \linespread{1.667}
\fi
\RequirePackage{times}
\RequirePackage{color}
\makeatletter
\def\note{\@ifnextchar[{\@with}{\@without}}
\def\@with[#1]#2{\PackageWarning{ASC}{note}\marginpar{\tiny \color{blue}#1} {\color{blue} #2}}
\def\@without#1{\note[]{#1}}
% \makeatother (keep @ as letter for rest of asc.cls)
\RequirePackage{calc}
\newlength{\ascabsskip}
\setlength{\ascabsskip}{2.75in-0.6in}
\renewenvironment{abstract}{\vspace*{\ascabsskip}\section*{Abstract}\addcontentsline{toc}{section}{Abstract}}{}
\RequirePackage{float}
\floatplacement{figure}{tb}%
\floatplacement{table}{tb}%
\renewcommand{\topfraction}{0.9}
\renewcommand{\bottomfraction}{0.8}
\renewcommand{\textfraction}{0.07}
\renewcommand{\floatpagefraction}{0.7}
\renewcommand{\dblfloatpagefraction}{0.7}
\setlength{\textfloatsep}{2.000\baselineskip}
\AtBeginDocument{
  \setlength{\parindent}{18pt}%
}
\RequirePackage{titlesec}
\titlespacing
  {name=\section} % command
  {0pt} % left
  {2\baselineskip} % before sep
  {\baselineskip} % after sep
  %{} % right sep
\titleformat
  {name=\section} % command
  [hang] % shape
  {\bfseries} % format
  {\thesection} % label
  {1em} %sep
  {\MakeUppercase} %before
  [] %after

\titlespacing
  {name=\subsection} % command
  {0pt} % left
  {\baselineskip} % before sep
  {\baselineskip} % after sep
  %{} % right sep
\titleformat
  {name=\subsection} % command
  [hang] % shape
  {\bfseries} % format
  {\thesubsection} % label
  {1em} %sep
  {} %before
  [] %after

\titlespacing
  {name=\subsubsection} % command
  {0pt} % left
  {\baselineskip} % before sep
  {\baselineskip} % after sep
  %{} % right sep
\titleformat
  {name=\subsubsection} % command
  [hang] % shape
  {} % format
  {\thesubsubsection} % label
  {1em} %sep
  {\MakeUppercase} %before
  [] %after
\renewenvironment{thebibliography}[1]
     {\section*{\refname}%
      \addcontentsline{toc}{section}{\refname}%
      \small
      \@mkboth{\MakeUppercase\refname}{\MakeUppercase\refname}%
      \list{\@biblabel{\@arabic\c@enumiv}}%
           {\settowidth\labelwidth{\@biblabel{#1}}%
            \leftmargin\labelwidth
            \advance\leftmargin\labelsep
            \@openbib@code
            \usecounter{enumiv}%
            \let\p@enumiv\@empty
            \renewcommand\theenumiv{\@arabic\c@enumiv}}%
      \sloppy
      \clubpenalty4000
      \@clubpenalty \clubpenalty
      \widowpenalty4000%
      \sfcode`\.\@m}
     {\def\@noitemerr
       {\@latex@warning{Empty `thebibliography' environment}}%
      \endlist}
\RequirePackage{caption}
\captionsetup[figure]{font={small}}
\DeclareCaptionFormat{caps}{{#1}{#2}\uppercase{#3}\par}
\captionsetup[table]{font={small},format={caps},name=TABLE}
\renewcommand*\thetable{\Roman{table}}
\if@asctitlepagetoc
  \def\@makeasctitletoc{\tableofcontents}
\else
  \def\@makeasctitletoc{}
\fi
\if@asctitlepage
  \renewcommand\maketitle{\begin{titlepage}%
  \let\footnotesize\small
  \let\footnoterule\relax
  \let \footnote \thanks
  \null\vfil
  \vskip 60\p@
  \begin{center}%
    {\LARGE \@title \par}%
    \vskip 3em%
    {\large
     \lineskip .75em%
      \begin{tabular}[t]{c}%
        \@author
      \end{tabular}\par}%
      \vskip 1.5em%
    {\large \@date \par}%       % Set date in \large size.
  \end{center}
  \@makeasctitletoc\vfill\par
  \@thanks
  \vfil\null
  \end{titlepage}%
  \setcounter{footnote}{0}%
  \global\let\thanks\relax
  \global\let\maketitle\relax
  \global\let\@thanks\@empty
  \global\let\@author\@empty
  \global\let\@date\@empty
  \global\let\@title\@empty
  \global\let\title\relax
  \global\let\author\relax
  \global\let\papern\relax%
  \global\let\date\relax
  \global\let\and\relax
}
\else
  \renewcommand\maketitle{%
  \global\let\thanks\relax%
  \global\let\maketitle\relax%
  \global\let\@maketitle\relax%
  \global\let\@thanks\@empty%
  \global\let\@author\@empty%
  \global\let\@date\@empty%
  \global\let\@title\@empty%
  \global\let\title\relax%
  \global\let\author\relax%
  \global\let\papern\relax%
  \global\let\date\relax%
  \global\let\and\relax%
}
\fi
\makeatother
\endinput
%%
%% End of file `asc.cls'.
