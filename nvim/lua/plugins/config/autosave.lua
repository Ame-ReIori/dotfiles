return {
	"Pocco81/auto-save.nvim",
	opts = {
		debounce_delay = 50,
		trigger_events = { -- See :h events
			immediate_save = { "BufLeave", "FocusLost", "InsertLeave" }, -- vim events that trigger an immediate save
			defer_save = { "InsertLeave", "TextChanged" }, -- vim events that trigger a deferred save (saves after `debounce_delay`)
			cancel_deffered_save = { "InsertEnter" }, -- vim events that cancel a pending deferred save
		},
		condition = function(buf)
			local fn = vim.fn
			local utils = require("auto-save.utils.data")

			if fn.getbufvar(buf, "&modifiable") == 1 and utils.not_in(fn.getbufvar(buf, "&filetype"), {}) then
				return true -- met condition(s), can save
			end
			return false -- can't save
		end,
	},
	config = function(_, opts)
		require("auto-save").setup(opts)
	end,
}
