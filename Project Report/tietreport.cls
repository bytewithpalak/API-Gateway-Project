%% tietreport.cls -- stand-in for the TIET project report class.
%% Provides the same commands as the official template so the report
%% compiles, and mimics its layout (title page, left-aligned chapter
%% headings with a rule, alternating running headers).
%% Replace with the official tietreport.cls if you have it.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{tietreport}[2026/12/04 TIET project report (compatible stand-in)]

\LoadClass[11pt,a4paper,twoside,openany]{report}

\RequirePackage[a4paper,top=0.9in,bottom=0.95in,inner=1in,outer=0.9in,
  headheight=14pt,headsep=14pt,footskip=26pt]{geometry}
\RequirePackage[T1]{fontenc}
\RequirePackage{lmodern}
\RequirePackage{graphicx}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{fancyhdr}
\RequirePackage[hidelinks]{hyperref}

% ---- Title-page fields ------------------------------------------------
\newcommand{\@titlepageheader}{}
\newcommand{\@projecttitle}{}
\newcommand{\@projectsubtitle}{}
\newcommand{\@titlepagesubtext}{}
\newcommand{\@advisorname}{}
\newcommand{\@titlepagefootertext}{}
\newcommand{\@titlepagelogo}{figures/tiet-logo.jpeg}

\newcommand{\TitlePageHeader}[1]{\renewcommand{\@titlepageheader}{#1}}
\newcommand{\ProjectTitle}[1]{\renewcommand{\@projecttitle}{#1}}
\newcommand{\ProjectSubTitle}[1]{\renewcommand{\@projectsubtitle}{#1}}
\newcommand{\TitlePageSubText}[1]{\renewcommand{\@titlepagesubtext}{#1}}
\newcommand{\AdvisorName}[1]{\renewcommand{\@advisorname}{#1}}
\newcommand{\TitlePageFooterText}[1]{\renewcommand{\@titlepagefootertext}{#1}}
\newcommand{\TitlePageLogo}[1]{\renewcommand{\@titlepagelogo}{#1}}

% ---- Chapter headings: left-aligned "CHAPTER N", title, then a rule ---
\titleformat{\chapter}[display]
  {\normalfont\bfseries\filright}
  {\large\MakeUppercase{\chaptertitlename}\ \thechapter}
  {4pt}
  {\LARGE}
  [\vspace{3pt}\titlerule[0.8pt]]
\titlespacing*{\chapter}{0pt}{6pt}{24pt}

% ---- Section headings: compact spacing on content pages ---------------
\titleformat{\section}{\normalfont\Large\bfseries}{\thesection}{0.8em}{}
\titleformat{\subsection}{\normalfont\large\bfseries}{\thesubsection}{0.8em}{}
\titleformat{\subsubsection}{\normalfont\normalsize\bfseries}{\thesubsubsection}{0.8em}{}
\titlespacing*{\section}{0pt}{22pt plus 4pt minus 3pt}{10pt plus 2pt}
\titlespacing*{\subsection}{0pt}{16pt plus 3pt minus 2pt}{7pt plus 1pt}
\titlespacing*{\subsubsection}{0pt}{12pt plus 2pt minus 2pt}{5pt plus 1pt}

% ---- Floats: let figures and tables share pages with text -------------
\renewcommand{\topfraction}{0.9}
\renewcommand{\bottomfraction}{0.8}
\renewcommand{\textfraction}{0.07}
\renewcommand{\floatpagefraction}{0.8}
\setcounter{topnumber}{3}
\setcounter{bottomnumber}{2}
\setcounter{totalnumber}{4}
\setlength{\floatsep}{10pt plus 2pt minus 2pt}
\setlength{\textfloatsep}{14pt plus 3pt minus 3pt}
\setlength{\intextsep}{12pt plus 2pt minus 2pt}

% ---- Table of contents: tighter spacing, dotted leaders for chapters --
\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftaftertoctitleskip}{20pt}
\setlength{\cftbeforechapskip}{10pt}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cfttoctitlefont}{\normalfont\LARGE\bfseries}

% ---- Running headers: page number on the outside, course on every page
\pagestyle{fancy}
\fancyhf{}
\fancyhead[LE]{\small\thepage\quad\@titlepageheader}
\fancyhead[RO]{\small\@titlepageheader\quad\thepage}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0pt}
% Chapter opening pages carry no header
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
}

% ---- Title page -------------------------------------------------------
\renewcommand{\maketitle}{%
  \begin{titlepage}
    \centering
    \vspace*{0.3cm}
    {\large\bfseries \@titlepageheader\par}
    \vspace{1.5cm}
    {\LARGE\bfseries \@projecttitle\par}
    \vspace{0.3cm}
    {\normalsize \@projectsubtitle\par}
    \vspace{1.3cm}
    \IfFileExists{\@titlepagelogo}{%
      \includegraphics[width=3.8cm]{\@titlepagelogo}\par
      \vspace{1.3cm}}{}%
    {\Large\bfseries Submitted by:\par}
    \vspace{0.3cm}
    {\begin{tabular}{@{}l@{}}\@author\end{tabular}\par}
    \if\relax\detokenize\expandafter{\@titlepagesubtext}\relax
    \else
      \vspace{0.4cm}{\@titlepagesubtext\par}%
    \fi
    \vspace{1.4cm}
    {\Large\bfseries Submitted to:\par}
    \vspace{0.3cm}
    {\@advisorname\par}
    \vfill
    {\@titlepagefootertext\par}
    \vspace*{0.5cm}
  \end{titlepage}
  \setcounter{page}{2}%
}
