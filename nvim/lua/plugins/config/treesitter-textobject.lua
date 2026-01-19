return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	branch = "main",
	event = { "BufReadPost", "BufNewFile", "BufWritePre" },
	config = function()
		require("nvim-treesitter-textobjects").setup({
			highlight = { enable = true },
			select = {
				lookahead = true,
				include_surrounding_whitespace = false,
			},
		})

		local function select_keymap(key, object)
			vim.keymap.set({ "x", "o" }, key, function()
				require("nvim-treesitter-textobjects.select").select_textobject(object, "textobjects")
			end)
		end

		select_keymap("af", "@function.outer")
		select_keymap("if", "@function.inner")
		select_keymap("ac", "@conditional.outer")
		select_keymap("ic", "@conditional.inner")
    select_keymap("al", "@loop.outer")
    select_keymap("il", "@loop.inner")
	end,
}
