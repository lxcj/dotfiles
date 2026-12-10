local map = vim.keymap.set

-- Clear search highlights and multicursors
map("n", "<Esc>", function()
    local ns = vim.api.nvim_create_namespace("nvim.multicursor")
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
    vim.cmd.nohlsearch()
end)

-- Add multicursors up or down
map("n", "<C-k>", "Qk")
map("n", "<C-j>", "Qj")

-- Jump past the closing character (tab out)
local closers = {
  ["]"] = true,
  [")"] = true,
  ["}"] = true,
  ["'"] = true,
  ['"'] = true,
  ["`"] = true,
}
map("i", "<Tab>", function()
  local next_char = vim.fn.getline("."):sub(vim.fn.col("."), vim.fn.col("."))
  return closers[next_char] and "<Right>" or "<Tab>"
end, { expr = true, noremap = true, replace_keycodes = true })

