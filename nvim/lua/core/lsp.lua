-- LSP Configuration

-- INFO: read filenames on lsp/ directory and enable those
local lsp_files = {}
local lsp_dir = vim.fn.stdpath("config") .. "/lsp/"

for _, file in ipairs(vim.fn.globpath(lsp_dir, "*.lua", false, true)) do
	-- Read the first line of the file
	local f = io.open(file, "r")
	local first_line = f and f:read("*l") or ""
	if f then
		f:close()
	end
	-- Only include the file if it doesn't start with "-- disable"
	if not first_line:match("^%-%- disable") then
		local name = vim.fn.fnamemodify(file, ":t:r") -- `:t` gets filename, `:r` removes extension
		table.insert(lsp_files, name)
	end
end

vim.lsp.enable(lsp_files)

-- Improve LSPs UI {{{
local icons = {
	Class = " ",
	Color = " ",
	Constant = " ",
	Constructor = " ",
	Enum = " ",
	EnumMember = " ",
	Event = " ",
	Field = " ",
	File = " ",
	Folder = " ",
	Function = "󰊕 ",
	Interface = " ",
	Keyword = " ",
	Method = "ƒ ",
	Module = "󰏗 ",
	Property = " ",
	Snippet = " ",
	Struct = " ",
	Text = " ",
	Unit = " ",
	Value = " ",
	Variable = " ",
}
local completion_kinds = vim.lsp.protocol.CompletionItemKind
for i, kind in ipairs(completion_kinds) do
	completion_kinds[i] = icons[kind] and icons[kind] .. kind or kind
end

-- Diagnostics {{{
local diag_config = {
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.HINT] = "",
			[vim.diagnostic.severity.INFO] = "",
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = "ErrorMsg",
			[vim.diagnostic.severity.WARN] = "WarningMsg",
		},
	},
	virtual_text = true,
	update_in_insert = false,
	underline = true,
	severity_sort = true,
	float = {
		focusable = false,
		style = "minimal",
		border = "single",
		source = "always",
		header = "",
		prefix = "",
		suffix = "",
	},
}
vim.diagnostic.config(diag_config)

vim.api.nvim_create_autocmd("LspAttach", {
	desc = "LSP actions",
	callback = function(args)
		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
		if not client then
			return
		end

		-- INFO: LSP Keymaps
		local nmap = function(keys, func, desc)
			if desc then
				desc = "LSP: " .. desc
			end
			vim.keymap.set("n", keys, func, { buffer = args.buf, noremap = true, silent = true, desc = desc })
		end

		nmap("K", vim.lsp.buf.hover, "Open hover")
		nmap("<leader>r", vim.lsp.buf.rename, "Rename")
		nmap("<leader>dr", vim.lsp.buf.references, "References")
		nmap("<leader>ca", vim.lsp.buf.code_action, "Code Action")
		nmap("gde", vim.lsp.buf.definition, "Goto Definition")
		nmap("gds", "<cmd>vs | lua vim.lsp.buf.definition()<cr>", "Goto Definition (v-split)")
		nmap("gdh", "<cmd>sp | lua vim.lsp.buf.definition()<cr>", "Goto Definition (h-split)")
	end,
})
