return {
  "rose-pine/neovim",
  name = "rose-pine",
  priority = 1000,
  config = function()
    require("rose-pine").setup({
      styles = { italic = false, transparency = true },
      highlight_groups = {
        GitSignsAdd = { fg = "#a6da95" }, -- green
        GitSignsChange = { fg = "gold" }, -- yellow
        GitSignsDelete = { fg = "love" }, -- red
      },
    })
    vim.cmd.colorscheme("rose-pine-moon")
  end,
}
