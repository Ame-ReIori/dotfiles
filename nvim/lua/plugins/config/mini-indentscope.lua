return {
	"echasnovski/mini.indentscope",
	version = "*",
	config = function()
		require("mini.indentscope").setup({
			-- Draw options
			draw = {
				-- Delay (in ms) between event and start of drawing scope indicator
				delay = 0,
				animation = function(s, n)
					return 0
				end,
				-- Symbol priority. Increase to display on top of more symbols.
				priority = 2,
			},
			options = {
				indent_at_cursor = true,
			},
			symbol = "▏",
		})

		-- disable indentscope in some filetypes
		vim.api.nvim_create_autocmd({ "VimEnter", "BufWinEnter" }, {
			group = Augroup("disable_indentscope"),
			callback = function()
				local exclude_filetypes = { "help", "alpha" }
				if vim.tbl_contains(exclude_filetypes, vim.o.filetype) then
					vim.b.miniindentscope_disable = true
				end
			end,
		})
	end,
}
