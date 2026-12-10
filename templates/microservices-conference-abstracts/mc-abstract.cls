\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mc-abstract}[2023/02/23 Microservices Conference Class]

% Base class
\LoadClass{article}

% Default packages
\usepackage[T1]{fontenc}
\usepackage{utopia}         % Main Text Font
\usepackage{inconsolata}    % TrueType Font
\usepackage{xspace}         % Spacing
\usepackage{graphicx}       % Images
\usepackage{hyperref,url}   % Links
\usepackage{cleveref}       % References
\usepackage{csquotes}       % Quotes

% Colors 
\usepackage{xcolor}

% Symbols
\usepackage{amssymb}
\usepackage{marvosym}

% Text layout
\usepackage[a4paper, total={6.25in, 9in}]{geometry}
\renewcommand{\baselinestretch}{1.2}

% Page layout
\usepackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[C]{\thepage}
\renewcommand{\headrulewidth}{0pt}

% Copyright footer 
\fancypagestyle{plain}{%
    \fancyhf{} 
    \fancyfoot[L]{%
        \color{gray} \footnotesize 
        \copyright{}
        \@year{} The Authors. 
        This is document is shared under the terms of the Creative Commons Attribution License (\hyperlink{https://creativecommons.org/licenses/by/4.0/}{CC-BY 4.0}), which permits use, distribution and reproduction in any medium, provided the original work is properly cited. 
    }
    \renewcommand{\headrulewidth}{0pt}
}

% Title page - info & \maketitle
\renewcommand{\and}{$\cdot$\xspace}
\def\affiliation#1{\gdef\@affiliation{#1}}
\def\correspondence#1{\gdef\@correspondence{#1}}
\def\year#1{\gdef\@year{#1}}
\renewcommand{\maketitle}{%    
    \noindent
    \begin{minipage}{\textwidth}
        \fontfamily{phv}\selectfont
        \textbf{Microservices Community} \hfill
        \@year \xspace International Conference on Microservices\par 
    \end{minipage}
    \vskip\medskipamount % or other desired dimension
    \leaders\vrule width \textwidth\vskip0.4pt % or other desired thickness
    \vskip\medskipamount % ditto
    \nointerlineskip
    
    \bigskip
    \begin{minipage}{.9\textwidth}
        \centering
        {\huge \bfseries \@title }\\ 
        \medskip
        {\large \@author }\\
        \smallskip
        {\@affiliation }\\
        \smallskip
        {\small \Letter \, \texttt{\@correspondence}}
    \end{minipage}

    \thispagestyle{plain}
}

% Title page - abstract
\renewcommand{\abstract}[1]{%
    \smallskip
    \begin{center}
    \begin{minipage}{.75\textwidth}
            \textbf{Abstract.} #1 
    \end{minipage}
    \end{center}
}
