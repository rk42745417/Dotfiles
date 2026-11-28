vim.g.mapleader = " "

-- Disable netrw for nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.tabstop = 4
vim.opt.shiftwidth = 0
vim.opt.softtabstop = -1
vim.opt.expandtab = true

vim.opt.cursorline = true
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.mouse = "n"
vim.opt.autochdir = true
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }
vim.opt.fileencodings = "ucs-bom,utf-8,cp932,gb18030,gbk,gb2312,cp936"
