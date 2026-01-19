return {
	"akinsho/toggleterm.nvim",
	version = "*",
	opts = {

		open_mapping = [[<c-`>]],
		shade_terminals = true,
		direction = "float",
		float_opts = {
			border = "curved",
			-- like `size`, width, height, row, and col can be a number or function which is passed the current terminal
			title_pos = "center",
		},
	},
}
