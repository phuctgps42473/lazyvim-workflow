return {
  { "folke/flash.nvim", enabled = false },

  -- add more because I don't this they are useful for rust
  -- { "blink.cmp", enabled = false }, -- Dùng completion của rustaceanvim
  -- { "williamboman/mason-lspconfig.nvim", enabled = false },
  -- { "lazydev.nvim", enabled = false }, -- Không viết Lua plugin
  -- { "noice.nvim", enabled = false }, -- Cmdline fancy không cần
  { "friendly-snippets", enabled = false }, -- Ít dùng snippets
  { "nvim-ts-autotag", enabled = false }, -- Không liên quan Rust
  { "SchemaStore.nvim", enabled = false }, -- Không liên quan Rust
  { "trouble.nvim", enabled = false }, -- Dùng inline diagnostics
  { "grug-far.nvim", enabled = false }, -- Nếu không cần search/replace
  -- { "mason-nvim-dap.nvim", enabled = false }, -- rustaceanvim tự handle DAP
  -- { "nvim-dap", enabled = false }, -- Như trên
  -- { "nvim-dap-ui", enabled = false }, -- Như trên
  -- { "nvim-dap-virtual-text", enabled = false }, -- Như trên
  -- { "nvim-nio", enabled = false }, -- neotest cần cái này
  { "catppuccin", enabled = false }, -- Giữ gruvbox
  { "tokyonight.nvim", enabled = false }, -- Như trên
}
