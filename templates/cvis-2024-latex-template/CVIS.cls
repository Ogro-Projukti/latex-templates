% October 2024 update by Jinman Park, j97park@uwaterloo.ca
% - Updated the KWVIS color to 0, 0, 0.6
% - Updated the margins to be similar to CVPR


%  October 2023 update by Nicholas Pellegrino, npellegr@uwaterloo.ca
% - Updated title and author block
% - Changed to letterpaper size to adhere to JCVIS guidelines

\LoadClass[letterpaper,twoside]{article}
\renewcommand{\normalsize}{\fontsize{9}{10pt}\selectfont}
\renewcommand{\small}{\fontsize{8}{9pt}\selectfont}
\renewcommand{\footnotesize}{\fontsize{7}{8pt}\selectfont}
\renewcommand{\scriptsize}{\fontsize{6}{8.5pt}\selectfont}
\renewcommand{\tiny}{\fontsize{5.5}{6.5pt}\selectfont}
\renewcommand{\large}{\fontsize{10}{12pt}\selectfont}
\renewcommand{\Large}{\fontsize{11}{12.5pt}\selectfont}
\renewcommand{\LARGE}{\fontsize{12}{14pt}\selectfont}
\renewcommand{\huge}{\fontsize{14}{16pt}\selectfont}
\renewcommand{\Huge}{\fontsize{16}{18pt}\selectfont}

\newcommand{\titlesize}{\fontsize{11.5}{12.5pt}\selectfont}
\twocolumn

%\RequirePackage[affil-it]{authblk}
\RequirePackage{color}
\RequirePackage{graphicx}
\RequirePackage{xspace}
\RequirePackage{eso-pic}
\RequirePackage{tabularx}
% \RequirePackage[twoside,headsep=0in,letterpaper,inner=10mm,outer=10mm,top=3mm,includehead,bottom=8mm,heightrounded]{geometry}
% \columnsep=0.3125in
\setlength{\textheight}{8.875in}
\setlength{\textwidth}{6.875in}
\setlength{\columnsep}{0.3125in}
\setlength{\topmargin}{0in}
\setlength{\headheight}{0in}
\setlength{\headsep}{0in}
\setlength{\parindent}{1pc}
\setlength{\oddsidemargin}{-.304in}
\setlength{\evensidemargin}{-.304in}
\pagenumbering{gobble}


\RequirePackage[T1]{fontenc}
\RequirePackage{mathptmx}
\RequirePackage{times}
\renewcommand\familydefault{\sfdefault} 
\DeclareMathAlphabet{\mathcal}{OMS}{cmsy}{m}{n}

\definecolor{kwvis}{rgb}{0, 0, 0.6}

\RequirePackage[font={color=kwvis},figurename=Fig.,labelfont={color=kwvis,it}]{caption}

\def\@maketitle{%
  \newpage
  \null
  \centering
  \let \footnote \thanks
    {\titlesize\bfseries\sffamily\textcolor{kwvis} \@title \par}%
    \vskip 0.5em%
	\begin{tabular}[t]{c}\bf\rule{\z@}{24\p@}\@author\end{tabular}%
    \vskip 1em%
\hrulefill
  \par
  \vskip .5em}