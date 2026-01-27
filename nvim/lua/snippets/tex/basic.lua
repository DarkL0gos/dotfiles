--local ls = require("luasnip")
--local s = ls.snippet

-- Include this `in_mathzone` function at the start of a snippets file...
local in_mathzone = function()
	-- The `in_mathzone` function requires the VimTeX plugin
	return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end

--local LS_SELECT_RAW = require("luasnip.LS_SELECT_RAW")

local in_context = function()
	return vim.fn["vimtex#syntax#in_comment"]() == 1
end
-- Then pass the table `{condition = in_mathzone}` to any snippet you want to
-- expand only in math contexts.

local line_begin = require("luasnip.extras.expand_conditions").line_begin

local get_visual = function(args, parent)
	if #parent.snippet.env.LS_SELECT_RAW > 0 then
		return sn(nil, i(1, parent.snippet.env.LS_SELECT_RAW))
	else -- If LS_SELECT_RAW is empty, return a blank insert node
		return sn(nil, i(1))
	end
end


--function M.retrieve(is_math)
--  local utils = require("luasnip-latex-snippets.util.utils")
--  local pipe = utils.pipe

--  local s = ls.extend_decorator.apply(ls.snippet, {
--    wordTrig = false,
--    trigEngine = "pattern",
--    condition = pipe({ is_math }),
--  }) --[[@as function]]


 
  



