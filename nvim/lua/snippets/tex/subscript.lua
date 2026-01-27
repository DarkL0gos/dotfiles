local postfix = require("luasnip.extras.postfix").postfix
local in_mathzone = function()
	-- The `in_mathzone` function requires the VimTeX plugin
	return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end



-- Subscripts:
--      number subscripts
--
-- Postfixes
--      hat (\hat) 
--      bar (\overline)
--      dot (\dot) ---> мб обычный расширитель
--
--
-- FRAC
--      // -> \frac{}{}
--      number frac
--      скобочный фрак

-- круглые скобки отвечают за snip.capture[n]





return {
   
    -- Subscripts (done)


   s(
		{ trig = "^^", snippetType = "autosnippet", condition = in_mathzone, wordTrig = false },
		fmta([[^{<>}<>]], { i(1), i(2) })
	),

	s(
		{ trig = "__", snippetType = "autosnippet", condition = in_mathzone, wordTrig = false },
		fmta([[_{<>}<>]], { i(1), i(2) })
	),

   -- Number subscripts (DONE)


    s(
     { trig='([%a%)%]%}])([%d])', 
       regTrig = true, 
       name= 'auto subscript',
       condition=in_mathzone, 
       snippetType="autosnippet",
       wordTrig = false},
    fmta(
    "<>_<>",
    { 
        f(function(_, snip) return snip.captures[1] end),
        f(function(_, snip) return snip.captures[2] end) 
    }
       )
    ),
--    { condition=in_mathzone,snippetType="autosnippet",wordTrig = false }),

s({ trig='([%a%)%]%}])_([%d])([%d])', regTrig=true, 
name='auto subscript 2', dscr='auto subscript for 2+ digits', 
condition=in_mathzone,snippetType="autosnippet",wordTrig = false},
    fmta([[<>_{<><>}]],
    { f(function(_, snip) return snip.captures[1] end),
    f(function(_, snip) return snip.captures[2] end),
 f(function(_, snip) return snip.captures[3] end)  
},
    { delimiters='<>' })
    ),




 -- Postfixes
 -- Basic:
  s({ trig = "dot",  snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, 
  { t("\\dot ") }), 
  s({ trig = "conj", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false },
  fmta([[\overline{<>}<>]],{i(1),i(2)})),
  s({ trig = "vec", condition = in_mathzone, snippetType = "autosnippet", wordTrig = false },
  { t("\\vec")} ),                                     

 -- HAT : DONE
    postfix({ trig = "hat", snippetType="autosnippet" },
    {l("\\hat{" .. l.POSTFIX_MATCH .. "}")}, { condition=in_mathzone }),

-- BAR : DONE
s(
      {
         -- извлечение строки до первого пробела ИЛИ до первого доллара
        trig = "([^%$%s]+)bar",
        wordTrig = false,
        regTrig = true,
        name = "bar",
        snippetType="autosnippet",
        condition = in_mathzone,
        --priority = 100,
      },
        f(function(_, snip)
         return string.format("\\overline{%s}", snip.captures[1])
      end)       
    ),

-- FRAC


s(
      {
        trig = "(%b())/",
        wordTrig = false,
        regTrig = true,
        name = "skobkofrac",
        snippetType="autosnippet",
        condition = in_mathzone,
        priority = 1010,
      },
        fmta([[\frac{<>}{<>}]], {f(function(_, snip)
         return string.sub(snip.captures[1],2,-2) end),
         i(1)})
    ),



s({  trig = "//",  
     name = "ordinary frac",
     snippetType = "autosnippet", wordTrig = false, condition = in_mathzone }, 
{ t("\\frac{"),
  i(1),
  t("}{"),
  i(2),
  t("}")
}),

s(
      {
        --trig = "(%S+)bar", -- извлечение строки до первого пробела (S+) ИЛИ до первого доллара
        trig = "([^%$%s]+)/",
        wordTrig = false,
        regTrig = true,
        name = "ful text frac",
        snippetType="autosnippet",
        condition = in_mathzone,
        --priority = 100,
      },

        fmta([[\frac{<>}{<>}]], {f(function(_, snip)
         return snip.captures[1] end),
         i(1)})
      
    ),








}

