local map = vim.keymap.set

return {
  "preservim/vimux", -- run commands in a tmux pane without leaving nvim
  config = function()
    vim.g.VimuxHeight = "35%"
    map("n", "<leader>vp", "<cmd>VimuxPromptCommand<CR>")
    map("n", "<leader>vl", "<cmd>VimuxRunLastCommand<CR>")
    map("n", "<leader>vi", "<cmd>VimuxInspectRunner<CR>") -- scroll its output
    map("n", "<leader>vx", "<cmd>VimuxInterruptRunner<CR>") -- send ctrl-c
    map("n", "<leader>vq", "<cmd>VimuxCloseRunner<CR>")
  end,
}