--local f = function(args, snip)
--	local res, env = {}, snip.env
--	for _, val in ipairs(env.LS_SELECT_RAW) do
--		table.insert(res, val)
--	end
--	return res
--end
return {


	-- Greek letters (only in math mode)

	s({ trig = "alp", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, 
    { t("\\alpha") }),
	s({ trig = "bet", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\beta") }),
	s({ trig = "gam", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\gamma") }),
	s({ trig = "Gam", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\Gamma") }),
	s({ trig = "eps", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\varepsilon") }),
	s({ trig = "phi", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\varphi") }),
	s({ trig = "sig", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\sigma") }),
	s({ trig = "Sig", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\Sigma") }),
	s({ trig = "lam", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\lambda") }),
	s({ trig = "del", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\delta") }),
	s({ trig = "Del", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\Delta") }),
    s({ trig = "ome", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\omega") }),
    s({ trig = "Ome", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\Omega") }),
    s({ trig = "tau", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\tau") }),
    s({ trig = "rho", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\rho") }),
    s({ trig = "mu", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, { t("\\mu") }),

	-- Logic operators

	s({ trig = "=>", snippetType = "autosnippet", wordTrig = false }, { t("\\implies") }),
	s({ trig = "→", snippetType = "autosnippet", wordTrig = false }, { t("$\\Rightarrow$") }),
	s({ trig = "←→", snippetType = "autosnippet", wordTrig = false }, { t("$\\Righlefttarrow$") }),
	s({ trig = "==", snippetType = "autosnippet", wordTrig = false }, { t("$\\equiv$") }),
	s({ trig = "!=", snippetType = "autosnippet", wordTrig = false }, { t("$\\neq$") }),
	s({ trig = "iff", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone}, { t("\\iff") }),
    s({ trig = "::", snippetType = "autosnippet", wordTrig = false}, { t("\\colon")}),
	
    -- Functions
    s({ trig = "pi", name = "pi", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone}, {t("\\pi")}),
    s({ trig = "sin", name = "sin", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone}, {t("\\sin")}),
    s({ trig = "tan", name = "tan" , snippetType = "autosnippet", wordTrig = false, condition = in_mathzone}, {t("\\tan")}),
    s({ trig = "cos", name = "cos", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\cos")}),
    s({ trig = "exp", name = "exp", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\exp")}),
    s({ trig = "log", name = "log", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\log")}),
    s({ trig = "ln", name = "ln", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\ln")}),
    s({ trig = "lg", name = "lg", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\lg")}),

    s({ trig = "arcsin", name = "arcsin", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone}, {t("\\arcsin ")}),
    s({ trig = "arctan", name = "arctan" , snippetType = "autosnippet", wordTrig = false, condition = in_mathzone}, {t("\\arctan ")}),
    s({ trig = "arcsec", name = "arcsec", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\arcsec ")}),
    s({ trig = "asin", name = "asin", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\arcsin")}),
    s({ trig = "atan", name = "atan", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\arctan")}),
    s({ trig = "asec", name = "asec", snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, {t("\\arcsec")}),

    -- Arrows and math

	s({ trig = "rra", snippetType = "autosnippet", wordTrig = false }, { t("\\rightrightarrows") }),
	s({ trig = ">=", snippetType = "autosnippet", wordTrig = false }, { t("\\geqslant") }),
	s({ trig = "<=", snippetType = "autosnippet", wordTrig = false }, { t("\\leqslant") }),
    s({ trig = "||", snippetType = "autosnippet", wordTrig = false }, { t("\\|") }),

	s({ trig = "EE", snippetType = "autosnippet", wordTrig = false }, { t("\\exists") }),
	s({ trig = "AA", snippetType = "autosnippet", wordTrig = false }, { t("\\forall") }),
	s({ trig = "OO", snippetType = "autosnippet", wordTrig = false }, { t("\\varnothing") }),
    s({ trig = "opl", snippetType = "autosnippet", wordTrig = false }, { t("\\oplus") }),
	s({ trig = "otim", snippetType = "autosnippet", wordTrig = false }, { t("\\otimes") }),
	s({ trig = "par", snippetType = "autosnippet", wordTrig = false }, { t("\\partial") }),

	s({ trig = "RR", snippetType = "autosnippet", wordTrig = false }, { t("\\mathbb{R}") }),
	s({ trig = "QQ", snippetType = "autosnippet", wordTrig = false }, { t("\\mathbb{Q}") }),
	s({ trig = "CC", snippetType = "autosnippet", wordTrig = false }, { t("\\mathbb{C}") }),
	s({ trig = "ZZ", snippetType = "autosnippet", wordTrig = false }, { t("\\mathbb{Z}") }),
	s({ trig = "NN", snippetType = "autosnippet", wordTrig = false }, { t("\\mathbb{N}") }),

	s(
		{ trig = "cc", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false },
		{ t("\\subset ") }
	),
	s({ trig = "notin", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false }, { t("\\not\\in") }),
	s({ trig = "inn", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false }, { t("\\in ") }),
	s(
		{ trig = "set", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false },
		fmta([[\{<>\} <>]], { i(1), i(2) })
	),
    s({trig = "ooo", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false},
    { t("\\infty ")}
    ),


	s({ trig = "\\\\\\", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false }, { t("\\setminus ") }),
    s({ trig = "inv", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false }, { t("^{-1}") }),
	s({ trig = "nabl", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false }, { t("\\nabla") }),
	s({ trig = "xx", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false }, { t("\\times") }),
	s({ trig = "**", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false }, { t("\\cdot") }),

	s({ trig = "~~", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false }, { t("\\tilde") }),
	
	s(
		{ trig = "mcal", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false },
		fmta([[\mathcal{<>}<>]], { i(1), i(2) })
	),

	s(
		{ trig = "rm", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false },
		fmta([[\mathrm{<>}<>]], { i(1), i(2) })
	),

	s(
		{ trig = "mfr", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false },
		fmta([[\mathfrak{<>}<>]], { i(1), i(2) })
	),

	-- mk
	s({ trig = "mk", snippetType = "autosnippet" }, fmta([[$<>$<>]], { i(1), i(2) })),

	-- misc math
	-- s({ trig = "ld", condition = in_mathzone, snippetType = "autosnippet" }, { t("\\ldots") }),

	-- limits, prods, etc
	s(
		{ trig = "sum", snippetType = "autosnippet", condition = in_mathzone, wordTrig = false },
		fmta([[\sum\limits_{i=<>}^{<>} <>]], { i(1, "0"), i(2, "n"), i(3) })
	),

	s(
		{ trig = "int", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\int\limits_{<>}^{<>} <>]], { i(1, "a"), i(2, "b"), i(3) })
	),

	s(
		{ trig = "limm", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\lim\limits_{<>\to <>} <>]], { i(1, "x"), i(2, "\\infty"), i(3) })
	),

    s(
		{ trig = "injl", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\varinjlim <>]], { i(1) })
	),

    s(
		{ trig = "proj", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\varprojlim <>]], { i(1) })
	),

	s(
		{ trig = "limsup", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\limsup\limits_{<>\to <>} <>]], { i(1, "x"), i(2, "\\infty"), i(3) })
	),

	s(
		{ trig = "max", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\max\limits_{<>} <>]], { i(1), i(2) })
	),

	s(
		{ trig = "sup", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\sup\limits_{<>} <>]], { i(1), i(2) })
	),

	s(
		{ trig = "inf", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\inf\limits_{<>} <>]], { i(1), i(2) })
	),

	s(
		{ trig = "prod", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\prod <>]], { i(1) })
	),
--[[\prod\limits_{i=<>}^{<>} <>]]
   s(
		{ trig = "coprod", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\coprod <>]], { i(1) })
	),
--	s(
--		{ trig = "part", snippetType = "autosnippet", condition = in_mathzone },
--		fmta([[\frac{\partial <>}{\partial <>} <>]], { i(1, "F"), i(2, "x"), i(3) })
--	),

	s(
		{ trig = "sq", snippetType = "autosnippet", condition = in_mathzone, wordTrig = false },
		fmta([[\sqrt{<>} <>]], { i(1), i(2) })
	),

	s(
		{ trig = "uuu", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\bigcup\limits_{<>}^{<>} <>]], { i(1, "i\\in I"), i(2, "\\infty"), i(3) })
	),

	s(
		{ trig = "nnn", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\bigcap\limits_{<>}^{<>} <>]], { i(1, "i\\in I"), i(2, "\\infty"), i(3) })
	),

	s(
		{ trig = "pmat", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\begin{pmatrix} <> \end{pmatrix} <>]], { i(1), i(2) })
	),

	s(
		{ trig = "bmat", snippetType = "autosnippet", condition = in_mathzone },
		fmta([[\begin{bmatrix} <> \end{bmatrix} <>]], { i(1), i(2) })
	),

    ------- TEXT FEATURES  

    s({trig = "888", condition = line_begin, snippetType = "autosnippet"}, 
    --{ t("\\mathbb{N}") }
    { t("\\begin{center}***\\end{center}") }
    ),
 	s({ trig = "ии" }, fmta([[\textbf{<>}<>]], { i(1), i(2) })),
    s({ trig = "ит" }, fmta([[\textit{<>}<>]], { i(1), i(2) })),


}

















