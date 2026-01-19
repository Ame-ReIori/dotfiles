return {
	"hedyhli/outline.nvim",
	event = { "BufReadPost", "BufNewFile", "BufWritePre" },
	opts = {
		outline_window = {
			position = "left",
		},
	},
	config = function(_, opts)
    require("outline").setup(opts)
		vim.keymap.set("n", "<leader>o", "<cmd>Outline<CR>", { desc = "Toggle Outline" })
	end,
}
