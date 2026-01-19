-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
	group = Augroup("highlight_yank"),
	callback = function()
		(vim.hl or vim.highlight).on_yank()
	end,
})

-- go to last loc when opening a buffer
vim.api.nvim_create_autocmd("BufReadPost", {
	group = Augroup("last_loc"),
	callback = function(event)
		local exclude = { "gitcommit" }
		local buf = event.buf
		if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].amenvim_last_loc then
			return
		end
		vim.b[buf].amenvim_last_loc = true
		local mark = vim.api.nvim_buf_get_mark(buf, '"')
		local lcount = vim.api.nvim_buf_line_count(buf)
		if mark[1] > 0 and mark[1] <= lcount then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- open help document vertically
-- vim.api.nvim_create_autocmd("BufWinEnter", {
--   group = augroup("vertical_doc"),
--   callback = function()
--     if vim.o.filetype == 'help' then vim.cmd.wincmd("L") end
--   end
-- })
