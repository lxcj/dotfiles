return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "macchiato",
      no_italic = true,
    },
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    build = ":TSUpdate | TSInstallAll",
    opts = function()
      return require "configs.treesitter"
    end,
  },

  {
    "ibhagwan/fzf-lua",
    opts = function()
      return require "configs.fzf-lua"
    end,
  },

  {
    "lewis6991/gitsigns.nvim",
  },

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },

  {
    "abecodes/tabout.nvim",
    lazy = false,
    config = function()
      require("tabout").setup {}
    end,
  },
}
