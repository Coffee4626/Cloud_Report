\documentclass[tikz,border=10pt]{standalone}
\usepackage{fontspec,fontawesome5}
\setsansfont{BeVietnamPro}[Path=figures/fonts/,Extension=.ttf,UprightFont=*-Regular,BoldFont=*-SemiBold,ItalicFont=*-Italic,Scale=.92]
\setmainfont{BeVietnamPro}[Path=figures/fonts/,Extension=.ttf,UprightFont=*-Regular,BoldFont=*-SemiBold,ItalicFont=*-Italic,Scale=.92]
\usepackage{tikz}
\usetikzlibrary{arrows.meta,positioning,calc,fit,backgrounds,shadows,shapes.geometric}
\definecolor{ink}{HTML}{142A46}
\definecolor{muted}{HTML}{64758B}
\definecolor{blue}{HTML}{3978DD}
\definecolor{teal}{HTML}{168F88}
\definecolor{amber}{HTML}{D49134}
\definecolor{violet}{HTML}{7863BB}
\definecolor{coral}{HTML}{CF7164}
\definecolor{line}{HTML}{DCE5EF}
\definecolor{paper}{HTML}{F5F8FC}
\tikzset{flow/.style={-{Latex[length=2.2mm]},draw=muted!75,line width=.8pt,rounded corners=5pt},card/.style={draw=line,fill=white,rounded corners=7pt,drop shadow={opacity=.07,shadow xshift=.5mm,shadow yshift=-.5mm}},note/.style={font=\sffamily\fontsize{8}{11}\selectfont,text=muted,align=left},heading/.style={font=\sffamily\bfseries\fontsize{16}{20}\selectfont,text=ink,anchor=west}}
\newcommand{\component}[8]{%
\node[card,minimum width=#4cm,minimum height=2.5cm] (#1) at (#2,#3) {};
\fill[#5!12,rounded corners=4pt] ($(#1.north west)+(.22,-.25)$) rectangle ++(.63,-.63);
\node[text=#5,font=\large] at ($(#1.north west)+(.535,-.565)$) {\faIcon{#6}};
\pgfmathsetlengthmacro{\ctw}{#4cm-1.25cm}
\pgfmathsetlengthmacro{\dtw}{#4cm-.5cm}
\node[anchor=north west,text width=\ctw,text=ink,font=\sffamily\bfseries\fontsize{9.5}{11.5}\selectfont,align=left] (#1-title) at ($(#1.north west)+(1.02,-.25)$) {#7};
\coordinate (#1-desc) at ($(#1-title.south west)+(0,-.14)$);
\node[anchor=north west,text width=\dtw,text=muted,font=\sffamily\fontsize{8.5}{11.5}\selectfont,align=left] at ($(#1.west |- #1-desc)+(.25,0)$) {#8};
}
\newcommand{\stepnum}[3]{\node[circle,fill=#3,text=white,inner sep=0pt,minimum size=5mm,font=\bfseries\scriptsize] at ($(#1.north east)+(-.12,.07)$) {#2};}
\newcommand{\tag}[4]{\node[rounded corners=3pt,fill=#3!10,text=#3,font=\bfseries\fontsize{8}{10}\selectfont,inner xsep=8pt,inner ysep=5pt] at (#1,#2) {#4};}
\hyphenpenalty=10000
\exhyphenpenalty=10000
\begin{document}
