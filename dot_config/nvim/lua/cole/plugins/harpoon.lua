local map = vim.keymap.set

return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local harpoon = require("harpoon")
    harpoon:setup()
    map("n", "<leader>a", function() harpoon:list():add() end)
    map("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
    for i = 1, 4 do
      map("n", "<M-" .. i .. ">", function() harpoon:list():select(i) end)
    end
  end,
}
