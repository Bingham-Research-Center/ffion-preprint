\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ffion-class/ffion}[2026/03/26 Lean Ffion manuscript class]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax
\LoadClass[twocolumn]{extarticle}

\RequirePackage[T1]{fontenc}
\RequirePackage{iftex}
\ifPDFTeX
    \RequirePackage[utf8]{inputenc}
\fi
\RequirePackage{etoolbox}
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{enumitem}
\RequirePackage{microtype}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{mathtools}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\RequirePackage{tcolorbox}
\RequirePackage[explicit]{titlesec}
\RequirePackage{caption}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\RequirePackage{authblk}
\RequirePackage{ragged2e}
\RequirePackage{url}
\RequirePackage{xurl}
% Body serif choice. Alternatives that should stay portable across XeLaTeX/Overleaf:
% \RequirePackage{tgbonum}
% \RequirePackage{tgtermes}
\RequirePackage{tgschola}
\RequirePackage{tgheros}
\RequirePackage{ffion-class/ffiontheme}
\RequirePackage[colorlinks=true,allcolors=ffionprimary]{hyperref}
\RequirePackage{cleveref}

\newbool{ffionabstract}
\newbool{corresinfo}
\setbool{ffionabstract}{true}
\setbool{corresinfo}{true}

\geometry{
    letterpaper,
    left=1.35cm,
    right=1.35cm,
    top=2cm,
    bottom=2cm,
    headsep=0.75cm
}
\setlength{\columnsep}{16pt}
\setlength{\headheight}{14pt}
\setlength{\emergencystretch}{2em}
\graphicspath{{figures/}{./}}
\setlist{noitemsep,topsep=3pt,leftmargin=*}

\renewcommand{\familydefault}{\rmdefault}
\renewcommand{\ttdefault}{lmtt}

