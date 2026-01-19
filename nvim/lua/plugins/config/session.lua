return {
	"rmagatti/auto-session",
	config = function()
		require("auto-session").setup({
			session_lens = {
				previewer = false,
			},
		})

		local keymap = vim.keymap

		keymap.set("n", "<leader>fs", ":Telescope session-lens<cr>", { desc = "Telescope session list" })
	end,
}
