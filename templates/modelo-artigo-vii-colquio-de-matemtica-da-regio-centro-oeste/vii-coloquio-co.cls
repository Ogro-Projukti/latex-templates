\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{vii-coloquio-co}[2023/11/11 Modelo do VII Colóquio de Matemática
da Região Centro-Oeste]
\LoadClass[a4paper]{article}

%
% ajusta o tamanho da pagina
% https://sharelatex-wiki-cdn-671420.c.cdn77.org/learn-scripts/images/f/fc/Layout-dimensions.png
%
\setlength{\textwidth}{6.3in}
\setlength{\textheight}{8.7in}
\setlength{\topmargin}{0cm}
\setlength{\oddsidemargin}{0cm}
\setlength{\evensidemargin}{0cm}

%
% pacotes necessarios
%
\RequirePackage{graphicx}
\RequirePackage{multicol}
\RequirePackage[export]{adjustbox}
\RequirePackage{fancyhdr}
\RequirePackage[portuguese]{babel}

%
% define as variaveis do cabecalho
%
\def\titulo#1{\def\@titulo{#1}}
\def\autor#1{\def\@autor{#1}}
\def\email#1{\def\@email{#1}}
\def\universidade#1{\def\@universidade{#1}}

%
% comando para gerar o cabecalho do texto
%
\newcommand{\cabecalho}{%
    \pagestyle{fancy}
    \renewcommand{\headrulewidth}{0pt}
    \fancyhead{}
    \fancyhead[RE,LO]{VII Colóquio de Matemática da Região Centro-Oeste}
    \fancyfoot{}
    \fancyfoot[LE,RO]{\thepage}
    \fancyfoot[CE,CO]{\includegraphics[width=\textwidth]{apoio.png}} % other info in "inner" position of footer line
    \noindent
    \begin{minipage}{0.8\textwidth}
        {\Large\noindent \@titulo} \\
        \vspace{0.1cm}

        {\large\noindent\@autor} \\
        {\@universidade} \\
        {\@email}
    \end{minipage}
    \begin{minipage}{0.2\textwidth}
        \includegraphics[width=\textwidth,right]{logo.png}
    \end{minipage}
}

%
% comandos para declarar figuras
%
\newcommand{\figura}[3]{%
    \begin{figure}[h]
        \centering
        \includegraphics[scale=#1]{#2}
        \caption{#3}
    \end{figure}
}

\newcommand{\figuras}[3]{%
    \begin{figure}[h]
        \includegraphics[width=0.49\textwidth]{#1}
        \includegraphics[width=0.49\textwidth]{#2}
        \caption{#3}
    \end{figure}
}
