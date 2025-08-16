-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

keymap.set("i", "jk", "<Esc>", opts)

keymap.set("n", "<leader>w", "<cmd>w<cr><esc>", { remap = true })

-- Next diagnostic + float
vim.keymap.set("n", "gl", function()
  vim.diagnostic.jump({ count = 1 })
  vim.diagnostic.open_float(nil, { focus = false })
end, { desc = "Next diagnostic (with float)" })

-- Prev diagnostic + float
vim.keymap.set("n", "gL", function()
  vim.diagnostic.jump({ count = -1 })
  vim.diagnostic.open_float(nil, { focus = false })
end, { desc = "Prev diagnostic (with float)" })
