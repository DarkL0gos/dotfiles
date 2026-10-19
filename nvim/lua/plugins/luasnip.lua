local ls = require("luasnip")
local s = ls.snippet
local f = ls.function_node
local i = ls.insert_node
local t = ls.text_node


ls.setup({
	-- keep around last snippet local to jump back (бывший history = true)
	keep_roots = true,
	link_roots = true,
	link_children = true,
	exit_roots = false,
	enable_autosnippets = true,
	-- выделить текст, нажать <C-L>, затем триггер (lr(, lr|, rang) — текст попадёт внутрь
	cut_selection_keys = "<C-L>",
})

require("luasnip.loaders.from_lua").load({ paths = {"~/.config/nvim/lua/snippets/"} })
--require("luasnip.loaders.from_lua").load({paths = "~/snippets"})

-- Expand or jump in insert mode
vim.cmd([[
imap <silent><expr> <Tab> luasnip#expand_or_jumpable() ? '<Plug>luasnip-expand-or-jump' : '<Tab>' 

"-- Jump forward through tabstops in visual mode

smap <silent><expr> <C-K> luasnip#jumpable(1) ? '<Plug>luasnip-jump-next' : '<Tab>'
]])





--ls.add_snippets("tex", { ls.parser.parse_snippet( {
  --    priority = 1000,
  --    trig = ".*%)/",
  --    name = "() frac",
  --    wordTrig = false,
  --    snippetType = "autosnippet"
   --   condition = in_mathzone,
    --  trigengine = "pattern",
    --},  vim.deepcopy(frac_node)    ) } )

 







--vim.keymap.set({ "i" }, "<C-K>", function()
--	ls.expand()
--end, { silent = true })
--vim.keymap.set({ "i", "s" }, "<C-L>", function()
--	ls.jump(1)
--end, { silent = true })
--vim.keymap.set({ "i", "s" }, "<C-J>", function()
--	ls.jump(-1)
--end, { silent = true })

--vim.keymap.set({ "i", "s" }, "<C-E>", function()
--	if ls.choice_active() then
--		ls.change
