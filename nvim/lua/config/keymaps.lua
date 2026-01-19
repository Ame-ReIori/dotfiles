-- Global Keymap File
-- Setting keymaps irrelavant to plugins
-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local keymap = vim.keymap

local function switch_wrap()
  local state = vim.opt.wrap:get()
  if state then
    vim.opt.wrap = false
  else
    vim.opt.wrap = true
  end
end

-- Switch wrap
keymap.set({ "n", "v", "x" }, "<leader>w", switch_wrap, { noremap = true, silent = true, desc = "Switch wrap mode" })

-- Esc in insert mode
keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode with jk" })
keymap.set("i", "jj", "<Esc>", { desc = "Exit insert mode with jj" })

-- better copy and paste
keymap.set({ "n", "v", "x" }, "<leader>y", '"+y', { noremap = true, silent = true, desc = "Yank to clipboard" })
keymap.set({ "n", "v", "x" }, "<leader>yy", '"+yy', { noremap = true, silent = true, desc = "Yank line to clipboard" })
keymap.set({ "n", "v", "x" }, "<leader>Y", '"+yy', { noremap = true, silent = true, desc = "Yank line to clipboard" })
keymap.set({ "n", "v", "x" }, "<C-a>", "gg1vG$", { noremap = true, silent = true, desc = "Select all" })
keymap.set({ "n", "v", "x" }, "<leader>p", '"+p', { noremap = true, silent = true, desc = "Paste from clipboard" })
keymap.set(
  "i",
  "<D-p>",
  "<C-r>+",
  { noremap = true, silent = true, desc = "Paste from clipboard from within insert mode" }
)
keymap.set(
  "x",
  "<leader>P",
  '"_dP',
  { noremap = true, silent = true, desc = "Paste over selection without erasing unnamed register" }
)

-- jump over bracket and quote and any pairs, theoretically
keymap.set("i", "<C-h>", function()
  vim.cmd("stopinsert")
  vim.api.nvim_feedkeys("ha", "n", true)
end, { noremap = true, silent = true, desc = "Jump left over bracket or any closing pairs" })

keymap.set("i", "<C-l>", function()
  vim.cmd("stopinsert")
  vim.api.nvim_feedkeys("la", "n", true)
end, { noremap = true, silent = true, desc = "Jump right over bracket or any closing pairs" })

-- Move to window using the <ctrl> hjkl keys
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- Resize window using <ctrl> arrow keys
-- keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
-- keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
-- keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
-- keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- Move Lines
keymap.set("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
keymap.set("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
keymap.set("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
keymap.set("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
keymap.set("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
keymap.set("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- splits
keymap.set("n", "<leader>sv", ":vsplit<cr>", { desc = "Create a vertical split" })
keymap.set("n", "<leader>sx", ":split<cr>", { desc = "Create a horizonal split" })
keymap.set("n", "<leader>sd", ":bp|bd #<cr>", { desc = "Delete current buffer without close window" })

-- buffers
-- keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
-- keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
-- keymap.set("n", "[b", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
-- keymap.set("n", "]b", "<cmd>bnext<cr>", { desc = "Next Buffer" })
-- keymap.set("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
-- keymap.set("n", "<leader>`", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
