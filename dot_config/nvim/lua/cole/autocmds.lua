local group = vim.api.nvim_create_augroup("cole", {})
local autocmd = vim.api.nvim_create_autocmd

autocmd("TextYankPost", {
  group = group,
  callback = function() (vim.hl.hl_op or vim.hl.on_yank)({ timeout = 40 }) end,
})

autocmd("BufWritePre", { -- strip trailing whitespace
  group = group,
  callback = function()
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})
