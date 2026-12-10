local map = vim.keymap.set

map("n", "<esc>", function() vim.cmd.nohlsearch() end) -- Clear search highlights

-- tab out
local closers = {
  ["]"] = true,
  [")"] = true,
  ["}"] = true,
  ["'"] = true,
  ['"'] = true,
  ["`"] = true
}

map("i", "<Tab>", function()
  local next_char = vim.fn.getline("."):sub(vim.fn.col("."), vim.fn.col("."))
  return closers[next_char] and "<Right>" or "<Tab>"
end, { expr = true, noremap = true, replace_keycodes = true })

