local map = vim.keymap.set

return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local builtin = require("telescope.builtin")
    map("n", "<leader>pf", builtin.find_files)
    map("n", "<C-p>", builtin.git_files)
    map("n", "<leader>ps", builtin.live_grep) -- search text in the project
    map("n", "<leader>pws", builtin.grep_string) -- word under cursor
    map("n", "<leader>vh", builtin.help_tags)
    map("n", "<leader>pb", builtin.buffers)
  end,
}
