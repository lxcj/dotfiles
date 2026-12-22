vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = {
    style = "minimal",
    border = "single",
    source = "if_many",
    header = "",
    prefix = "",
  },
})

vim.opt.completeopt = { "menuone", "noselect", "popup" }

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    if client ~= nil and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = false })

      vim.keymap.set("i", "<C-Space>", function()
        vim.lsp.completion.get()
      end, { buffer = args.buf, desc = "Trigger LSP completion" })
    end
  end,
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = { library = vim.api.nvim_get_runtime_file("", true) },
      telemetry = { enable = false },
    },
  },
})

local servers = {
  "bashls",
  "gopls",
  "lua_ls",
  "ruby_lsp",
  "rust_analyzer",
}
vim.lsp.enable(servers)

