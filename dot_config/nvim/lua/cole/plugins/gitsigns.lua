local map = vim.keymap.set

return {
  "lewis6991/gitsigns.nvim", -- git changes next to the line numbers
  config = function()
    local gs = require("gitsigns")
    gs.setup({
      sign_priority = 100, -- never hidden behind error marks
      on_attach = function(buf)
        local opts = { buffer = buf }
        map("n", "]h", function() gs.nav_hunk("next") end, opts)
        map("n", "[h", function() gs.nav_hunk("prev") end, opts)
        map("n", "<leader>hp", gs.preview_hunk, opts) -- see the old version
        map("n", "<leader>hr", gs.reset_hunk, opts) -- undo this change
        map("n", "<leader>hb", gs.blame_line, opts) -- who changed this line
      end,
    })
  end,
}
