%% tietreport.cls -- stand-in for the TIET project report class.
%% Provides the same commands as the official template so the report
%% compiles, and mimics its layout (title page, right-aligned chapter
%% headings with a rule, alternating running headers).
%% Replace with the official tietreport.cls if you have it.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{tietreport}[2026/12/04 TIET project report (compatible stand-in)]

\LoadClass[11pt,a4paper,twoside,openany]{report}

\RequirePackage[a4paper,margin=1in,headheight=14pt]{geometry}
\RequirePackage[T1]{fontenc}
\RequirePackage{lmodern}
\RequirePackage{titlesec}
\RequirePackage{fancyhdr}
\RequirePackage[hidelinks]{hyperref}

% ---- Title-page fields ------------------------------------------------
\newcommand{\@titlepageheader}{}
\newcommand{\@projecttitle}{}
\newcommand{\@projectsubtitle}{}
\newcommand{\@titlepagesubtext}{}
\newcommand{\@advisorname}{}
\newcommand{\@titlepagefootertext}{}

\newcommand{\TitlePageHeader}[1]{\renewcommand{\@titlepageheader}{#1}}
\newcommand{\ProjectTitle}[1]{\renewcommand{\@projecttitle}{#1}}
\newcommand{\ProjectSubTitle}[1]{\renewcommand{\@projectsubtitle}{#1}}
\newcommand{\TitlePageSubText}[1]{\renewcommand{\@titlepagesubtext}{#1}}
\newcommand{\AdvisorName}[1]{\renewcommand{\@advisorname}{#1}}
\newcommand{\TitlePageFooterText}[1]{\renewcommand{\@titlepagefootertext}{#1}}

% ---- Chapter headings: "Chapter N" and title right-aligned, then a rule
\titleformat{\chapter}[display]
  {\normalfont\bfseries\filleft}
  {\Large\chaptertitlename\ \thechapter}
  {0.4em}
  {\Huge}
  [\vspace{0.3em}\titlerule]
\titlespacing*{\chapter}{0pt}{30pt}{22pt}

% ---- Running headers: page number on the outside, course on every page
\pagestyle{fancy}
\fancyhf{}
\fancyhead[LE]{\thepage\quad\@titlepageheader}
\fancyhead[RO]{\@titlepageheader\quad\thepage}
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
    \vspace*{2.2cm}
    {\large\bfseries \@titlepageheader\par}
    \vspace{2.4cm}
    {\LARGE\bfseries \@projecttitle\par}
    \vspace{0.25cm}
    {\normalsize \@projectsubtitle\par}
    \vspace{3.2cm}
    {\Large\bfseries Submitted by:\par}
    \vspace{0.3cm}
    {\begin{tabular}{@{}l@{}}\@author\end{tabular}\par}
    \if\relax\detokenize\expandafter{\@titlepagesubtext}\relax
    \else
      \vspace{0.4cm}{\@titlepagesubtext\par}%
    \fi
    \vspace{2.6cm}
    {\Large\bfseries Submitted to:\par}
    \vspace{0.3cm}
    {\@advisorname\par}
    \vfill
    {\@titlepagefootertext\par}
    \vspace*{1.6cm}
  \end{titlepage}
  \setcounter{page}{2}%
}
