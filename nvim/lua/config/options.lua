-- Editor options (no colorscheme here; that lives in lua/plugins/colorscheme.lua).

vim.cmd.filetype("plugin indent on")
vim.cmd.syntax("enable")

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.termguicolors = true

-- Tabs and indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.breakindent = true
