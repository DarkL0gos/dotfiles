vim.wo.number = true
vim.wo.relativenumber = true

vim.g.did_load_filetypes = 1
vim.g.formatoptions = "qrn1"
vim.opt.showmode = false
vim.opt.updatetime = 100
vim.wo.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.wrap = false
vim.wo.linebreak = true
vim.opt.virtualedit = "block"
vim.opt.undofile = true
vim.opt.shell = "/bin/zsh"
vim.opt.colorcolumn = "69"
vim.opt.swapfile = false
--vim.opt.shellcmdflag = "/s /c"
--vim.opt.shell = --"C:\Windows\System32\WindowsPowerShell\v1.0"
--
--Use PowerShell in the Terminal mode
--vim.cmd([[
--let &shell = executable('pwsh') ? 'pwsh' : 'powershell'
--let &shellcmdflag = '-NoLogo -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();$PSDefaultParameterValues[''Out---File:Encoding'']=''utf8'';Remove-Item -Force -ErrorAction SilentlyContinue tee;'
--let &shellredir = '2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode'
--let &shellpipe  = '2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode'
--set shellquote= shellxquote=
--]])
--Open Terminal in the Insert Mode
vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
    pattern = { "*" },
    callback = function()
        if vim.opt.buftype:get() == "terminal" then
            vim.cmd(":startinsert")
        end
    end
})


-- Autosave
--
vim.g.auto_save = 1
vim.g.auto_save_silent=1
--vim.g.auto_save_events=["InsertLeave","TextChanged"]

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
