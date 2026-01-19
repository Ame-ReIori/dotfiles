return {
	"rcarriga/nvim-notify",
	config = function()
    local opts = {
			fps = 60,
			render = "wrapped-default",
			stages = "slide",
      top_down = false,
    }
		require("notify").setup(opts)

		vim.notify = require("notify")

		vim.keymap.set("n", "<leader>fn", ":Telescope notify<cr>", { desc = "Telescope notifications" })
	end,
}
