local map = vim.keymap.set

return {
  "stevearc/conform.nvim",
  config = function()
    local web = { "prettier" }
    require("conform").setup({
      formatters_by_ft = {
        javascript = web,
        javascriptreact = web,
        typescript = web,
        typescriptreact = web,
        html = web,
        css = web,
        json = web,
        lua = { "stylua" },
      },

      format_on_save = { timeout_ms = 5000 },
    })
    map("n", "<leader>f", function()
      require("conform").format()
    end)
  end,
}
