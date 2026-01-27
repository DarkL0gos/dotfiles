local postfix = require("luasnip.extras.postfix").postfix
local in_mathzone = function()
	-- The `in_mathzone` function requires the VimTeX plugin
	return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end

-- круглые скобки отвечают за snip.capture[n]
return {

s({ trig = "tcd", snippetType = "autosnippet" }, fmta(
[[\begin{tikzcd}
<> 
\end{tikzcd}]], { i(1) })),

s({ trig = "arr", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, 
    { t("\\arrow") }),


s({ trig = "lr", condition = in_mathzone }, fmta([[\left( <> \right)]], { d(1, get_visual) })),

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

 s({ trig = "-i", name = "item", dscr = "bullet points (itemize)" },
  { t("\\item ") }
    ),

s(
		{ trig = "lr", name = "left right", dscr = "left right" }, --snippetType = "autosnippet" },
		fmt([[\left( <> \right)<>]], {
			f(function(args, snip)
				local res, env = {}, snip.env
				for _, val in ipairs(env.LS_SELECT_RAW) do
					table.insert(res, val)
				end
				return res
			end, {}),
			i(0),
		}, { delimiters = "<>" })
	),

   s(
		{ trig = "lr(", name = "left right ()", dscr = "left right", snippetType = "autosnippet" },
		fmt([[\left( <> \right)<>]], {
			f(function(args, snip)
				local res, env = {}, snip.env
				for _, val in ipairs(env.LS_SELECT_RAW) do
					table.insert(res, val)
				end
				return res
			end, {}),
			i(0),
		}, { delimiters = "<>" })
	),

    s(
		{ trig = "lr|", name = "left right||", dscr = "left right", snippetType = "autosnippet" },
		fmt([[\left| <> \right|<>]], {
			f(function(args, snip)
				local res, env = {}, snip.env
				for _, val in ipairs(env.LS_SELECT_RAW) do
					table.insert(res, val)
				end
				return res
			end, {}),
			i(0),
		}, { delimiters = "<>" })
	),
s(
		{ trig = "lang", name = "left right angle", dscr = "left right", snippetType = "autosnippet" },
		fmt([[\langle <> \rangle <>]], {
			f(function(args, snip)
				local res, env = {}, snip.env
				for _, val in ipairs(env.LS_SELECT_RAW) do
					table.insert(res, val)
				end
				return res
			end, {}),
			i(0),
		}, { delimiters = "<>" })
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
		{ trig = "pmat", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\begin{pmatrix} <> \end{pmatrix} <>]], { i(1), i(2) })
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
		{ trig = "Опред", snippetType = "autosnippet", condition = line_begin },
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
		{ trig = "Теор", snippetType = "autosnippet", condition = line_begin },
		fmta(
			[[
\begin{theorem} 
<>
\end{theorem}
\textbf{Доказательство.} <>
$\square$ \\ 
]],
			{ i(1), i(2) }
		)
	),

	s(
		{ trig = "bb", snippetType = "autosnippet", condition = in_mathzone, wordTrig = false },
		fmta([[\mathbb{<>}<>]], { i(1), i(2) })
	),

   s(
      { trig = "pac", name = "Package", snippetType = "autosnippet", condition = line_begin },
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
	-- Begin,
	s(
		{ trig = "beg", snippetType = "autosnippet" },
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
	)



	





}
