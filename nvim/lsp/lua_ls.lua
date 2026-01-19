return {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
  root_dir = function(bufnr, on_dir)
    local lazydev = require("lazydev")
    lazydev.setup()
    local ws = lazydev.find_workspace(bufnr)
    if ws ~= nil then
      return on_dir(ws)
    end
    return on_dir(nil)
  end,
	root_markers = { ".luarc.json", ".luarc.jsonc" },
	settings = {
		Lua = {
			hint = { enable = true },
			telemetry = { enable = false },
			diagnostics = { globals = { "vim" } },
			workspace = { checkThirdParty = false },
		},
	},
}
