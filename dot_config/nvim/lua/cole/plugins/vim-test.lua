-- Runs tests in a vimux pane. Open nvim from the folder with package.json.
return {
  "vim-test/vim-test",
  dependencies = { "preservim/vimux" },
  config = function()
    vim.g["test#strategy"] = "vimux"
    vim.g["test#javascript#jest#executable"] = "pnpm test" -- your package.json script

    -- saves every open file first, so the tests run what you see
    local function run(keys, cmd)
      vim.keymap.set("n", keys, "<cmd>silent! wa<CR><cmd>" .. cmd .. "<CR>")
    end
    run("<leader>tn", "TestNearest") -- the test under the cursor
    run("<leader>tf", "TestFile")
    run("<leader>ts", "TestSuite") -- plain `pnpm test`
    run("<leader>tl", "TestLast") -- same test again, from any file
  end,
}
