--
-- MAPPINGS
--
vim.g.mapleader = " "

-- NeoTree
vim.keymap.set("n", "<leader>E", ":Neotree float reveal<CR>")
vim.keymap.set("n", "<leader>e", ":Neotree left toggle<CR>")
vim.keymap.set("n", "<leader>o", ":Neotree float git_status<CR>")

-- Navigation
vim.keymap.set("n", "<c-k>", ":wincmd k<CR>")
vim.keymap.set("n", "<c-j>", ":wincmd j<CR>")
vim.keymap.set("n", "<c-h>", ":wincmd h<CR>")
vim.keymap.set("n", "<c-l>", ":wincmd l<CR>")

-- Comments (встроенное комментирование Neovim: gc / gcc)
vim.keymap.set("n", "<leader>/", "gcc", { remap = true })
vim.keymap.set("x", "<leader>/", "gc", { remap = true })

-- Splits
vim.keymap.set("n", "|", ":vsplit<CR>")
--vim.keymap.set("n", "\\", ":split<CR>")
-- conflict with frac snippet

-- Other
vim.keymap.set("n", "<leader>w", ":w<CR>")
vim.keymap.set("n", "<leader>x", ":BufferLinePickClose<CR>")
vim.keymap.set("n", "<leader>X", ":BufferLineCloseRight<CR>")
vim.keymap.set("n", "<leader>s", ":BufferLineSortByTabs<CR>")
--vim.keymap.set("i", "jj", "<Esc>")
vim.keymap.set("n", "<leader>h", ":nohlsearch<CR>")

-- Tabs
vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>")
vim.keymap.set("n", "<s-Tab>", ":BufferLineCyclePrev<CR>")

-- Terminal
vim.keymap.set("n", "<leader>tf", ":ToggleTerm direction=float<CR>")
vim.keymap.set("n", "<leader>th", ":ToggleTerm direction=horizontal<CR>")
vim.keymap.set("n", "<leader>tv", ":ToggleTerm direction=vertical size=40<CR>")

-- Run Python files
vim.keymap.set("n", "<F5>", ":te python %<cr>")

--Delete instead of cut
vim.keymap.set("n", "dd", '"_dd')
vim.keymap.set("n", "x", '"_x')
-- Cut
vim.keymap.set("n", "'dd", "dd")
vim.keymap.set("n", "'x", "x")

-- Paste over selection without yanking the replaced text
-- (v_P кладёт заменяемый текст в black hole, регистр не меняется)
vim.keymap.set("x", "p", "P")

-- Exit terminal insert mode
vim.keymap.set('t', 'jk', [[<C-\><C-n>]],{desc = 'Exit terminal insert mode'})

--
-- PLUGINS
--

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

	-- COLOR SCHEMES --

	{ "morhetz/gruvbox" },
    {"nvim-treesitter/nvim-treesitter"},

    { "lervag/vimtex",
    lazy = false, -- VimTeX нельзя лениво загружать (ломается обратный поиск)
    init = function()
    -- Wayland без xdotool -> простой вариант Zathura.
    -- VimTeX сам запускает Zathura с -x для обратного поиска (Ctrl+клик).
    vim.g.vimtex_view_method = "zathura_simple"
    vim.g.vimtex_quickfix_open_on_warning = 0
    vim.g.vimtex_quickfix_ignore_filters = {
       'Underfull',
       'Overfull',
       'specifier changed to',
       'Token not allowed in a PDF string',
         }
    end
    },

    {
		"L3MON4D3/LuaSnip",
		-- follow latest release.
		version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
		-- install jsregexp (optional!).
		 build = "make install_jsregexp",
    },

    { "907th/vim-auto-save",
    init = function()
        vim.g.auto_save = 1
        vim.g.auto_save_silent = 1
        --vim.g.auto_save_events = { "InsertLeave", "TextChanged" }
    end,
    }, -- autosave
	{ "powerman/vim-plugin-ruscmd" }, -- Русские буквы в командах
    {
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
			"s1n7ax/nvim-window-picker",
		},
	},
    {
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
			"linrongbin16/lsp-progress.nvim",
		},
	},
    { "nvim-tree/nvim-web-devicons" },
    { "akinsho/bufferline.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },

    {
		"glepnir/dashboard-nvim",
		event = "VimEnter",
		dependencies = { { "nvim-tree/nvim-web-devicons" } },
	},
    { "nvim-telescope/telescope.nvim", version = "*", dependencies = { "nvim-lua/plenary.nvim" } },


    --- LSP servers

    {
    "mason-org/mason.nvim",
    opts = {}
    },

    { "neovim/nvim-lspconfig" },

	})

