return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({
      "javascript", "typescript", "tsx", "jsdoc", "html", "css", "json",
    })
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("cole_treesitter", {}),
      callback = function() pcall(vim.treesitter.start) end,
    })
  end,
}
