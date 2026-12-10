local fzf = require("fzf-lua")
local map = vim.keymap.set

map("n", "<leader>f", function() fzf.files() end, { desc = "Open file picker" })
map("n", "<leader>b", function() fzf.buffers() end, { desc = "Open buffer picker" })
map("n", "<leader>d", function() fzf.quickfix() end, { desc = "Open quickfix list" })
map("n", "<leader>s", function() fzf.treesitter() end, { desc = "Open symbol picker" })
map("n", "<leader>a", function() fzf.lsp_code_actions() end, { desc = "Code actions" })
map("n", "<leader>/", function() fzf.live_grep() end, { desc = "Global search in workspace folder" })
map("n", "<leader>g", function() fzf.grep_curbuf() end, { desc = "Global search in workspace folder" })
map("n", "<leader>?", function() fzf.commands() end, { desc = "Search commands" })

return {
  winopts = { border = "single", preview = { border = "single" } },
  files = { file_icons = false, },
  defaults = { formatter = "path.dirname_first" }, -- Grey-out path before filename
  keymap = { fzf = { ["alt-a"] = "toggle-all" } },
}

