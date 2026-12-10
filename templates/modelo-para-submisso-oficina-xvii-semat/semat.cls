\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{semat}

\LoadClass[11pt, a4paper, twoside]{article}
\setlength{\textwidth}{15cm}
\setlength{\textheight}{21.0cm}
\setlength{\topmargin}{0cm}
\setlength{\oddsidemargin}{0.65cm}
\setlength{\evensidemargin}{0.65cm}

\renewenvironment{abstract}
{\begin{list}{}{%
  \setlength{\rightmargin}{0.5cm}
  \setlength{\leftmargin}{0.5cm}
  \small} 
  \item[] }
{\end{list}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\ps@headreport}
{ \renewcommand{\@oddhead}
  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\
\begin{minipage}{1.5cm}
    \includegraphics[scale=.25]{logo_semat.png}
\end{minipage}
\hspace{2.3cm}
\begin{minipage}{10cm}
    \begin{center}
         {\bf \Large XVII Semana de Matemática da Uesc}\\
        \vspace{0.5em}
        {\normalsize 16 a 21 de setembro de 2024, Ilhéus/BA}\\
        {\normalsize Universidade Estadual de Santa Cruz}
    \end{center}
\end{minipage}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\vspace{.1cm}
     \rule{\textwidth}{0.6pt} 
  \renewcommand{\@oddfoot}{}
  \renewcommand{\@evenhead}{\@oddhead}
  \renewcommand{\@evenfoot}{\@oddfoot}
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\subtitle}[1]{%
  \gdef\@subtitle{#1}
}

\newcommand\criartitulo{\par
  \begingroup
    \renewcommand\thefootnote{\@arabic\c@footnote}%
    \def\@makefnmark{\rlap{\@textsuperscript{\normalfont\@thefnmark}}}%
    \long\def\@makefntext##1{\parindent 0em\noindent
            \hb@xt@1.8em{%
                \hss\@textsuperscript{\normalfont\@thefnmark}}##1}%
      
    \newpage
    \global\@topnum\z@   % Prevents figures from going at top of page.
    \@criartitulo

    \thispagestyle{headreport}\@thanks
  \endgroup
  \global\let\thanks\relax
  \global\let\criartitulo\relax
  \global\let\@criartitulo\relax
  \global\let\@thanks\@empty
  \global\let\@subtitle\@empty  % Adicionei esta linha
  \global\let\@author\@empty
  \global\let\@date\@empty
  \global\let\@title\@empty
  \global\let\title\relax
  \global\let\subtitle\relax  % Adicionei esta linha
  \global\let\author\relax
  \global\let\date\relax
  \global\let\and\relax
}

\def\@criartitulo{%
  \newpage
  \null
  \vspace{-3em}%
  \begin{center}%
  \let \footnote \thanks
    {\LARGE \@title \par}%
    \vskip 1em%
    {\Large \@subtitle \par}% Adicionei esta linha
  \end{center}%
    \vskip 1.5em%
    {\normalsize
      \lineskip .5em%
      \begin{minipage}[b]{\textwidth}
        \@author
      \end{minipage}\par}%
    \vskip 1em%
    %{\large \@date}%
  \par
  \vskip 1em}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


\newcommand{\runningheads}{\markboth}
\pagestyle{empty}

\normalsize

\setcounter{page}{1}

\endinput

\newcommand{\subtitle}[1]{%
  \def\@subtitle{#1}
}

\renewcommand{\maketitle}{%
  \begin{center}
    {\LARGE \@title \par}
    \vskip 1em
    {\large \@subtitle \par}
    \vskip 1.5em
    {\large \@author \par}
    \vskip 1em
  \end{center}
  \vskip 1.5em
}