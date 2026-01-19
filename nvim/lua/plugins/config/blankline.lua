return {
	"lukas-reineke/indent-blankline.nvim",
	event = { "BufReadPost", "BufNewFile", "BufWritePre" },
	main = "ibl",
	config = function()
		require("ibl").setup({
			scope = {
				enabled = true,
				show_start = false,
				show_end = false,
			},
			indent = {
				-- char = "│",
				-- tab_char = "║",
				smart_indent_cap = false,
			},
		})
	end,
}
