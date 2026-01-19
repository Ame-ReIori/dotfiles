return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	event = { "BufReadPost", "BufNewFile", "BufWritePre" },
	config = function()
    local support_lang = { "cpp", "python", "rust" }
    require("nvim-treesitter").install(support_lang)

		vim.api.nvim_create_autocmd("FileType", {
      group = Augroup("enable_treesitter"),
			pattern = support_lang,
			callback = function()
				vim.treesitter.start()
				vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
