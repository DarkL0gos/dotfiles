# dotfiles

Configs for different basic programs.

## Neovim

(Almost) completely Lua-written nvim configuration, based on this 
repo: https://github.com/AlariCode/purpleschool-neovim

### LaTeX Luasnip snippets

I use nvim for the math writing mostly, so I need snippets for
fast LaTeX typing. I use snippets based on beautiful 
Gilles Castel's article https://castel.dev/post/lecture-notes-1/. 
Instead of python-based Ultisnips, I use Luasnip for the faster 
operations. 

**Frac snippets** 
There is a built-in parenthesis parser in Lua which works 
via regular expressions, so to impplement the 
Castel's expansion logic

`//	→	\frac{}{}`

`3/	→	\frac{3}{}`

`4\pi^2/	→	\frac{4\pi^2}{}`

`(1 + 2 + 3)/	→	\frac{1 + 2 + 3}{}`

`(1+(2+3)/)	→	(1 + \frac{2+3}{})`

`(1 + (2+3))/	→	\frac{1 + (2+3)}{}`

you need the following three snippets:

- Ordinary frac:

```
s(
    {  
        trig = "//",  
        snippetType = "autosnippet",
        wordTrig = false, 
        condition = in_mathzone 
    }, 
    { 
        t("\\frac{"),
        i(1),
        t("}{"),
        i(2),
        t("}")
    }
),
```

- Frac for capturing a numerator (letters, numbers, \commands, ^, _, {}, ., '):

```
s(
    {
        trig = "([%w\\^_{}%.']*[%w}%.'])/",
        wordTrig = false,
        regTrig = true,
        snippetType = "autosnippet",
        condition = in_mathzone,
    },
        fmta([[\frac{<>}{<>}]], {f(function(_, snip)
         return snip.captures[1] end),
         i(1)})
),
```

(More simpler variant here is `trig = "([^%$%s]+)/"` - it captures a string up to the first space or dollar sign).

- Frac for capturing parenthesises: 

```
s(
    {
        trig = "(%b())/",
        wordTrig = false,
        regTrig = true,
        snippetType = "autosnippet",
        condition = in_mathzone,
        priority = 1010,
    },
        fmta([[\frac{<>}{<>}]], {f(function(_, snip)
         return string.sub(snip.captures[1],2,-2) end),
         i(1)})
),
```









