return {
	"neanias/everforest-nvim",
	version = false,
	lazy = false,
	priority = 1000, -- make sure to load this before all the other start plugins
	-- Optional; default configuration will be used if setup isn't called.
	config = function()
		require("everforest").setup({
			-- Your config here
			background = "hard",
			---Whether italics should be used for keywords and more.
			italics = false,
			---Disable italic fonts for comments. Comments are in italics by default, set
			---this to `true` to make them _not_ italic!
			disable_italic_comments = true,
		})
		require("everforest").load()
	end,
}
