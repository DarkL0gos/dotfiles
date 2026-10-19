local postfix = require("luasnip.extras.postfix").postfix
local mz = require("mathzone")
local in_mathzone = mz.in_mathzone

local conds = require("luasnip.extras.expand_conditions")
-- круглые скобки отвечают за snip.capture[n]
return {

s({ trig = "tcd", snippetType = "autosnippet" }, fmta(
[[\begin{tikzcd}
<> 
\end{tikzcd}]], { i(1) })),

s({ trig = "arr", snippetType = "autosnippet", wordTrig = false, condition = mz.math_no_backslash }, 
    { t("\\arrow") }),

	s(
		{ trig = "case", snippetType = "autosnippet", condition = in_mathzone },
		fmta(
			[[
\begin{cases}
<> 
\end{cases}
]],
			{ i(1) }
		)
	),

 s({ trig = "-ш", name = "item", dscr = "bullet points (itemize)",snippetType = "autosnippet", condition = conds.line_begin },
  { t("\\item ") }
    ),

 s({ trig = "-i", name = "item", dscr = "bullet points (itemize)",snippetType = "autosnippet", condition = conds.line_begin },
  { t("\\item ") }
    ),


--- Left right skobki


s({ trig = "lr", condition = in_mathzone }, fmta([[\left( <> \right)]], { i(1) })),
s({ trig = "lang", condition = in_mathzone, snippetType = "autosnippet" }, fmta([[\langle <> \rangle]], { i(1) })),


   s(
		{ trig = "lr(", name = "left right ()", dscr = "left right", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\left( <> \right) <>]], { d(1, mz.get_visual), i(0) })
	),

    s(
		{ trig = "lr|", name = "left right||", dscr = "left right", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\left| <> \right|<>]], { d(1, mz.get_visual), i(0) })
	),
s(
		{ trig = "rang", name = "left right angle", dscr = "left right", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\langle <> \rangle <>]], { d(1, mz.get_visual), i(0) })
	),

-- texts, environments
	--



	s(
		{ trig = "fig" },
		fmta(
			[[
\begin{figure}[<>]
    \centering
    \input{<>} % pdf_tex
    %\includegraphics{} % png, pdf
    \caption{<>}
    \label{fig:<>}
\end{figure}
    ]],
			{ i(1, "htpb"), i(2), i(3), i(4) }
		)
	),

	s(
		{ trig = "enum" },
		fmta(
			[[
\begin{enumerate}
    \item <>
\end{enumerate}
    ]],
			{ i(1) }
		)
	),

	s(
		{ trig = "item" },
		fmta(
			[[
\begin{itemize}
    \item <>
\end{itemize}
    ]],
			{ i(1) }
		)
	),

	s(
		{ trig = "desc" },
		fmta(
			[[
\begin{description}
    \item[<>] <>
\end{description}
]],
			{ i(1), i(2) }
		)
	),

	s(
		{ trig = "beg", snippetType = "autosnippet", condition = conds.line_begin},
		fmta(
			[[
\begin{<>}
    <>
\end{<>}
<>
]],
			{
				i(1),
				i(2),
				rep(1), -- this node repeats insert node i(1)
				i(3),
			}
		)
	),



	s(
		{ trig = "Опред", snippetType = "autosnippet", condition = conds.line_begin },
		fmta(
			[[
\begin{definition} 
<>
\end{definition}
]],
			{ i(1) }
		)
	),

	s(
		{ trig = "Теор", snippetType = "autosnippet", condition = conds.line_begin },
		fmta(
			[[
\begin{theorem} 
<>
\end{theorem}
]],
			{ i(1) }
		)
	),

