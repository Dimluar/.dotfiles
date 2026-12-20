vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.netrw_banner = 0
vim.g.netrw_winsize = 24
vim.g.netrw_liststyle = 3
vim.g.netrw_browse_split = 4

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "80"

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.inccommand = "split"

local undodir = vim.fn.stdpath("data") .. "/undo-dir"
if not vim.fn.isdirectory(undodir) then
  vim.fn.mkdir(undodir, "p")
end

vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undodir = undodir
vim.opt.undofile = true
vim.opt.autoread = true
vim.opt.autowrite = false
vim.opt.path:append("**")

vim.opt.syntax = "enable"
vim.opt.termguicolors = true

vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.wildoptions = "pum,fuzzy"
vim.opt.complete:append("o")
vim.opt.completeopt = "menuone,noselect,fuzzy"
vim.opt.autocomplete = true
vim.opt.pumblend = 0
vim.opt.pumborder = "rounded"
vim.opt.pumheight = 8
vim.opt.winblend = 0
vim.opt.winborder = "rounded"

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.encoding = "UTF-8"
vim.opt.conceallevel = 0
vim.opt.concealcursor = ""

vim.opt.virtualedit = "block"
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

vim.opt.wrap = false
vim.opt.mouse = "a"
vim.opt.confirm = true
vim.opt.showmode = false
vim.opt.fillchars = "eob: "
vim.opt.backspace = "indent,eol,start"
vim.opt.cmdheight = 1
vim.opt.guicursor = ""
vim.opt.autochdir = false
vim.opt.errorbells = false
vim.opt.clipboard:append("unnamedplus")
vim.opt.grepprg = "rg --vimgrep --smart-case --hidden --glob '!.git' --glob '!build'"
