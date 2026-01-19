return {
	"stevearc/conform.nvim",
	event = { "BufReadPost", "BufNewFile", "BufWritePre" },
	config = function()
		require("conform").setup({
			formatters_by_ft = {
				lua = { "stylua" },
				-- -- Conform will run multiple formatters sequentially
				python = { "isort", "black" },
				-- -- You can customize some of the format options for the filetype (:help conform.format)
				-- rust = { "rustfmt", lsp_format = "fallback" },
				-- -- Conform will run the first available formatter
				-- javascript = { "prettierd", "prettier", stop_after_first = true },
				bzl = { "buildifier" },
				rust = { "rustfmt" },
			},
			-- format_on_save = {
			-- 	-- These options will be passed to conform.format()
			-- 	timeout_ms = 500,
			-- 	lsp_format = "fallback",
			-- },
		})
		vim.keymap.set(
			"n",
			"<leader>m",
			"<cmd>lua require('conform').format({ lsp_format = 'fallback' })<cr>",
			{ desc = "format current buffer" }
		)

		vim.api.nvim_create_autocmd("BufLeave", {
			callback = function(event)
				local buf = event.buf
				require("conform").format({ bufnr = buf })
			end,
		})
	end,
}
