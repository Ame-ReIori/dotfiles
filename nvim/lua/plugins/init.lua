return {
	-- TODO: add following plugins
	-- nvim-ufo: fold scope

	-- snacks
	-- require("plugins.config.snacks"),

	-- ui
	-- colorscheme
	require("plugins.config.tokyonight"),
	-- require("plugins.config.everforest"),
	-- dashboard
	require("plugins.config.dashboard"),

	-- editor
	-- colorful todo comment
	require("plugins.config.comment"),
	-- enhanced search
	require("plugins.config.hlslens"),
	-- status line
	require("plugins.config.lualine"),
	-- tab line
	require("plugins.config.tabby"),
	-- indent blankline, adds indentation guides to Neovim
	-- require("plugins.config.blankline"),
	require("plugins.config.mini-indentscope"),
	-- require("plugins.config.indent"),
	-- file explorer
	require("plugins.config.yazi"),
	-- telescope
	require("plugins.config.telescope"),
	-- session manager
	require("plugins.config.session"),
	-- notifications
	require("plugins.config.notification"),
	-- terminal
	require("plugins.config.terminal"),
	-- jump to anywhere
	require("plugins.config.leap"),
	-- outline
	-- require("plugins.config.outline"),
	-- require("plugins.config.aerial"),
	-- gitsign
	require("plugins.config.gitsign"),

	-- coding
	-- auto-save
	require("plugins.config.autosave"),
	-- surround
	require("plugins.config.surround"),
	-- show trouble
	require("plugins.config.trouble"),
	-- auto pairs
	require("plugins.config.autopairs"),
	-- syntax highlighting
	require("plugins.config.treesitter"),
	require("plugins.config.treesitter-textobject"),
	-- formatter
	require("plugins.config.conform"),
	-- -- lsp
	require("plugins.config.lazydev"),
	require("plugins.config.mason"),
	-- completion
	require("plugins.config.blink-cmp"),
	-- require("plugins.config.lspconfig"),
	-- require("plugins.config.fidget"),
}