s(
		{ trig = "Пруф", snippetType = "autosnippet", condition = conds.line_begin },
		fmta(
			[[
\begin{proof}
<>
\end{proof}
]],
			{ i(1) }
		)
	),

	s(
		{ trig = "bb", snippetType = "autosnippet", condition = in_mathzone, wordTrig = false },
		fmta([[\mathbb{<>}<>]], { i(1), i(2) })
	),

   s(
      { trig = "pac", name = "Package", snippetType = "autosnippet", condition = conds.line_begin },
      { t("\\usepackage["),
        i(1),
        t("]{"),
        i(2),
        t("}")
      }  
    ),

	s(
		"template",
		fmta(
			[[
\documentclass[a4paper]{article}

%Общие настройки документа
%\usepackage[14pt]{extsizes}                                         %Размер шрифта
%\usepackage[left=2.5cm,right=2.5cm,top=2.5cm,bottom=3cm]{geometry}  %Поля страницы

%Настройки ссылок и гиперссылок
%\usepackage{float}
%\usepackage{graphicx}
%\usepackage{hyperref}                 
%\usepackage{xcolor}
%\definecolor{linkcolor}{HTML}{799B03} % цвет ссылок
%\definecolor{urlcolor}{HTML}{799B03}  % цвет гиперссылок
%\hypersetup{pdfstartview=FitH,linkcolor=linkcolor,urlcolor=urlcolor,colorlinks=true}
%graphicspath{{figures/}}


%Пакеты символов
%\usepackage{cmap}
\usepackage[T2A]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage[russian]{babel}           
\usepackage{amsmath,amssymb,amsfonts,amsthm}

%Новые команды 
\newtheorem{definition}{Определение}
\newtheorem{example}{Пример}
\newtheorem{zam}{Замечание}
\newtheorem{theorem}{Теорема}
%\newcommand{\pp}{\mathfrak p}
\newcommand{\li}{$\bullet$\mbox{ }}


\author{<>}
\title{<>}
\date{<>}

\begin{document}
\maketitle
%\tableofcontents
%\newpage
<>
\end{document}
]],
			{ i(1), i(2), i(3), i(4) }
		)
	),

		s(
		"basic",
		fmta(
			[[
\documentclass[a4paper]{article}

\usepackage[T2A]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage[russian]{babel}           
%\usepackage{amsmath,amssymb,amsfonts,amsthm}
\usepackage{amsmath,amsthm,amssymb,mathrsfs,stmaryrd,color}
%Новые команды 
\newtheorem{definition}{Определение}
\newtheorem{example}{Пример}
\newtheorem{zam}{Замечание}
\newtheorem{theorem}{Теорема}
%\newcommand{\pp}{\mathfrak p}
\newcommand{\li}{$\bullet$\mbox{ }}


\author{<>}
\title{<>}
\date{<>}

\begin{document}
\maketitle
%\tableofcontents
%\newpage
<>
\end{document}
]],
			{ i(1), i(2), i(3), i(4) }
		)
	),

		s(
		"basic-ams",
		fmta(
			[[
\documentclass[11pt,reqno]{amsart}

\usepackage[T2A]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage[russian]{babel}           
%\usepackage{amsmath,amssymb,amsfonts,amsthm}
\usepackage{amsmath,amsthm,amssymb,mathrsfs,stmaryrd,color}

\newtheorem{theorem}{Теорема}[section]
\newtheorem*{theorem*}{Теорема}
\newtheorem*{definition*}{Определение}
\newtheorem{proposition}[theorem]{Предложение}
\newtheorem{lemma}[theorem]{Лемма}
\newtheorem{corollary}[theorem]{Следствие}
\newtheorem{conjecture}[theorem]{Гипотеза}

\theoremstyle{definition}
\newtheorem{variant}[theorem]{Вариант}
\newtheorem{definition}[theorem]{Определение}
\newtheorem{question}[theorem]{Вопрос}
\newtheorem{remark}[theorem]{Замечание}
\newtheorem{warning}[theorem]{Предупреждение}
\newtheorem{example}[theorem]{Пример}
\newtheorem{notation}[theorem]{Обозначение}
\newtheorem{convention}[theorem]{Соглашение}
\newtheorem{construction}[theorem]{Конструкция}
\newtheorem{claim}[theorem]{Утверждение}
\newtheorem{assumption}[theorem]{Предположение}


%\newcommand{\pp}{\mathfrak p}
\newcommand{\li}{$\bullet$\mbox{ }}


\author{<>}
\title{<>}
\date{<>}

\begin{document}
\maketitle
%\tableofcontents
%\newpage
<>
\end{document}
]],
			{ i(1), i(2), i(3), i(4) }
		)
	),


    s("minimal-ams",
    fmta([[
\documentclass[11pt,reqno]{amsart}

\usepackage[T2A]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage[russian]{babel}           
%\usepackage{amsmath,amssymb,amsfonts,amsthm}
\usepackage{amsmath,amsthm,amssymb,mathrsfs,stmaryrd,color}

%\newcommand{\pp}{\mathfrak p}
\newcommand{\li}{$\bullet$\mbox{ }}

\author{<>}
\title{<>}
\date{<>}

\begin{document}
<>
\end{document}
]],
			{ i(1), i(2), i(3), i(4) }

        )
    ),


}
