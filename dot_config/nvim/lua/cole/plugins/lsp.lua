local map = vim.keymap.set

-- TypeScript 7 has its own server (tsc); older versions need ts_ls.
-- Pick whichever matches the project's node_modules.
local function uses_ts7(buf)
	local ts = vim.fs.root(buf, "node_modules/typescript/package.json")
	return ts ~= nil and not vim.uv.fs_stat(ts .. "/lib/tsserver.js")
end

return {
	"neovim/nvim-lspconfig", -- only supplies the server definitions
	config = function()
		for server, want_ts7 in pairs({ ts_ls = false, tsc = true }) do
			local base = vim.lsp.config[server]
			vim.lsp.config(server, {
				cmd = base.cmd,
				root_dir = function(buf, on_dir)
					if uses_ts7(buf) == want_ts7 then
						base.root_dir(buf, on_dir)
					end
				end,
			})
		end

		vim.lsp.enable({ "ts_ls", "tsc", "html", "cssls", "tailwindcss" })

		vim.diagnostic.config({
			severity_sort = true, -- errors before hints
			virtual_text = false,
			float = { border = "rounded", source = true },
		})

		vim.api.nvim_create_autocmd("CursorHold", {
			group = vim.api.nvim_create_augroup("cole_diagnostics", {}),
			callback = function()
				local popup = vim.b.lsp_floating_preview -- leave an open K popup alone
				if popup and vim.api.nvim_win_is_valid(popup) then
					return
				end
				vim.diagnostic.open_float({ scope = "cursor", focus = false })
			end,
		})

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("cole_lsp", {}),
			callback = function(e)
				local opts = { buffer = e.buf }
				map("n", "gd", vim.lsp.buf.definition, opts)
				map("n", "K", vim.lsp.buf.hover, opts)
				map("n", "<leader>vd", vim.diagnostic.open_float, opts)
				map("n", "<leader>vca", vim.lsp.buf.code_action, opts)
				map("n", "<leader>vrr", vim.lsp.buf.references, opts)
				map("n", "<leader>vrn", vim.lsp.buf.rename, opts)
				-- [d and ]d (previous / next diagnostic) are built in
			end,
		})
	end,
}
