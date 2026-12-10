%=========================================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{BeamerBR}[2014/08/16 Example LaTeX class]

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

%
%\renewcommand{\labelenumi}{\alph{enumi}\hfill)}
%\renewcommand{\labelenumii}{--}
%
%\renewcommand{\labelitemi}{\textbullet}
%\renewcommand{\labelitemii}{--}
%
%\setlist[itemize,1]{align = left,
%	topsep = 0cm,
%	itemindent = .5cm+1em,
%	leftmargin = 1.5cm, 
%	labelwidth = .5cm,
%	labelsep = 1em, 
%	labelindent = 0cm, 
%	listparindent = 0.5cm+1em,
%	itemsep = 0cm,
%	parsep = \parskip
%}
%
%\setlist[enumerate,1]{align = left,
%	topsep = 0cm,
%	itemindent = .5cm+1em,
%	leftmargin = 1.5cm, 
%	labelwidth = .5cm,
%	labelsep = 1em, 
%	labelindent = 0cm, 
%	listparindent = 0.5cm+1em,
%	itemsep = 0cm,
%	parsep = \parskip
%}
%
%\setlist[enumerate,2]{align = left,
%	topsep = 0cm,
%	itemindent = .5cm+1em,  
%	leftmargin = 0cm, 
%	labelwidth = .5cm,
%	labelsep = 1em, 
%	labelindent = 0cm, 
%	listparindent = 0.5cm+1em,
%	itemsep = 0cm,
%	parsep = \parskip
%}

%=========================================================================================

%novos comandos
%==================================================================
%definemodel
\begin{luacode*}
	main_doc_meta = {}
	main_doc_meta.title = ""
	main_doc_meta.title_abrev = ""
	main_doc_meta.subtitle = ""
	main_doc_meta.institution = ""
	main_doc_meta.institution_abrev = ""
	main_doc_meta.date = ""
	main_doc_meta.place = ""
	--
	main_doc_meta.autors = {}
	main_doc_meta.autors_abrev = {}
	main_doc_meta.institutions = {}
	main_doc_meta.emails = {}
	--
	main_doc_meta.advisor = {}
	main_doc_meta.coadvisor = {}
	--
	main_doc_meta.keywords = ""
	main_doc_meta.epigraphy = ""
	--
	function juntar_lista(lista)
    	local n = #lista
    	if n == 0 then
   	    	return ""
    	elseif n == 1 then
    	    return lista[1]
    	else
        	return table.concat(lista, ", ", 1, n - 1) .. " e " .. lista[n]
    end
end
\end{luacode*}
%==================================================================
\newcommand{\setTitle}[2]{
	\luaexec{
		main_doc_meta.title = \luastring{#2}
		main_doc_meta.title_abrev = \luastring{#1}
	}
}
\newcommand{\setSubtitle}[1]{
	\luaexec{
		main_doc_meta.subtitle = \luastring{#1}
	}
}
\newcommand{\setLocal}[1]{
	\luaexec{
		main_doc_meta.place = \luastring{#1}
	}
}
\newcommand{\setInstitution}[2]{
	\luaexec{
		main_doc_meta.institution = \luastring{#2}
		main_doc_meta.institution_abrev = \luastring{#1}
	}
}

\newcommand{\addAutor}[4]{
	\luaexec{
		table.insert(main_doc_meta.autors, \luastring{#1})
		table.insert(main_doc_meta.autors_abrev, \luastring{#2})
		table.insert(main_doc_meta.institutions, \luastring{#3})
		table.insert(main_doc_meta.emails, \luastring{#4})
	}
}
\newcommand{\addOrientador}[1]	{
	\luaexec{
		table.insert(main_doc_meta.advisor, \luastring{#1})
	}
}
\newcommand{\addCoorientador}[1]{
	\luaexec{
		table.insert(main_doc_meta.coadvisor, \luastring{#1})
	}
}
\newcommand{\palavraschaves}[1]{
	\luaexec{
		main_doc_meta.keywords = \luastring{#1}
	}
}
\newcommand{\epigraphy}[1]{
	\luaexec{
		main_doc_meta.epigraphy = \luastring{#1}
	}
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

	\title[\directlua{ tex.sprint( main_doc_meta.title_abrev )}]
			{\directlua{tex.sprint(main_doc_meta.title)}}
	\subtitle{\directlua{tex.sprint(main_doc_meta.subtitle)}}
	\institute[\directlua{tex.sprint(main_doc_meta.institution_abrev)}]
			{\directlua{tex.sprint(main_doc_meta.institution)}}
	\author[\directlua{tex.sprint( juntar_lista( main_doc_meta.autors_abrev ) )}]
			{\directlua{tex.sprint( juntar_lista( main_doc_meta.autors ) )}}
	\date[\data]{\today}

	\makeatletter
		\@ifpackageloaded{todonotes}{}{
			\def\missingfigure#1{#1}
			\def\todo[#1]#2{}
		}
	\makeatother

	\hypersetup{
			pdftitle={ \directlua{ tex.sprint( main_doc_meta.title )} },
			pdfauthor={ \directlua{tex.sprint( juntar_lista( main_doc_meta.autors ) )} },
			pdfcreator={Leonidas Caetano},
			pdfkeywords={\directlua{ tex.sprint(main_doc_meta.keywords) }}
	}
}{}{\errmessage{Couldn't patch \string\document}}

\renewcommand{\theequation}{\arabic{equation}}

%=========================================================================================