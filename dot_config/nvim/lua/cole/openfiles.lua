-- Open files along the top; ● means unsaved
function _G.open_files()
  local out = {}
  for _, b in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
    if b.name ~= "" and vim.fn.isdirectory(b.name) == 0 then
      local current = b.bufnr == vim.api.nvim_get_current_buf()
      local path = vim.fn.fnamemodify(b.name, ":.")
      local name = (path:match("[^/]+/[^/]+$") or path):gsub("%%", "%%%%")
      out[#out + 1] = (current and "%#TabLineSel# " or "%#TabLine# ")
        .. name
        .. (b.changed == 1 and " ●" or "")
        .. " "
    end
  end
  return table.concat(out) .. "%#TabLineFill#"
end

vim.opt.showtabline = 2
vim.opt.tabline = "%!v:lua.open_files()"
