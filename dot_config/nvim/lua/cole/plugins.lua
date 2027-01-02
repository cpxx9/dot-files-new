-- Installs lazy.nvim, then loads one file per plugin from plugins/
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	require("cole.plugins.colors"),
	require("cole.plugins.telescope"),
	require("cole.plugins.harpoon"),
	require("cole.plugins.tmux-navigator"),
	require("cole.plugins.vimux"),
	require("cole.plugins.vim-test"),
	require("cole.plugins.treesitter"),
	require("cole.plugins.conform"),
	require("cole.plugins.completion"),
	require("cole.plugins.lsp"),
	require("cole.plugins.gitsigns"),
	require("cole.plugins.autopairs"),
}, { change_detection = { notify = false } })
