local map = vim.keymap.set

map("n", "<esc>", function() vim.cmd.nohlsearch() end) -- Clear search highlights

map("i", ";;", "<Esc>m`A;<Esc>`'li", { desc = "Add semicolon at EOL" })
map("i", ",,", "<Esc>m`A,<Esc>`'li", { desc = "Add comma at EOL" })

-- bufferline
map("n", "<A-.>", "<cmd>BufferLineCycleNext<cr>")
map("n", "<A-,>", "<cmd>BufferLineCyclePrev<cr>")