--
-- COLOR SCHEMES
--
vim.opt.termguicolors = true

function SetColor(color)
	color = color or "gruvbox"
	vim.cmd.colorscheme(color)

	-- vim.api.nvim_set_hl(0, "Normal", {bg = "none"})
	-- vim.api.nvim_set_hl(0, "NormalFloat", {bg = "none"})
	-- vim.api.nvim_set_hl(0, "ColorColumn", {bg = "none"})
	-- vim.api.nvim_set_hl(0, "LineNr", {bg = "none"})
end

--SetColor('kanagawa-wave')
SetColor("gruvbox")

--
-- BASIC CONFIGS
--
vim.opt.showmode = false
vim.opt.updatetime = 100
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.wrap = false
vim.opt.linebreak = true
vim.opt.virtualedit = "block"
vim.opt.undofile = true
vim.opt.shell = "/bin/bash"
vim.opt.colorcolumn = "69"
vim.opt.swapfile = false

--Open Terminal in the Insert Mode
vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
    pattern = { "*" },
    callback = function()
        if vim.opt.buftype:get() == "terminal" then
            vim.cmd(":startinsert")
        end
    end
})

-- Mouse
vim.opt.mouse = "a"
vim.opt.mousefocus = true

-- Line Numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Splits
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Shorter messages
vim.opt.shortmess:append("c")

-- Indent Settings
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true

-- Fillchars
vim.opt.fillchars = {
	vert = "│",
	fold = "⠀",
	eob = " ", -- suppress ~ at EndOfBuffer
	-- diff = "⣿", -- alternatives = ⣿ ░ ─ ╱
	msgsep = "‾",
	foldopen = "▾",
	foldsep = "│",
	foldclose = "▸",
}

-- Open md files with ft = tex
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.md"},
  command = "set filetype=tex"})

vim.cmd([[highlight clear LineNr]])
vim.cmd([[highlight clear SignColumn]])

-- Command :Snipr for reloading snippets from ~/.config/nvim/lua/snippets
vim.api.nvim_create_user_command("Snipr", function()
    package.loaded["mathzone"] = nil
    require("luasnip.loaders.from_lua").load({paths = "~/.config/nvim/lua/snippets/"})
    print("Snippets reloaded!")
end, {})


--- LSP servers
---
-- texlab — только LSP (автодополнение, диагностика, chktex).
-- Сборку и просмотр PDF делает VimTeX (\ll, \lv).
-- Базовые cmd/filetypes/root_markers берутся из nvim-lspconfig (lsp/texlab.lua),
-- здесь только дополняем их своими настройками.
vim.lsp.config("texlab", {
  settings = {
    texlab = {
      chktex = {
        onOpenAndSave = true, -- Проверка ошибок при открытии и сохранении
      },
    },
  },
})
vim.lsp.enable("texlab")



-- Plugins config
require("plugins.telescope")
--require("plugins.lsp")
--require("plugins.mason")
--require("plugins.cmp")
--require("plugins.nullls")
require("plugins.lualine")
--require("plugins.gitsigns")--
require("plugins.treesitter")
--require("plugins.toggleterm")
--require("plugins.outline")
--require("plugins.comments")
--require("plugins.autotag")
require("plugins.buffline")
require("plugins.neotree")
require("plugins.dashboard")
--require("plugins.whichkey")
require("plugins.luasnip")
require("plugins.autosave")
--require("plugins.tabular")
--require("plugins.vim-markdown")
