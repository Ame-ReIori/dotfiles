local g = vim.g
local opt = vim.opt

-- disable deprecated messages
vim.deprecate = function() end

-- encoding
g.encoding = "UTF-8"
opt.fileencoding = "utf-8"

-- line number
opt.number = true -- print line number
opt.relativenumber = true -- relative line numbers

-- cursor operation
-- opt.cursorline = true -- cursorline

-- tabs and indentation
opt.tabstop = 2 -- 2 spaces for tab
opt.shiftwidth = 2 -- 2 spaces for indent width
opt.expandtab = true -- expand tabs to spaces
opt.autoindent = true -- copy indent from the current line when starting new one
opt.smartindent = true -- allow smart indent

-- wrap (but we configure it to turn on/off with keymap)
opt.wrap = false -- disable line wrap

-- search settings
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true -- if you include mixed case in your search, assume you want case-sensitive

-- colorscheme
opt.termguicolors = true -- true color support
opt.signcolumn = "yes" -- show sign column so that text doesn't shift

-- statusline style
opt.laststatus = 3
opt.showtabline = 2

-- Save undo history
opt.undofile = true
opt.undolevels = 10000

-- Minimal number of screen lines to keep above and below the cursor.
opt.scrolloff = 5
opt.sidescrolloff = 5

-- Disable mouse mode, can be useful for resizing splits for example!
opt.mouse = ""

-- Popup menu
opt.pumblend = 10 -- Popup blend
opt.pumheight = 10 -- Maximum number of entries in a popup

-- Split operations
opt.splitkeep = "screen"
opt.splitbelow = true -- put new window below current
opt.splitright = true -- put new window right of current

-- completion mode
opt.wildmode = "longest:full,full" -- Command-line completion mode

-- session
vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
-- hide cmdline
-- opt.cmdheight = 0
