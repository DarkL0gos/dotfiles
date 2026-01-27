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



-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
--vim.g.mapleader = " "
--vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
--require("lazy").setup({
--  spec = {
    -- import your plugins
--    { import = "plugins" },
--  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
 -- install = { colorscheme = { "habamax" } },
  -- automatically check for plugin updates
--  checker = { enabled = true },
--})
require("lazy").setup({

	-- COLOR SCHEMES --

	{ "morhetz/gruvbox" },
    {"nvim-treesitter/nvim-treesitter"},

    { "lervag/vimtex", 
    init = function()
    -- VimTeX configuration goes here, e.g.
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_quickfix_open_on_warning = 0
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
 --   config = function()
 --       require('vim-auto-save').setup{(
 --       vim.g.auto_save=1,
 --       vim.g.auto_save_silent=1,
 --       vim.g.auto_save_events = ["InsertLeave","TextChanged"])}
 --   end    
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


	})
	
	--[[
	
	
	{ "rebelot/kanagawa.nvim" },
	{ "joshdick/onedark.vim" },



	


 
	-- MISC --

	
     {'godlygeek/tabular'},
     {'preservim/vim-markdown'},


	

	--{ "cooperuser/glowbeam.nvim" },
	--{ "neovim/nvim-lspconfig" },
	--{ "hrsh7th/cmp-nvim-lsp" },
	--{ "hrsh7th/cmp-buffer" },
	--{ "hrsh7th/cmp-path" },
	--{ "hrsh7th/cmp-cmdline" },
	--{
	--	"hrsh7th/nvim-cmp",
		--opts = {
		--enabled = function()
		--   return (vim.bo.ft =! "markdown") -- and vim.bo.ft =~ "tex")
		-- end,
		--},
	--},

	--{ "lewis6991/gitsigns.nvim" },
	
	
	--{ "williamboman/mason.nvim", build = ":MasonUpdate" },
	--{ "akinsho/toggleterm.nvim", version = "*", config = true },
	--{ "jose-elias-alvarez/null-ls.nvim" },
	{ "windwp/nvim-autopairs" },
	--{ "Djancyp/outline" },
	--{ "terrortylor/nvim-comment" },
	--{ "windwp/nvim-ts-autotag" },
    --
	
	
	--{ "hrsh7th/cmp-nvim-lsp-signature-help" },
	--{
	--	"linrongbin16/lsp-progress.nvim",
	--	event = { "VimEnter" },
	--	dependencies = { "nvim-tree/nvim-web-devicons" },
	--	config = function()
	--		require("lsp-progress").setup()
	--	end,
	--},
	   })
	--{ "folke/which-key.nvim" },
	--{ "hrsh7th/vim-vsnip" },
	--{ "hrsh7th/vim-vsnip-integ" },
	--
	--
	--
	-- { "SirVer/ultisnips" },
	--{
	--	"iurimateus/luasnip-latex-snippets.nvim",
	--	dependencies = { "L3MON4D3/LuaSnip", "lervag/vimtex" },
	--	config = function()
	--		require("luasnip-latex-snippets").setup()
	-- or setup({ use_treesitter = true })
	--		require("luasnip").config.setup({ enable_autosnippets = true })
	--	end,
	--  },
	--{
	--	"folke/flash.nvim",
	--	event = "VeryLazy",
	--	---@type Flash.Config
	--	opts = {},
	--	keys = {
	--		{
	--			"s",
	--			mode = { "n", "x", "o" },
	--			function()
	--				require("flash").jump({
	--					search = {
	--						mode = function(str)
	--							return "\\<" .. str
	--						end,
	--					},
	--				})
	--			end,
	--			desc = "Flash",
	--		},
	--		{
	--			"S",
	--			mode = { "n", "o", "x" },
	--			function()
	--				require("flash").treesitter()
	--			end,
	--			desc = "Flash Treesitter",
	--		},
	--		{
	--			"r",
	--			mode = "o",
	--			function()
	--				require("flash").remote()
	--			end,
	--			desc = "Remote Flash",
	--		},
	--		{
	--			"R",
	--			mode = { "o", "x" },
	--			function()
	--				require("flash").treesitter_search()
	--			end,
	--			desc = "Flash Treesitter Search",
	--		},
	--		{
	--			"<c-s>",
	--			mode = { "c" },
	--			function()
	--				require("flash").toggle()
	--			end,
	--			desc = "Toggle Flash Search",
	--		},
	--	},
	--},
--]]
