%=========================================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{BeamerBR}[2026/12/11 A beamer class]

\DeclareOption{booktabs}{\def\@bktbspkg{\RequirePackage{booktabs}}}
\DeclareOption{chemfig}{\def\@chmfgpkg{\RequirePackage{chemfig}}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax
\LoadClass{beamer}

%=========================================================================================
%pacotes
\RequirePackage[english,brazilian]{babel}%Pacote BR

%==================================================================
\RequirePackage{mathtools}%equações matematicas
\RequirePackage{amsfonts}%letras matematicas
\RequirePackage{siunitx}\sisetup{detect-all}%Unidades
\RequirePackage{polynom}%divisão polinomial
\ifdefined\@chmfgpkg \@chmfgpkg\fi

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
%\RequirePackage{indentfirst}%recuo 1º paragrafo
\RequirePackage{parskip}%distancia entre paragrafos

%==================================================================
\RequirePackage{calc}%operação com variaveis
\RequirePackage[section]{placeins}
\RequirePackage{float}%posição absoluta

%==================================================================
\RequirePackage{etoolbox}

%==================================================================
\ifdefined\directlua
	\RequirePackage{fontspec}%mudar fonte
	\RequirePackage{luacode}
\fi
\ifdefined\pdfoutput
	\RequirePackage{helvet}
	\renewcommand{\familydefault}{\sfdefault}%Arial
\fi
\ifdefined\XeTeXversion
	\RequirePackage{mathspec}%mudar fonte
\fi

%==================================================================
\RequirePackage{pgffor}%loop option 1 
\RequirePackage{forloop}%loop option 2

%==================================================================
\RequirePackage{appendix}

%=========================================================================================

\RequirePackage{caption}%legendas
\DeclareCaptionTextFormat{geraltext}{#1}
\DeclareCaptionLabelFormat{gerallabel}{#1\space#2}
\DeclareCaptionLabelSeparator{geralsep}{:\space}
\DeclareCaptionFont{geralfont}{\footnotesize}
\DeclareCaptionFormat{geralformat}{\bfseries#1#2#3}
\captionsetup{labelformat = gerallabel, textformat = geraltext, labelsep = geralsep, justification = centering, format = geralformat}

%=========================================================================================

%novos comandos
%==================================================================
%definemodel
\begin{luacode*}
	main_doc_meta = {}
	main_doc_meta.title = { ["title"] = "", ["abrev"] = "", ["subtitle"] = ""}
	main_doc_meta.institution = { ["name"] = "", ["abrev"] = ""}
	main_doc_meta.date = ""
	main_doc_meta.place = ""
	--
	main_doc_meta.authors = {}
	main_doc_meta.advisor = {}
	main_doc_meta.coadvisor = {}
	--
	main_doc_meta.keywords = ""
	main_doc_meta.epigraphy = ""
\end{luacode*}
%==================================================================
\newcommand{\@setDocVar}[2]{
	\luaexec{
		main_doc_meta.#1 = \luastring{#2}
	}
}

\newcommand{\@addTableToDocVar}[2]{
	\luaexec{
		for k, v in pairs(#2) do
			main_doc_meta.#1[k] = v
		end
	}
}

\newcommand{\setTitle}[3]{
	\@addTableToDocVar{title}{ {["title"] = \luastring{#2}, ["subtitle"] = \luastring{#3}, ["titleabrev"] = \luastring{"#1"}} }
}

\newcommand{\setLocal}[1]{
	\@setDocVar{place}{#1}
}

\newcommand{\setDate}[1][\today]{
	\@setDocVar{date}{#1}
}

\newcommand{\setInstitution}[2]{
	\@addTableToDocVar{institution}{ { ["institution"] = \luastring{#2}, ["institution_abrev"] = \luastring{#1} } }
}

\newcommand{\addAutor}[4]{
	\@addTableToDocVar{authors}{ { ["name"] = \luastring{#1}, ["name_abrev"] = \luastring{#2}, ["institution"] = \luastring{#3}, ["email"] = \luastring{#4} } }
}

\newcommand{\addOrientador}[4]	{
	\@addTableToDocVar{advisor}{ { ["name"] = \luastring{#1}, ["name_abrev"] = \luastring{#2}, ["institution"] = \luastring{#3}, ["email"] = \luastring{#4} } }
}

\newcommand{\addCoorientador}[4]{
	\@addTableToDocVar{coadvisor}{ { ["name"] = \luastring{#1}, ["name_abrev"] = \luastring{#2}, ["institution"] = \luastring{#3}, ["email"] = \luastring{#4} } }
}

\newcommand{\palavraschaves}[1]{
	\@setDocVar{keywords}{#1}
}

\newcommand{\epigraphy}[1]{
	\@setDocVar{epigraphy}{#1}
}
%==================================================================
\def\frontpages{
	\begin{frame}
		\titlepage
	\end{frame}
}
%==================================================================
\def\printepigraphy{
	\begin{frame}
	\centering
		\parbox{\textwidth / 2}{\luaexec{tex.sprint(main_doc_meta.epigraphy)}}
	\end{frame}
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

\newcommand{\fonte}[1][\conteudofonte]{\par Fonte: #1}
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
\newcommand{\makeref}[1]{
\section{Referências}
\begingroup
	\begin{frame}[allowframebreaks]{Referências}
	\linespread{1}\selectfont
	\printbibliography[heading=none]%
	\end{frame}
\endgroup
}
%==================================================================
%sumário
\patchcmd{\tableofcontents}{\@starttoc{toc}}{\label{toc}\@starttoc{toc}}{}{}
\pretocmd{\tableofcontents}{\phantomsection}{}{}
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
	\hypersetup{
			linktoc = all,
			hidelinks,
			%draft,
			pdfpagemode=FullScreen
	}

	\title[\directlua{ tex.sprint( main_doc_meta.title.abrev) }]
			{\directlua{ tex.sprint(main_doc_meta.title.title) }}
	\subtitle{\directlua{ tex.sprint(main_doc_meta.title.subtitle) }}

	\institute[\directlua{ tex.sprint(main_doc_meta.institution.abrev) }]
			{\directlua{ tex.sprint(main_doc_meta.institution.name) }}
	\author[\directlua{ tex.sprint( print_table( main_doc_meta.authors, ", ", " e ", function(T) return T.abrev end ) ) }]
			{\directlua{ tex.sprint( print_table( main_doc_meta.authors, ", ", " e ", function(T) return T.name end ) ) }}
	\date[\data]{\today}

	\makeatletter
		\@ifpackageloaded{todonotes}{}{
			\def\missingfigure#1{#1}
			\def\todo[#1]#2{}
		}
	\makeatother

	\hypersetup{
			pdftitle={ \directlua{ tex.sprint( main_doc_meta.title.title )} },
			pdfauthor={ \directlua{tex.sprint( print_table( main_doc_meta.authors, ", ", " e ", function(T) return T.name end ) )} },
			pdfcreator={Leonidas Caetano},
			pdfkeywords={\directlua{ tex.sprint(main_doc_meta.keywords) }}
	}
}{}{\errmessage{Couldn't patch \string\document}}

\renewcommand{\theequation}{\arabic{equation}}

%=========================================================================================