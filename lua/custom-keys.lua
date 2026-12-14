local map = vim.keymap.set
local defaultMapOptions = { silent = true, noremap = true }

-- Clear search highlighting and multicursors on escape in normal mode
-- (the built-in key for clearing multicursors, <C-l>, is mapped to window navigation below)

local multicursor_ns = vim.api.nvim_create_namespace("nvim.multicursor")
map("n", "<esc>", function()
	vim.cmd.nohlsearch()
	vim.api.nvim_buf_clear_namespace(0, multicursor_ns, 0, -1)
end, { silent = true, desc = "Clear search highlight and multicursors" })

-- Move by screen line on wrapped text, unless a count is given

map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })
map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- Save file (insert-mode <C-s> is left as Neovim's built-in signature help)

map({ "n", "x" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Quit (LazyVim-style <leader>q group)

map("n", "<leader>qq", "<cmd>confirm qa<cr>", { desc = "Quit All" })
map("n", "<leader>qw", "<cmd>wqa<cr>", { desc = "Save All and Quit" })
map("n", "<leader>qx", "<cmd>qa!<cr>", { desc = "Quit All Without Saving" })

-- Move between windows

map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })
map("n", "<leader>wd", "<C-w>c", { desc = "Delete Window", remap = true })

-- Leave any terminal window from terminal mode (snacks terminals override these buffer-locally)

map("t", "<C-h>", "<Cmd>wincmd h<CR>", { desc = "Go to Left Window" })
map("t", "<C-j>", "<Cmd>wincmd j<CR>", { desc = "Go to Lower Window" })
map("t", "<C-k>", "<Cmd>wincmd k<CR>", { desc = "Go to Upper Window" })
map("t", "<C-l>", "<Cmd>wincmd l<CR>", { desc = "Go to Right Window" })

-- Move lines up and down

map("n", "<A-j>", "<cmd>:m .+1<CR>==", defaultMapOptions)
map("n", "<A-k>", "<cmd>:m .-2<CR>==", defaultMapOptions)
map("i", "<A-j>", "<Esc><cmd>:m .+1<CR>==gi", defaultMapOptions)
map("i", "<A-k>", "<Esc><cmd>:m .-2<CR>==gi", defaultMapOptions)
map("x", "<A-j>", ":m '>+1<CR>gv=gv", defaultMapOptions)
map("x", "<A-k>", ":m '<-2<CR>gv=gv", defaultMapOptions)
