return {
	"nanozuki/tabby.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"nvim-lualine/lualine.nvim",
	},
	event = { "BufReadPost", "BufNewFile", "BufWritePre" },
	config = function()
		local hl_extract = require("tabby.module.highlight")

		local hl_tabline_fill = hl_extract.extract("lualine_c_normal")
		local hl_tabline = hl_extract.extract("lualine_b_normal")
		local hl_tabline_sel = hl_extract.extract("lualine_a_normal")

		require("tabby").setup({
			line = function(line)
				return {
					{
						{ " 󰊠 ", hl = { fg = hl_tabline.fg, bg = hl_tabline.bg } },
						{ " ", hl = { fg = hl_tabline.bg, bg = hl_tabline_fill.bg } },
					},
					line.tabs().foreach(function(tab)
						local hl = tab.is_current() and hl_tabline_sel or hl_tabline
						-- indicate if any of buffers in tab have unsaved changes
						local modified = false
						local win_ids = require("tabby.module.api").get_tab_wins(tab.id)
						for _, win_id in ipairs(win_ids) do
							if pcall(vim.api.nvim_win_get_buf, win_id) then
								local bufid = vim.api.nvim_win_get_buf(win_id)
								if vim.api.nvim_get_option_value("modified", { buf = bufid }) then
									modified = true
									break
								end
							end
						end
						return {
							line.sep("", hl, hl_tabline_fill),
							tab.in_jump_mode() and tab.jump_key() or tab.number(),
							tab.name(),
							modified and "",
							line.sep("", hl, hl_tabline_fill),
							hl = hl,
							margin = " ",
						}
					end),
					line.spacer(),
					line.wins().foreach(function(win)
						local hl = win.is_current() and hl_tabline_sel or hl_tabline
						return {
							line.sep("", hl, hl_tabline_fill),
							win.buf_name(),
							line.sep("", hl, hl_tabline_fill),
							hl = hl,
							margin = " ",
						}
					end),
				}
			end,
			tab_name = {
				mode = "unique",
				name_fallback = function()
					return "New File"
				end,
			},
			buf_name = {
				mode = "unique",
				name_fallback = function()
					return "New File"
				end,
			},
		})

		vim.opt.sessionoptions = "curdir,folds,globals,help,tabpages,terminal,winsize"

		local keymap = vim.keymap
		keymap.set("n", "<leader>ta", "<cmd>tabnew %<CR>", { noremap = true, desc = "Open a New Tab" })
		keymap.set("n", "<leader>td", "<cmd>tabclose<CR>", { noremap = true, desc = "Close Current Tab" })
		keymap.set("n", "<leader>tr", function()
			vim.ui.input({ prompt = "New Tab Name: " }, function(name)
				require("tabby").tab_rename(name)
			end)
		end, { noremap = true, desc = "Rename Current Tab" })

		-- window operation
		keymap.set("n", "<S-l>", "<cmd>tabn<CR>", { noremap = true, desc = "Next Tab" })
		keymap.set("n", "<S-h>", "<cmd>tabp<CR>", { noremap = true, desc = "Previous Tab" })
	end,
}
