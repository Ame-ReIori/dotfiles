return {

	"folke/trouble.nvim",
	event = { "BufReadPost", "BufNewFile", "BufWritePre" },
	cmd = { "Trouble" },
	config = function()
		local keymap = vim.keymap

		keymap.set("n", "<leader>xx", ":Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
		keymap.set(
			"n",
			"<leader>xb",
			":Trouble diagnostics toggle filter.buf=0<cr>",
			{ desc = "Buffer Diagnostics (Trouble)" }
		)
		keymap.set("n", "<leader>cs", ":Trouble symbols toggle focus=false<cr>", { desc = "Symbols (Trouble)" })
		keymap.set(
			"n",
			"<leader>cl",
			":Trouble lsp toggle focus=false win.position=right<cr>",
			{ desc = "LSP Definitions / references / ... (Trouble)" }
		)
		keymap.set("n", "<leader>xL", ":Trouble loclist toggle<cr>", { desc = "Location List (Trouble)" })
		keymap.set("n", "<leader>xQ", ":Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })

		require("trouble").setup()
	end,
}
