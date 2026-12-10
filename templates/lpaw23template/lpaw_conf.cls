%%%
%% This is file `lpawconf.cls',
%% 
%% Last modified 2022/11/14 by T. Silva
%% Based on the template for HEDLA 2022 by F. Cruz and ExHILP 2017 by F. Cruz and F. Del Gaudio 
%% 
\NeedsTeXFormat{LaTeX2e}[1999/12/01]
\ProvidesClass{lpawconf}[2022/11/06 v1.1 Abstracts and paper class for the LPAW 2023 Conference]
\LoadClass[a4paper,12pt,notitlepage]{article}
\RequirePackage[T1]{fontenc}
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\geometry{a4paper,includemp=false,margin=2.5cm}

\pagestyle{fancy}
\addtolength{\headheight}{2pt}
\chead{\footnotesize \textbf{LPAW 2023} \\ Laser and Plasma Accelerators Workshop 2023 \\ lpaw23@tecnico.ulisboa.pt}

\setlength{\headsep}{30pt}

\setcounter{secnumdepth}{-2}
\newcommand{\lpawconf@institute}{}
\newcommand{\institute}[1]{\renewcommand{\lpawconf@institute}{#1}}
\newcommand{\lpawconf@email}{}
\newcommand{\email}[1]{\renewcommand{\lpawconf@email}{#1}}

\def\@maketitle{%
\vskip 10pt
{\centering
 \let\footnote\thanks%
 {\large\textbf{\@title}\par}%
\vskip 15pt%
\flushleft
 {\normalsize
    \@author
  \par}%
  \vskip 3pt%
  \textit{\lpawconf@institute}\par%
  \vskip 3pt%
  \lpawconf@email\par%
}%
\par%
\vskip 15pt %\noindent%
}
\let\lpawconf@oldmaketitle\maketitle
\def\maketitle{%
    \lpawconf@oldmaketitle%
    \thispagestyle{fancy}%
    \global\let\lpawconf@institute\@empty%
    \global\let\institute\relax%
}

\renewcommand{\refname}{\normalfont\selectfont\normalsize \bf References}
\def\thebibliography#1{
\section*{\refname}
    \small
    \list{\@biblabel{\@arabic\c@enumiv}}
    {\settowidth\labelwidth{\@biblabel{#1}}
    \leftmargin1.5\labelwidth
    \advance\leftmargin\labelsep\relax
    \parsep 0pt\relax
    \itemsep 2pt\relax
    \lineskip 0pt\relax
    \usecounter{enumiv}
    \renewcommand\theenumiv{\@arabic\c@enumiv}
    }
}

\def\acknowledgment{
	\section*{\normalfont\selectfont\normalsize \bf Acknowledgments}
	\small
	{
		\leftmargin1.5\labelwidth
		\advance\leftmargin\labelsep\relax
		\parsep 0pt\relax
		\itemsep 2pt\relax
		\lineskip 0pt\relax
		\usecounter{enumiv}
		\renewcommand\theenumiv{\@arabic\c@enumiv}
	}
}

\setlength{\parindent}{0.25in}
\setlength{\parskip}{2pt}
\raggedbottom
\AtEndDocument{%
\clearpage%
}

\endinput
%%
%% End of file `lpawconf.cls'.
