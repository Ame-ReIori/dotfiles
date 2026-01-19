return {
	"stevearc/aerial.nvim",
	opts = {
		layout = {
			default_direction = "left",
			placement = "edge",
		},
		manage_folds = true,
		filter_kind = {
			"Class",
			-- "Constructor",
			"Enum",
			"Function",
			"Interface",
			"Module",
			"Method",
			"Struct",
		},
		lsp = {
			-- If true, fetch document symbols when LSP diagnostics update.
			diagnostics_trigger_update = false,

			-- Set to false to not update the symbols when there are LSP errors
			update_when_errors = true,

			-- How long to wait (in ms) after a buffer change before updating
			-- Only used when diagnostics_trigger_update = false
			update_delay = 300,

			-- Map of LSP client name to priority. Default value is 10.
			-- Clients with higher (larger) priority will be used before those with lower priority.
			-- Set to -1 to never use the client.
			priority = {
				-- pyright = 10,
			},
		},
	},
	-- Optional dependencies
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	config = function(_, opts)
		require("aerial").setup(opts)
		-- You probably also want to set a keymap to toggle aerial
		vim.keymap.set("n", "<leader>o", "<cmd>AerialToggle!<CR>")
	end,
}
