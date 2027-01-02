local map = vim.keymap.set

map("n", "<leader>pv", vim.cmd.Ex) -- file explorer

map("v", "J", ":m '>+1<CR>gv=gv") -- move selected lines
map("v", "K", ":m '<-2<CR>gv=gv")

map("n", "J", "mzJ`z") -- keep the cursor put / centered
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

map("x", "<leader>p", [["_dP]]) -- paste over without losing the yank
map({ "n", "v" }, "<leader>y", [["+y]]) -- yank to system clipboard
map("n", "<leader>Y", [["+Y]])
map({ "n", "v" }, "<leader>d", [["_d]]) -- delete without yanking

map("i", "<C-c>", "<Esc>")
map("n", "<C-n>", "1Q*")
map("n", "<Esc>", function() -- drop the extra cursors
	local ns = vim.api.nvim_create_namespace("nvim.multicursor")
	vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end)

-- quickfix list: ]q / [q are built in; <C-j>/<C-k> move between panes

-- replace the word under the cursor, whole file
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
