vim.g.loaded_nvim_dir_plugin = true -- use only netrw for folders
vim.g.mapleader = " "
vim.g.netrw_banner = 0

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 2 -- Primeagen uses 4; 2 is the JS/TS norm. An .editorconfig wins
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.hlsearch = false
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes:2" -- room for a git mark and an error on one line
vim.opt.updatetime = 50
vim.opt.colorcolumn = "80"
