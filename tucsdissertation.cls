\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{tucsdissertation}[1996/05/31 TUCS Dissertation.]

\RequirePackage{ifthen}
\RequirePackage[pdftex]{graphicx}

% An option for printing cropmarks on the report.
\newboolean{cropmarks}
\DeclareOption{cropmarks}{\setboolean{cropmarks}{true}}

% An option for printing cardboard cover pages.
\newboolean{cover}
\DeclareOption{cover}{\setboolean{cover}{true}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% A TUCS Dissertation is a kind of book.					%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}

\ProcessOptions

\LoadClass[twoside,a4paper,titlepage]{book}
%%%\LoadClass[twoside,b5paper,titlepage]{book}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TUCS Dissertations have some fields that books dont, namly:	         	%
%   tucsnumber: The number of the TUCS Dissertations .		              		%
%   isbn:	The ISBN number of the Publication.			                       	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\@tucsnumber}{?}
\newcommand{\tucsnumber}[1]{\renewcommand{\@tucsnumber}{#1}}

\newcommand{\@isbn}{?}
\newcommand{\isbn}[1]{\renewcommand{\@isbn}{#1}}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   isss:	The ISSN number of the series.				%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\@issn}{1239-1883}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% The date in a TUCS Dissertations is just given as: Month YEAR.	      	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\renewcommand{\today}{%
  \ifcase\month\or
    January\or
    February\or
    March\or
    April\or
    May\or
    June\or
    July\or
    August\or
    September\or
    October\or
    November\or
    December\fi\
  \number\year
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% The author of a TUCS Dissertation appears on seperate lines. 		%
% This is not needed, since dissertations only have one author
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\renewcommand{\and}{\\}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% The thanks command is used to give an author's address.		%
% It behaves differently on the cover page and on the title page.	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newboolean{showthanks}
\renewcommand{\thanks}[1]{%
  \ifthenelse{\boolean{showthanks}}{\\
    {\addr@font
      \hspace{2.5em}%
      \begin{tabular}{@{}l@{}}%
	#1
      \end{tabular}%
    }%
  }{}%
}

% Set up the margins _after_ the paper size has been selected by whatever
% style files the user has.

\newlength{\top@text}
\newlength{\top@head}
\newlength{\oleft@text}
\newlength{\eleft@text}
\newlength{\titleI@voffset}
\newlength{\titleI@hoffset}
\newlength{\titleII@voffset}
\newlength{\titleII@hoffset}
\newlength{\back@voffset}
\newlength{\back@hoffset}
\newlength{\crop@voffset}
\newlength{\crop@ooffset}
\newlength{\crop@eoffset}

\AtBeginDocument{
  % The top of the text on each page starts at this height.
  \setlength{\top@text}{1in}
  \addtolength{\top@text}{\baselineskip}
  \addtolength{\top@text}{\topskip}
  \addtolength{\top@text}{\headsep}
  \addtolength{\top@text}{\headheight}
  \addtolength{\top@text}{\topmargin}
  %
  % The top of the header on each page starts at this height.
  \setlength{\top@head}{1in}
  \addtolength{\top@head}{\topmargin}
  \addtolength{\top@head}{\baselineskip}
  %
  % The left of the text of odd pages starts at this width.
  \setlength{\oleft@text}{1in}
  \addtolength{\oleft@text}{\oddsidemargin}
  %
  % The left of the text of even pages starts at this width.
  \setlength{\eleft@text}{1in}
  \addtolength{\eleft@text}{\evensidemargin}
  %
  % The first title should start 90mm down from the top of the page.
  \setlength{\titleI@voffset}{90mm}
  \addtolength{\titleI@voffset}{-\top@text}
  %
  % The first title should start 40mm in from the left-hand side of the page
  \setlength{\titleI@hoffset}{40mm}
  \addtolength{\titleI@hoffset}{-\oleft@text}
  %
  % The second title should start 60mm down from the top of the page.
  \setlength{\titleII@voffset}{60mm}
  \addtolength{\titleII@voffset}{-\top@text}
  %
  % The second title should start 55mm in from the left-hand side of the page
  \setlength{\titleII@hoffset}{55mm}
  \addtolength{\titleII@hoffset}{-\oleft@text}
  %
  % The back page should start 165mm down from the top of the page.
  \setlength{\back@voffset}{165mm}
  \addtolength{\back@voffset}{-\top@text}
  %
  % The back page should start 30mm in from the left-hand side of the page
  \setlength{\back@hoffset}{30mm}
  \addtolength{\back@hoffset}{-\eleft@text}
  %
  % The crop marks should start 22.5mm down from the top of the page.
  \setlength{\crop@voffset}{22.5mm}
  \addtolength{\crop@voffset}{-\top@head}
  %
  % The crop marks should start 17mm in from the left-hand side of the page
  \setlength{\crop@ooffset}{17mm}
  \addtolength{\crop@ooffset}{-\oleft@text}
  \setlength{\crop@eoffset}{17mm}
  \addtolength{\crop@eoffset}{-\eleft@text}
}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TUCS Dissertations need crop marks when going off to the printers %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\crop@marks}[2]{%
  \vbox to 0pt{
    \vspace*{#2}
    \vbox to 0pt{
      \vss
      \hbox to 0pt{%
	\hspace{#1}%
	\hbox to 0pt{%
	  \hss
	  \rule{5mm}{0.1mm}%
	  \hspace{2.9mm}%
	  \rule[3mm]{0.1mm}{5mm}%
	}%
	\hspace{176mm}%
	\hbox to 0pt{%
	  \rule[3mm]{0.1mm}{5mm}%
	  \hspace{2.9mm}%
	  \rule{5mm}{0.1mm}%
	  \hss
	}%
	\hss
      }
    }
    \vspace*{252mm}
    \vbox to 0pt{
      \hbox to 0pt{%
	\hspace{#1}%
	\hbox to 0pt{%
	  \hss
	  \rule[7.9mm]{5mm}{0.1mm}%
	  \hspace{2.9mm}%
	  \rule{0.1mm}{5mm}%
	}%
	\hspace{176mm}%
	\hbox to 0pt{%
	  \rule{0.1mm}{5mm}%
	  \hspace{2.9mm}%
	  \rule[7.9mm]{5mm}{0.1mm}%
	  \hss
	}%
	\hss
      }
      \vss
    }
    \vss
  }%
}

\ifthenelse{\boolean{cropmarks}}{
  \let\old@plain=\ps@plain
  \renewcommand{\ps@plain}{%
    \old@plain
    \renewcommand{\@oddhead}{\crop@marks{\crop@ooffset}{\crop@voffset}\hfil}
    \renewcommand{\@evenhead}{\crop@marks{\crop@eoffset}{\crop@voffset}\hfil}
  }

  \let\old@empty=\ps@empty
  \renewcommand{\ps@empty}{%
    \old@empty
    \renewcommand{\@oddhead}{\crop@marks{\crop@ooffset}{\crop@voffset}\hfil}
    \renewcommand{\@evenhead}{\crop@marks{\crop@eoffset}{\crop@voffset}\hfil}
  }
}{}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TUCS Dissertation titles look a bit different though.		      	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% The font for the title
\newcommand{\title@font}{%
  \fontseries{b}%
  \fontshape{n}%
  \fontsize{24.88}{26}%
  \selectfont
  \rmfamily}

% The font for the author
\newcommand{\author@font}{%
  \fontseries{b}%
  \fontshape{n}%
  \fontsize{20.74}{24}%
  \selectfont
  \rmfamily}

% The font for information on the cover
\newcommand{\cinfo@font}{%
  \fontseries{b}%
  \fontshape{n}%
  \fontsize{17.28}{36}%
  \selectfont
  \rmfamily}

% The font for the information on the back
\newcommand{\back@font}{%
  \fontseries{b}%
  \fontshape{n}%
  \fontsize{11}{12}%
  \selectfont
  \rmfamily}

% The font for the information on the institutions
\newcommand{\inst@font}{%
  \fontseries{b}%
  \fontshape{n}%
  \fontsize{9}{10}%
  \selectfont
  \rmfamily}

% The font for information on the title page
\newcommand{\tinfo@font}{%
  \fontseries{b}%
  \fontshape{n}%
  \fontsize{12}{14}%
  \selectfont
  \rmfamily}

% The font for addresses
\newcommand{\addr@font}{%
  \fontseries{m}%
  \fontshape{n}%
  \fontsize{12}{14}%
  \selectfont
  \rmfamily}

% The font for URLs
\newcommand{\url@font}{%
  \fontseries{m}%
  \fontshape{n}%
  \fontsize{10}{12}%
  \selectfont
  \sffamily}

% This is the command that actually makes the title.
\renewcommand{\maketitle}{%
  \pagestyle{empty}%
  \ifthenelse{\boolean{cover}}{%
    \vspace*{\titleI@voffset}%
    \noindent
    \hspace*{\titleI@hoffset}%
    \hbox to 0pt{%
      \vbox to 0pt{
	\hbox{%
	  \vbox to 115mm{
	    \hbox{\parbox{140mm}{\raggedright\title@font\@title\\[30pt]}}
	    \hbox{\title@font\begin{tabular}{@{}l@{}}\@author\end{tabular}}
% oikea kuva	    \hbox{ \includegraphics[width=9cm]{coverpic.pdf}}
	    \vfil
	  }%
	}
	\hbox{%
	  \vbox to 34mm{
	    \hbox{\includegraphics[width=32mm]{tucslogo.pdf}}
	    \vfil
	  }%
	  \hspace{8mm}%
	  \vbox to 34mm{\cinfo@font
	    \hbox{Turku Centre for Computer Science}
	    \hbox{TUCS Dissertations}
	    \hbox{No \@tucsnumber, \@date}
	    \vfil
	  }%
	}
	\vss
      }%
      \hss
    }%
    \cleardoublepage
  }{}%
  \setboolean{showthanks}{true}%
  \vspace*{\titleII@voffset}%
  \noindent
  \hspace*{\titleII@hoffset}%
  \hbox to 0pt{%
    \vbox to 0pt{
      \hbox{%
	\vbox to 165mm{
	  \hbox{\parbox{140mm}{\raggedright\title@font\@title\\[30pt]}}
	  \hbox{\author@font\begin{tabular}{@{}l@{}}\@author\end{tabular}}
	  \vspace{1.8cm}
%!!!!			\includegraphics[width=7cm]{coverpic.pdf}
%oikea kuva			\includegraphics[width=10cm]{coverpic.pdf}
	  \vfil
	}%
      }
      \hbox{%
	\vbox to 25mm{
	  \hbox to 0pt{%
	    \hss
            \includegraphics[width=23mm]{tucslogo.pdf}
	    \hspace{8mm}%
	  }
	  \vfil
	}
	\vbox to 25mm{\tinfo@font
	  \hbox{Turku Centre for Computer Science}
	  \hbox{TUCS Dissertations No \@tucsnumber}
	  \hbox{\@date}
	  \vfil
	  \hbox{ISBN \@isbn}
	  \hbox{ISSN \@issn}
	  \vspace{1mm}
	}
      }
      \vss
    }%
    \hss
  }%
  \ifthenelse{\boolean{@titlepage}}{
    \clearpage
  }{
    \cleardoublepage
  }
  \setcounter{page}{1}
  \pagestyle{plain}%
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TUCS abstracts (which are mandatory) appear before the `first' page. 	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%% Removed for Dissertations

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TUCS Publications have a page at the end with some logos on it.	     	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\AtEndDocument{%
  \clearpage
  \pagestyle{empty}%
  \ifthenelse{\boolean{cover}}{%
    \cleardoublepage
    \hbox{}
    \clearpage
  }{%
    \ifthenelse{\isodd{\value{page}}}{%
      \hbox{}
      \clearpage
    }{}%
  }%
  \vspace*{\back@voffset}%
  \noindent
  \hspace*{\back@hoffset}%
  \hbox to 0pt{%
    \vbox to 0pt{
      {\back@font
	\hbox{Turku Centre for Computer Science}
	\hbox{Lemmink{\"a}isenkatu 14}
	\hbox{FIN-20520 Turku}
	\hbox{Finland}
      }
      \vspace{5pt}
      \hbox{\url@font http://www.tucs.fi}
      \vspace{-\baselineskip}
      \vspace{20mm}
      \hbox{%
	\hspace{8mm}
	\vbox to 0pt{
	  \vss
	  \hbox to 0mm{%
	    \hss
	    \hbox{\includegraphics[width=15mm]{tylogo.pdf}}
	    \hss
	  }
	  \vss
	}
	\hspace{13mm}
	\vbox to 0pt{\inst@font
	  \vss
	  \hbox{University of Turku}
	  \hbox{\hspace{1.5em}$\bullet$\hspace{0.5em}%
	    Department of Information Technology}
	  \hbox{\hspace{1.5em}$\bullet$\hspace{0.5em}%
	    Department of Mathematics}
	  \vss
	}
      }
      \vspace{-\baselineskip}
      \vspace{25mm}
      \hbox{%
	\hspace{8mm}
	\vbox to 0pt{
	  \vss
	  \hbox to 0mm{%
	    \hss
	    \hbox{\includegraphics[width=15mm]{aalogo.pdf}}
	    %\aa@font\AA
	    \hss
	  }
	  \vss
	}
	\hspace{13mm}
	\vbox to 0pt{\inst@font
	  \vss
	  \hbox{{\AA}bo Akademi University}
	  \hbox{\hspace{1.5em}$\bullet$\hspace{0.5em}%
	    Department of Computer Science}
	  \hbox{\hspace{1.5em}$\bullet$\hspace{0.5em}%
	    Institute for Advanced Management Systems Research}
	  \vss
	}
      }
      \vspace{-\baselineskip}
      \vspace{25mm}
      \hbox{%
	\hspace{8mm}
	\vbox to 0pt{
	  \vss
	  \hbox to 0mm{%
	    \hss
	    \hbox{\includegraphics[width=20mm]{tukkklogo.pdf}}
	    \hss
	  }
	  \vss
	}
	\hspace{13mm}
	\vbox to 0pt{\inst@font
	  \vss
	  \hbox{Turku School of Economics and Business Administration}
	  \hbox{\hspace{1.5em}$\bullet$\hspace{0.5em}%
	    Institute of Information Systems Science}
	  \vss
	}
      }
      \vss
    }%
    \hss
  }%
}





