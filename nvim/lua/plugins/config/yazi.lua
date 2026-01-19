return {
	"mikavilpas/yazi.nvim",
  version = "v10.3.0",
	-- event = "VeryLazy",
	cmd = { "Yazi" },
	keys = {
		{ "<leader>e", mode = { "n", "v" }, "<cmd>Yazi<cr>", desc = "Open yazi at the current file" },
		{ "<leader>cw", "<cmd>Yazi cwd<cr>", desc = "Open the file manager in nvim's working directory" },
		-- { "<c-up>", "<cmd>Yazi toggle<cr>", desc = "Resume the last yazi session" },
	},
	opts = {
		floating_window_scaling_factor = 1,
		-- if you want to open yazi instead of netrw, see below for more info
		open_for_directories = false,
		yazi_floating_window_border = "none",
		-- yazi_floating_window_border = { "▛", "▀", "▜", "▐", "▟", "▄", "▙", "▌" },
		show_hidden = true,
		keymaps = {
			show_help = "<f1>",
		},
		future_features = {
			process_events_live = false,
		},
	},
}
