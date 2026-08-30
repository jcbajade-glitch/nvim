require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

local opts = { noremap = true, silent = true }

map("n", "<leader>s", ":w<CR>", opts)
map("n", "<leader>q", ":q<CR>", opts)
map("n", "<leader>S", ":wa<CR>", opts)
map("n", "<leader>Q", ":qa<CR>", opts)
map("n", "<leader>v", ":vsp<CR>", opts)
map("n", "<leader>h", ":horizontal split<CR>", opts)
map("n", "<leader>H", ":nohl<CR>", opts)
-- map("n", "<leader>l", ":set wrap!<CR>", opts)
map("n", "<leader>C", "<C-w>=", opts)
map("n", "<leader>z", ":set wrap<CR>:set linebreak<CR>:set breakindent<CR>", opts)
map("n", "<leader><A-z>", ":set nowrap<CR>:set nolinebreak<CR>:set nobreakindent<CR>>", opts)
map("n", "<leader>Z", ":ZenMode<CR>:vertical resize 80<CR>", opts)
map("n", "<leader>d", vim.diagnostic.open_float, opts) -- show diagnostics for line


map("n", "<A-h>", "<C-w>h", opts)
map("n", "<A-j>", "<C-w>j", opts)
map("n", "<A-k>", "<C-w>k", opts)
map("n", "<A-l>", "<C-w>l", opts)

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "zx", "<ESC>")

map('n', 'd', '"_d', {noremap = true})
map('n', 'D', '"_D', {noremap = true})
map('n', 'c', '"_c', {noremap = true})
map('n', 'D', '"_C', {noremap = true})

-- Visual mode: d deletes without yanking
map('v', 'd', '"_d', {noremap = true})

map("n", "<A-Up>", ":resize +2<CR>", opts)
map("n", "<A-Down>", ":resize -2<CR>", opts)
map("n", "<A-Left>", ":vertical resize -2<CR>", opts)
map("n", "<A-Right>", ":vertical resize +2<CR>", opts)

map("n", "<S-l>", function() require("nvchad.tabufline").next() end, opts)
map("n", "<S-h>", function() require("nvchad.tabufline").prev() end, opts)


map("i", "zx", "<ESC>", opts)
map("v", "zx", "<ESC>", opts)
map("i", "ZX", "<ESC>", opts)
map("v", "ZX", "<ESC>", opts)

map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

map("v", "p", '"_dP', opts)

map("n", "<C-l>", "<C-d>zz", opts)
map("n", "<C-h>", "<C-u>zz", opts)

map("n", "<C-j>", "<cmd>cnext<CR>", opts)
map("n", "<C-k>", "<cmd>cprev<CR>", opts)


-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
