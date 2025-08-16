-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Show diagnostics
vim.diagnostic.config({
  virtual_text = false, -- disable inline diagnostics
  signs = true, -- keep signs in the gutter
  underline = true, -- underline offending code
  update_in_insert = false,
  severity_sort = true,
})
vim.o.guifont = "Maple Mono NF:h14"

-- Not copy to system clipboard
vim.opt.clipboard = ""
