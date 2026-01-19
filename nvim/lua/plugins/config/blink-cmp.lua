return {
	"saghen/blink.cmp",
	event = "InsertEnter",
	dependencies = {
		{ "L3MON4D3/LuaSnip", version = "v2.*" },
		"nvim-tree/nvim-web-devicons",
		"onsails/lspkind.nvim",
		"folke/lazydev.nvim",
	},
	version = "*",
	config = function()
		require("blink.cmp").setup({
			-- Disable cmdline
			cmdline = { enabled = false },
			keymap = {
				preset = "enter",
				["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
				["<Esc>"] = { "hide", "fallback" },
				["<CR>"] = { "accept", "fallback" },

				["<Tab>"] = { "snippet_forward", "fallback" },
				["<S-Tab>"] = { "snippet_backward", "fallback" },

				["<Up>"] = { "select_prev", "fallback" },
				["<Down>"] = { "select_next", "fallback" },
				["<C-k>"] = { "select_prev", "fallback" },
				["<C-j>"] = { "select_next", "fallback" },

				["<C-[>"] = { "scroll_documentation_up", "fallback" },
				["<C-]>"] = { "scroll_documentation_down", "fallback" },

				["<C-s>"] = { "show_signature", "hide_signature", "fallback" },
			},
			-- Default list of enabled providers defined so that you can extend it
			-- elsewhere in your config, without redefining it, due to `opts_extend`
			snippets = { preset = "luasnip" },
			sources = {
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100,
					},
					lsp = {
						transform_items = function(_, items)
							for _, item in ipairs(items) do
								if item.client_name == "clangd" then
									local index = item.label:sub(1, 1) == " " and 2 or 4
									item.label = item.label:sub(index)
								end
							end
							return items
						end,
					},
				},
				default = { "lazydev", "lsp", "path", "snippets" },
			},
			signature = { enabled = true, window = { border = "single" } },
			appearance = {
				-- Sets the fallback highlight groups to nvim-cmp's highlight groups
				-- Useful for when your theme doesn't support blink.cmp
				-- Will be removed in a future release
				use_nvim_cmp_as_default = false,
				-- Set to 'mono' for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
				-- Adjusts spacing to ensure icons are aligned
				nerd_font_variant = "mono",
			},

			completion = {
				list = { selection = { auto_insert = false } },
				keyword = { range = "prefix" },
				accept = { auto_brackets = { enabled = true } },
				documentation = { auto_show = true, auto_show_delay_ms = 50, window = { border = "single" } },
				menu = {
					border = "single",
					scrollbar = false,
					draw = {
            treesitter = { "lsp" },
						-- Aligns the keyword you've typed to a component in the menu
						align_to = "cursor", -- or 'none' to disable, or 'cursor' to align to the cursor
						-- Left and right padding, optionally { left, right } for different padding on each side
						padding = 1,
						-- Gap between columns
						gap = 1,
						columns = {
							{ "kind_icon", gap = 1 },
							{ "label", "source_name", gap = 1 },
						},
						components = {
							source_name = {
								width = { max = 30 },
								text = function(ctx)
									return ctx.source_name
								end,
								highlight = "BlinkCmpSource",
							},
						},
					},
				},
			},
		})
	end,
}
