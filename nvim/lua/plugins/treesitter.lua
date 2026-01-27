require('nvim-treesitter').setup({
  -- ... other configs
  ensure_installed = { "lua", "vim", "vimdoc", "query", "latex", "python" }, -- Add lua here
  install_dir = vim.fn.stdpath('data') .. '/site',
  highlight = {
    enable = true,
    disable = { "latex", "lua"},
    additional_vim_regex_highlighting = { "latex", "markdown" },
  },
})

