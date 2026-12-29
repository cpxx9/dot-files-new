return {
  "saghen/blink.cmp",
  version = "1.*", -- release tags ship a prebuilt binary, nothing to compile
  config = function()
    require("blink.cmp").setup({
      -- <Tab> accepts, <C-n>/<C-p> to pick another, <C-e> to close
      keymap = { preset = "super-tab" },
      sources = {
        default = { "lsp" }, -- in JS/TS this completes import paths too
        per_filetype = { html = { "lsp", "path" }, css = { "lsp", "path" } },
        -- without this, Tailwind suggestions sometimes don't show in .tsx files
        providers = { lsp = { async = true } },
      },
      cmdline = { enabled = false },
      completion = { documentation = { auto_show = true } },
    })
  end,
}
