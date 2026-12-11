% ---------------------------------------------------------------------
% 7th Photomechanics Conference, 5th IDICs Conference
% ---------------------------------------------------------------------
% 19-22 october 2020, Nantes, France
% ---------------------------------------------------------------------
\def\fileversion{1.00}
\def\filedate{2010/05/21}
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{PM2018}[\filedate\space v\fileversion\space-PM 2018]
\LoadClass[11pt]{article}

\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{amsmath,amsfonts,amssymb,bm}
\RequirePackage{pslatex}
\RequirePackage{graphicx,color}
\RequirePackage[a4paper,body={16cm,26cm}]{geometry}
\RequirePackage{hyperref}


\renewcommand{\boldsymbol}[1]{\bm{#1}}
\definecolor{PMcolor}{rgb}{1,1,1}
\bibliographystyle{unsrt}
\newcommand{\address}[1]{\def\@address{#1}}
\renewcommand{\@maketitle}{%
\newsavebox{\foo}
\savebox{\foo}{%
\begin{minipage}[t]{10cm}%
\Large\bfseries\@title
\par\vspace{1em}\normalfont\normalsize\noindent\@author
\par\vspace{1.5em}\scriptsize%
\par\vspace{1.5em}\scriptsize%
\noindent\begin{tabular}[t]{@{}l}%
\@address
\end{tabular}
\end{minipage}}
\par\vspace{-1.5em}\hfill
\textcolor{black}{%
\begin{minipage}{10cm}%
\begin{flushright}
\includegraphics[width=1\linewidth]{logo_PM_IDICs}
\end{flushright}
\end{minipage}}

\vspace{1em}

\par\vspace{1em}\noindent\usebox{\foo}
\par\vspace{0.5em}\noindent\rule{\linewidth}{1pt}}

\renewenvironment{thebibliography}[1]
     {\section*{\large\refname}%
      \small\@mkboth{\MakeUppercase\refname}{\MakeUppercase\refname}%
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
\setlength{\parskip}{0ex}

\renewenvironment{abstract}%
  {\par{\noindent\textbf{\abstractname} --- }}
  {\par\vspace{.3\baselineskip}\hrule}
\makeatother
\newcommand{\keywords}{\par\vspace{.01\baselineskip}\noindent\textbf{Keywords} --- }

% Definition Commande
\newcommand{\vect}[1]{\underline{#1}}  
\newcommand{\tens}[1]{\underline {\underline {#1}}}  
\def\div{\mathop{\rm div}\nolimits}
