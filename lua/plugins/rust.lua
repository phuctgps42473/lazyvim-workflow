-- rust.lua: Config dành riêng cho Rust trong LazyVim
return {
  -- Core Rust extras (đã enable ở LazyExtras, nhưng override để customize)
  {
    "mrcjkb/rustaceanvim",
    version = "^6", -- Pin version để ổn định
    ft = "rust", -- Chỉ load cho file Rust
    lazy = false,
  },

  -- Formatter: rustfmt autosave
  {
    "rust-lang/rust.vim",
    ft = "rust",
    init = function()
      vim.g.rustfmt_autosave = 1 -- Auto format khi save
    end,
  },

  -- Crates.nvim: Quản lý dependencies trong Cargo.toml (completion, version check)
  {
    "Saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    opts = {
      completion = { crates = { enabled = true } },
      lsp = { enabled = true, actions = true, completion = true, hover = true },
    },
  },

  -- Testing: neotest-rust với cargo-nextest (nhanh hơn cargo test)
  {
    "nvim-neotest/neotest",
    dependencies = { "rouge8/neotest-rust" }, -- Adapter cho Rust
    opts = { adapters = { "neotest-rust" } },
  },

  -- Treesitter cho syntax highlight mượt
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "rust", "ron", "toml" } }, -- Thêm toml cho Cargo
  },

  -- Mason: Install tools tự động (codelldb cho DAP, bacon nếu cần alternative linter)
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, { "codelldb", "rust-analyzer" })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        rust_analyzer = { enabled = false }, -- Tắt rust-analyzer trong lspconfig
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        rust = { "rustfmt" },
      },
      format_on_save = { timeout_ms = 500, lsp_fallback = true },
    },
  },
}
