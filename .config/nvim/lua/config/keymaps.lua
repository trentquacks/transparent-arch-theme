-- Leader key (must be set before Lazy)
vim.g.mapleader = ","
vim.g.maplocalleader = ","

local map = vim.keymap.set

-- Spelling & Whitespace
map("n", "<leader>f", "1z=", { desc = "Fix spelling" })
map("n", "<leader>ws", ":%s/\\s\\+$//<CR>", { desc = "Trim trailing whitespace" })

-- System Clipboard
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
map({ "n", "v" }, "<leader>Y", '"+yg_', { desc = "Yank line to clipboard" })
map({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from clipboard" })
map({ "n", "v" }, "<leader>P", '"+P', { desc = "Paste before from clipboard" })

-- Move tab
map("n", "<leader>>", ":tabm +1<CR>", { desc = "Move tab right" })
map("n", "<leader><", ":tabm -1<CR>", { desc = "Move tab left" })
