%=========================================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{reportbr}[2014/08/16 Example LaTeX class]

\DeclareOption{booktabs}{\def\@bktbspkg{\RequirePackage{booktabs}}}
\DeclareOption{imakeidx}{\def\@imkidxpkg{\RequirePackage{imakeidx}}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax
\LoadClass{report}

%=========================================================================================
%pacotes
\RequirePackage[english,brazil]{babel}%Pacote BR

%==================================================================
\RequirePackage{mathtools}%equações matematicas
\RequirePackage{amsfonts}%letras matematicas
\RequirePackage{siunitx}\sisetup{detect-all}%Unidades
\RequirePackage{polynom}%divisão polinomial
\RequirePackage{chemfig}%quimica

%==================================================================
\RequirePackage{graphicx}%Inserir imagem
\RequirePackage{xcolor}%cores

%==================================================================
%Tabelas
\RequirePackage{multirow}%multilinha
\RequirePackage{array}%basicão
\RequirePackage{tabularx}%tabela estranha
\RequirePackage{colortbl}%cores
\ifdefined\@bktbspkg \@bktbspkg\fi%solo for py

%==================================================================
\RequirePackage[T1]{fontenc}%acentos
\RequirePackage{indentfirst}%recuo 1º paragrafo
\RequirePackage{parskip}%distancia entre paragrafos

%==================================================================
\RequirePackage{calc}%operação com variaveis
\RequirePackage[section]{placeins}
\RequirePackage{float}%posição absoluta

%==================================================================
\RequirePackage{etoolbox}
\ifdefined\@imkidxpkg 
	\@imkidxpkg
	\indexsetup{level=\chapter}
	\makeindex[columns=1, title=Índice]
	\let\addaoindice\index
	\renewcommand{\index}[1]{\addaoindice{\MakeTitlecase{#1}}}
\fi

%==================================================================
\ifdefined\directlua \else 
	\PackageError{reportbr}{Necessário LuaLaTeX}{}
    \typeout{Execute o arquivo utilizando LuaLaTeX}
    \batchmode
    \expandafter\stop
\fi

\RequirePackage{fontspec}%mudar fonte
\RequirePackage{pdflscape}
\RequirePackage{luacode}

%==================================================================
\RequirePackage{pgffor}%loop option 1 
\RequirePackage{forloop}%loop option 2

%==================================================================
\RequirePackage{appendix}

%=========================================================================================

\RequirePackage[a4paper]{geometry}%Margens e página
\geometry{
	includehead = false,
	includefoot = false,
	twoside 	= false,
	footskip 	= 1cm,
	headheight 	= 2cm,
	headsep 	= 0.5pt,
	top 		= 3cm,
	bottom 		= 2cm,
	left 		= 2cm,
	right 		= 2cm
}


\def\bodygeometry{\newgeometry{
	includehead = false,
	includefoot = false,
	twoside 	= false,
	footskip 	= 1cm,
	headheight 	= 3cm,
	headsep 	= .5cm,
	top 		= 3cm,
	bottom 		= 2cm,
	left 		= 3cm,
	right 		= 2cm
}}

%=========================================================================================

\RequirePackage{caption}%legendas
\DeclareCaptionTextFormat{geraltext}{#1}
\DeclareCaptionLabelFormat{gerallabel}{#1\space#2}
\DeclareCaptionLabelSeparator{geralsep}{:\space}
\DeclareCaptionFont{geralfont}{\footnotesize}
\DeclareCaptionFormat{geralformat}{\bfseries#1#2#3}
\captionsetup{labelformat = gerallabel, textformat = geraltext, labelsep = geralsep, justification = centering, format = geralformat}

%=========================================================================================

\RequirePackage[shortlabels]{enumitem}%listas

\renewcommand{\labelenumi}{\alph{enumi}\hfill)}
\renewcommand{\labelenumii}{--}

\renewcommand{\labelitemi}{\textbullet}
\renewcommand{\labelitemii}{--}

\setlist[itemize,1]{align = left,
	topsep = 0cm,
	itemindent = .5cm+1em,
	leftmargin = 1.5cm, 
	labelwidth = .5cm,
	labelsep = 1em, 
	labelindent = 0cm, 
	listparindent = 0.5cm+1em,
	itemsep = 0cm,
	parsep = \parskip
}

\setlist[enumerate,1]{align = left,
	topsep = 0cm,
	itemindent = .5cm+1em,
	leftmargin = 1.5cm, 
	labelwidth = .5cm,
	labelsep = 1em, 
	labelindent = 0cm, 
	listparindent = 0.5cm+1em,
	itemsep = 0cm,
	parsep = \parskip
}

\setlist[enumerate,2]{align = left,
	topsep = 0cm,
	itemindent = .5cm+1em,  
	leftmargin = 0cm, 
	labelwidth = .5cm,
	labelsep = 1em, 
	labelindent = 0cm, 
	listparindent = 0.5cm+1em,
	itemsep = 0cm,
	parsep = \parskip
}

%=========================================================================================
%novos comandos
%==================================================================
%definemodel
\begin{luacode*}
	main_doc_meta = {}
	--
	main_doc_meta.title = ""
	main_doc_meta.subtitle = ""
	main_doc_meta.place = ""
	main_doc_meta.institution = ""
	main_doc_meta.campus = ""
	--
	main_doc_meta.authors = {}
	main_doc_meta.advisor = {}
	main_doc_meta.coadvisor = {}
	--
	main_doc_meta.nota = ""
	main_doc_meta.keywords = ""
	main_doc_meta.epigraphy = "\"I heard a definition of an intellectual, that I thought was very interesting: a man who takes more words than are necessary to tell more than he knows.\"\n Dwight D. Eisenhower"
	main_doc_meta.dedique = ""
	--
	main_doc_meta.banca = {}
	--
	function print_table(T, sep, sep2)
		if #T == 0 then
			return ""
		end
		if #T == 1 then
			return T[1]
		end
		--
		return table.concat(T, sep, 1, #T - 1) .. sep2 .. T[#T]
	end
\end{luacode*}

\def\@printDocField#1{\directlua{ tex.sprint(main_doc_meta.#1) }}
\def\@printDocTable#1#2#3{\directlua{ tex.sprint( print_table(main_doc_meta.#1, #2, #3) ) }}
\newcommand{\@titulo}{\@printDocField{title}}
\newcommand{\@subtitulo}{\@printDocField{subtitle}}
\newcommand{\@local}{\@printDocField{place}}
\newcommand{\@institution}{\@printDocField{institution}}
\newcommand{\@campus}{\@printDocField{campus}}

\newcommand{\@autores}{\@printDocTable{authors}{"\\par "}{"\\par "}}
\newcommand{\@orientador}{\@printDocTable{advisor}{", "}{" e "}}
\newcommand{\@coorientador}{\@printDocTable{coadvisor}{", "}{" e "}}

\newcommand{\@nota}{\@printDocField{nota}}
\newcommand{\@palavraschaves}{\@printDocField{keywords}}
\newcommand{\@epigraphy}{\parbox{10cm}{\@printDocField{epigraphy}}}
\newcommand{\@dedique}{\@printDocField{dedique}}
\newcommand{\@banca}{\@printDocTable{banca}{"\\par "}{"\\par "}}
%==================================================================
\newcommand{\@setDocVar}[2]{
	\luaexec{
		main_doc_meta.#1 = \luastring{#2}
	}
}
\newcommand{\@addToDocVar}[2]{
	\luaexec{
		table.insert(main_doc_meta.#1, \luastring{#2})
	}
}
\newcommand{\titulo}[1]{\@setDocVar{title}{#1}}
\newcommand{\subtitulo}[1]{\@setDocVar{subtitle}{#1}}
\newcommand{\local}[1]{\@setDocVar{place}{#1}}
\newcommand{\institution}[1]{\@setDocVar{institution}{#1}}
\newcommand{\campus}[1]{\@setDocVar{campus}{#1}}

\newcommand{\addAutor}[1]{\@addToDocVar{authors}{#1}}
\newcommand{\addOrientador}[1]{\@addToDocVar{advisor}{#1}}
\newcommand{\addCoorientador}[1]{\@addToDocVar{coadvisor}{#1}}

\newcommand{\nota}[1]{\@setDocVar{nota}{#1}}
\newcommand{\palavraschaves}[1]{\@setDocVar{keywords}{#1}}
\newcommand{\epigraphy}[1]{\@setDocVar{epigraphy}{#1}}
\newcommand{\dedique}[1]{\@setDocVar{dedique}{#1}}
\newcommand{\addBanca}[1]{\@addToDocVar{banca}{#1}}
%==================================================================
\def\frontpages{
	\begin{titlepage}
		\linespread{1}\selectfont
		\begin{center}
			{\@institution}\par {\@campus}\par 
			\vspace*{2cm}\par
			\@autores\par 
			\vspace*{4.3cm}\par
			\textbf{\MakeUppercase\@titulo}\@subtitulo\par
			\vfill \@local\\ \data
		\end{center}
	\end{titlepage}
	\newpage

	\bodygeometry

	\begingroup
		\linespread{1}\selectfont
		\begin{center}
			\@autores \par
			\vspace*{8cm} \MakeUppercase{\@titulo}\@subtitulo\par 
			\vspace{1cm}\par
			\hfill \normalsize {\parbox{8cm}{\footnotesize\@nota
			\vspace*{0.5cm}\par
			\@orientador\par
			\@coorientador}}\par
			\vfill	\@local\\ \data
		\end{center}
	\endgroup
	\newpage
}
%==================================================================
\def\printdedicatoria{
	\vspace*{\fill}
	\begin{flushright}
   		\@dedique
	\end{flushright}
}
%==================================================================
\def\printepigraphy{
	\vspace*{\fill}
	\begin{flushright}
		\@epigraphy
	\end{flushright}
}
%==================================================================
%datas
\newcommand{\data}{%
%\ifnum\the\day<10 0\fi\the\day/%
%\ifnum\the\month<10 0\fi\the\month/%
\the\year%
}
%==================================================================
%Fonte
\newcommand{\conteudofonte}{Os autores (\the\year)}

\newcommand{\fonte}[1][\conteudofonte]{

Fonte: #1%
}
%==================================================================
%seção pre listas
\newcommand{\capitulop}[1]{%
\newpage

\phantomsection\label{#1}%
\chapter*{#1}%
}
%==================================================================
%Tabelas py
\@ifpackageloaded{booktabs}{
	\typeout{Booktabs already loaded}
}{%
	\typeout{Emulating booktabs commands}
	\newcommand{\toprule}{\noalign{\hrule height 2.2pt}}
	\newcommand{\midrule}{\hline}
	\newcommand{\cmidrule}[1]{\cline{#1}}
	\newcommand{\bottomrule}{\noalign{\hrule height 2.2pt}}
}
%==================================================================
%referencias
\newcommand{\makeref}[1]{%
\begingroup
\linespread{1}\selectfont
\chapter{#1}%
\printbibliography[heading=none]%
\endgroup
}
%==================================================================
%sumário
\patchcmd{\tableofcontents}{\@starttoc{toc}}{\label{toc}\@starttoc{toc}}{}{}
\pretocmd{\tableofcontents}{\phantomsection}{}{}
%==================================================================
%Deitada

\newenvironment{deitada}{%
	\newpage%
	\begin{landscape}%
}{
	\end{landscape}%
	\newpage%
}
%==================================================================
%Formatar usando Lua
\ifdefined\directlua
	\directlua{require(".Pacotes/luacmds.lua")}
	
	\newcommand{\FPorc}[1]{\luaexec{
			tex.sprint(formatar_n_casas(100*#1,2))}\%}

	\newcommand{\FInt}[1]{\luaexec{
			tex.sprint(formatar_n_casas(#1,0))}}

	\newcommand{\FCents}[1]{\luaexec{
			tex.sprint(formatar_n_casas(#1,2))}}

	\newcommand{\FMoeda}[1]{R\$ \luaexec{
			tex.sprint(formatar_n_casas(#1,2))}}

	\newcommand{\FFloat}[2]{\luaexec{
			tex.sprint(formatar_n_casas(#1,#2))}}

	\newcommand{\FTxt}[1]{\luaexec{
			tex.sprint(#1)}}
\fi

%=========================================================================================

\@ifpackageloaded{mathspec}{
	\setmathfont(Digits){Arial}%Latin Modern Math
	\setmathfont(Latin){Arial}%Fira Math
	\setmathfont(Greek){Arial}
	\setmathrm{Arial}
	%aplicar a letras gregas
	\begingroup\lccode`~=`"
		\lowercase{\endgroup
		\everymath{\let~\eu@active@quote}
		\everydisplay{\let~\eu@active@quote}
		}
}{
	%se não for carregado, não há edição
}

\renewcommand{\sin}{\mathop\mathrm{sen}\nolimits}
\renewcommand{\cos}{\mathop\mathrm{cos}\nolimits}
\renewcommand{\tan}{\mathop\mathrm{tg}\nolimits}
\renewcommand{\csc}{\mathop\mathrm{csc}\nolimits}
\renewcommand{\sec}{\mathop\mathrm{sec}\nolimits}
\renewcommand{\cot}{\mathop\mathrm{cotg}\nolimits}
\renewcommand{\arcsin}{\mathop\mathrm{sen}^{-1}\nolimits}
\renewcommand{\arccos}{\mathop\mathrm{cos}^{-1}\nolimits}
\renewcommand{\arctan}{\mathop\mathrm{tg}^{-1}\nolimits}

%=========================================================================================

\pretocmd{\document}{
	\makeatletter
		\@ifpackageloaded{todonotes}{}{
			\def\missingfigure#1{#1}
			\def\todo[#1]#2{}
		}
	\makeatother
	\usepackage[
			linktoc = all,
			hidelinks,
			%draft,
			pdfpagemode=FullScreen,
			pdftitle=\@printDocField{title},
			pdfauthor={\@printDocTable{authors}{", "}{" e "}},
			pdfcreator={Leonidas Caetano},
			pdfsubject={\@printDocField{subtitle}},
			pdfkeywords={\@printDocField{keywords}},
			]{hyperref}%links
}{}{\errmessage{Couldn't patch \string\document}}

\ifdefined\chapter \counterwithout{footnote}{chapter}\fi
\renewcommand{\theequation}{\arabic{equation}}

%=========================================================================================