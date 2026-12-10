\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{enset}

\LoadClass[a4paper,12pt]{article}

\usepackage{graphicx}
\usepackage{fancyhdr}
\usepackage[top=2cm,left=2cm,right=2cm,bottom=3.2cm]{geometry}
\usepackage{amsthm}
\usepackage[affil-it]{authblk}
\usepackage{mathptmx}
\usepackage{cite}

\pagestyle{fancy}
\fancyhf{}
\setlength\headheight{46pt} 
\lhead{\includegraphics[width=1.0cm]{logo_enset.png}}
\rhead{VI Encontro Sanjoanense de Engenharia e Tecnologia \\
19 a 22 de agosto de 2019 - S\~ao Jo\~ao da Boa Vista - SP }
\rfoot{\thepage}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand\criartitulo{\par
  \begingroup
    \renewcommand\thefootnote{\@arabic\c@footnote}%
    \def\@makefnmark{\rlap{\@textsuperscript{\normalfont\@thefnmark}}}%
    \long\def\@makefntext##1{\parindent 1em\noindent
            \hb@xt@1.8em{%
                \hss\@textsuperscript{\normalfont\@thefnmark}}##1}%
      
      \newpage
      \global\@topnum\z@   % Prevents figures from going at top of page.
      \@criartitulo

    \thispagestyle{fancy}\@thanks
     \endgroup
  \global\let\thanks\relax
  \global\let\criartitulo\relax
  \global\let\@criartitulo\relax
  \global\let\@thanks\@empty
  \global\let\@author\@empty
  \global\let\@date\@empty
  \global\let\@title\@empty
  \global\let\title\relax
  \global\let\author\relax
  \global\let\date\relax
  \global\let\and\relax
}
\def\@criartitulo{%
  \newpage
  \null
  \vskip 0em%
  \begin{center}%
  \let \footnote \thanks
    {\LARGE \textbf{\@title} \par}%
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
  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\renewcommand*{\Authsep}{\\}
\renewcommand*{\Authand}{ }
\renewcommand*{\Authands}{ \\}
\renewcommand*{\Affilfont}{\normalsize\normalfont}
\renewcommand*{\Authfont}{\bfseries}    % make author names boldface    
\setlength{\affilsep}{1em}   % set the space between author and affiliation


\newtheorem{teorema}{Teorema}[section]
\newtheorem{lema}{Lema}[section]
\newtheorem{prop}{Proposi\c{c}\~ao}[section]
\newtheorem{defi}{Defini\c{c}\~ao}[section]
\newtheorem{obs}{Observa\c{c}\~ao}[section]
\newtheorem{cor}{Corol\'ario}[section]
\newtheorem{exemplo}{Exemplo}[section]

\endinput