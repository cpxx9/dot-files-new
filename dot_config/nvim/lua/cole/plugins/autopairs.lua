return {
	"windwp/nvim-autopairs", -- closes brackets and quotes, opens a line on Enter
	config = function()
		require("nvim-autopairs").setup()
	end,
}
