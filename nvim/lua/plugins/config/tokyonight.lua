return {
	"folke/tokyonight.nvim",
	lazy = false,
	priority = 1000,
	opts = {
		style = "moon",
		styles = {
			comments = { italic = false },
			keywords = { italic = false },
			floats = "transparent",
		},
	},
	config = function(_, opts)
		require("tokyonight").load(opts)
	end,
}
