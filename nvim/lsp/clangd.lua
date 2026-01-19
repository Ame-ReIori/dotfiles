local blink = require("blink.cmp")
return {
	cmd = {
		"clangd",
		"-j=" .. 30,
		"--background-index",
		"--clang-tidy",
		"--inlay-hints",
		"--fallback-style=llvm",
		"--all-scopes-completion",
		"--completion-style=detailed",
		"--header-insertion=iwyu",
		"--header-insertion-decorators",
		"--pch-storage=memory",
	},
	filetypes = { "c", "cpp" },
	root_markers = {
		"CMakeLists.txt",
		".clangd",
		".clang-tidy",
		".clang-format",
		"compile_commands.json",
		"compile_flags.txt",
		"configure.ac",
		".git",
		vim.uv.cwd(),
	},
	capabilities = vim.tbl_deep_extend(
		"force",
		{},
		vim.lsp.protocol.make_client_capabilities(),
		blink.get_lsp_capabilities(),
		{
			fileOperations = {
				didRename = true,
				willRename = true,
			},
		}
	),
}
