vim.g.mapleader = " "

vim.keymap.set("n", "<leader>v", vim.cmd.Oil)
vim.keymap.set("n", "<leader>w", "<CMD>write<CR>")
vim.keymap.set("n", "<leader>q", ":q<CR>")
vim.keymap.set("n", "<leader>b", "^")
vim.keymap.set("n", "<leader>e", "$")

vim.keymap.set("v", "<C-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv")

vim.keymap.set({"n", "v"}, "<leader>d", "\"_d")
vim.keymap.set({"n", "v"}, "<leader>y", "\"+y")
vim.keymap.set("n", "<leader>Y", "\"+Y")