\newcommand{\journalname}[1]{\def\@journalname{#1}}
\newcommand{\dates}[1]{\def\@dates{#1}}
\newcommand{\institution}[1]{\def\@institution{#1}}
\newcommand{\leadauthor}[1]{\def\@leadauthor{#1}}
\newcommand{\footinfo}[1]{\def\@footinfo{#1}}
\newcommand{\smalltitle}[1]{\def\@smalltitle{#1}}
\newcommand{\theday}[1]{\def\@theday{#1}}
\newcommand{\corres}[1]{\def\@corres{#1}}
\newcommand{\email}[1]{\def\@email{#1}}
\newcommand{\license}[1]{\def\@license{#1}}
\newcommand{\keywords}[1]{\def\@keywords{#1}}
\newcommand{\keywordname}{Keywords:}

\newcommand{\footerfont}{\normalfont\sffamily\fontsize{7}{9}\selectfont}
\newcommand{\datesfont}{\fontsize{8}{10}\selectfont}
\newcommand{\absfont}{\color{ffionink}\normalfont\fontsize{8.5}{10.5}\selectfont}
\newcommand{\absheadfont}{\color{ffionaccent}\normalfont\sffamily\fontsize{9}{11}\selectfont}
\newcommand{\keywordsfont}{\normalfont\itshape\fontsize{7.8}{9}\selectfont}
\newcommand{\keywordheadfont}{\normalfont\sffamily\fontsize{7.8}{9}\selectfont\bfseries}
\newcommand{\rhoinfofont}{\color{ffionink}\normalfont\sffamily\fontsize{7.8}{9}\selectfont}

\makeatletter
\def\xabstract{abstract}
\long\def\abstract#1\end#2{%
    \def\two{#2}\ifx\two\xabstract
        \long\gdef\theabstract{\ignorespaces#1}%
        \def\go{\end{abstract}}%
    \else
        #1\end{#2}%
        \gdef\theabstract{}%
        \let\go\relax
    \fi
    \go
}

\renewcommand\Authfont{\fontsize{9}{11}\bfseries\sffamily\selectfont}
\renewcommand\Affilfont{\fontsize{8}{10}\itshape\selectfont}
\renewcommand\Authand{ and }
\renewcommand\Authands{ and }
\setlength{\affilsep}{7pt}
\renewcommand\AB@affilsepx{\protect\\\protect\Affilfont}

\newcommand{\ffionabstractbox}{%
    \begin{tcolorbox}[
        colback=ffionprimary!7!white,
        colframe=ffionaccent!80!ffionink,
        boxrule=0.85pt,
        sharp corners,
        leftrule=3pt,
        left=5pt,
        right=5pt,
        top=5pt,
        bottom=5pt
    ]
        \RaggedRight
        \absheadfont\bfseries\abstractname
        \vskip0.5em
        \absfont\theabstract
        \ifx\@keywords\undefined\else
            \vskip8pt
            {\keywordheadfont\keywordname\hspace{0.25em}\keywordsfont\@keywords}
        \fi
    \end{tcolorbox}
}

\newcommand{\ffioninfo}{%
    \rhoinfofont
    \vskip5pt
    {\ifx\@corres\undefined\else\textcolor{ffionaccent}{\bfseries Corresponding author: }\@corres\fi}%
    {\ifx\@email\undefined\else\hspace{0.6em}\textcolor{ffionaccent}{\bfseries E-mail: }\@email\fi\par}%
    {\ifx\@license\undefined\else\vskip3pt\@license\par\fi}%
    \vskip2pt
    \textcolor{ffionline!85!ffionink}{\rule{\textwidth}{0.55pt}}%
}

\renewcommand{\@maketitle}{%
    \bgroup
    \setlength{\parindent}{0pt}
    {%
        {\ifx\@journalname\undefined\vskip-12pt\else\vskip-18pt\RaggedRight\sffamily\bfseries\fontsize{9}{11}\selectfont\textcolor{ffionmuted}{\@journalname}\par\fi}%
        {\RaggedRight\color{ffionprimary}\sffamily\bfseries\fontsize{17}{21}\selectfont\@title\par}%
        \vskip10pt
        {\RaggedRight\@author\par}%
        \vskip8pt
        {\ifx\@dates\undefined\else\RaggedRight\datesfont\@dates\par\vskip12pt\fi}%
        \ifbool{ffionabstract}{\RaggedRight\ffionabstractbox}{}%
        \ifbool{corresinfo}{\RaggedRight\ffioninfo}{}%
    }%
    \egroup
    \vskip12pt
}
\makeatother

\pagestyle{fancy}
\pagenumbering{arabic}

\fancypagestyle{firststyle}{
    \fancyfoot[R]{%
        {\ifx\@institution\undefined\else\footerfont\@institution\hspace{8pt}\fi}%
        {\ifx\@theday\undefined\else\footerfont\bfseries\@theday\hspace{8pt}\fi}%
        {\ifx\@smalltitle\undefined\else\footerfont\@smalltitle\hspace{8pt}\fi}%
        {\footerfont\textbf{\thepage\textendash\pageref{LastPage}}}%
    }
    \fancyfoot[L]{\ifx\@footinfo\undefined\else\footerfont\@footinfo\fi}
    \fancyfoot[C]{}
    \fancyhead[C]{}
    \fancyhead[R]{}
    \fancyhead[L]{}
}

\fancyhead[RO,LE]{\ifx\@title\undefined\else\footerfont\@title\fi}
\fancyhead[RE,LO]{\ifx\@leadauthor\undefined\else\footerfont\@leadauthor\fi}
\fancyfoot[C]{\footerfont\thepage\textendash\pageref{LastPage}}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

\titleformat{\section}
    {\color{ffionprimary}\sffamily\large\bfseries}
    {\thesection.}
    {0.5em}
    {#1}

\titleformat{name=\section,numberless}[block]
    {\color{ffionprimary}\sffamily\large\bfseries}
    {}
    {0em}
    {\tikz\fill[ffionprimary] (0,0) rectangle (6.6pt,6.6pt);\hspace{4pt}#1}

\titleformat{\subsection}[block]
    {\sffamily\bfseries\color{ffionaccent}}
    {\thesubsection.}
    {0.5em}
    {#1}

\titleformat{\subsubsection}[runin]
    {\small\sffamily\bfseries\itshape\color{ffionaccent}}
    {\thesubsubsection.}
    {0.45em}
    {#1.}

\titleformat{\paragraph}[runin]
    {\small\bfseries\color{ffionaccent}}
    {}
    {0em}
    {#1}

\titlespacing*{\section}{0pt}{3ex plus 4pt minus 3pt}{5pt}
\titlespacing*{\subsection}{0pt}{2.5ex plus 3pt minus 2pt}{2pt}
\titlespacing*{\subsubsection}{0pt}{2ex plus 2pt minus 1pt}{0.6em}
\titlespacing*{\paragraph}{0pt}{1.5ex plus 2pt minus 1pt}{0.6em}

\captionsetup{
    labelfont={bf,sf},
    textfont=small,
    labelsep=period,
    singlelinecheck=off,
    justification=centering
}
\captionsetup[table]{position=below}

\setlength{\heavyrulewidth}{0.11em}
\setlength{\lightrulewidth}{0.06em}
\newcommand{\tabletext}[1]{{\setlength{\leftskip}{9pt}\fontsize{7}{9}\selectfont #1}}

\endinput
