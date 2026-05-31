-- @brief Vim options user config for hammerill.nvim
--
-- Assumes to be loaded BEFORE the plugin manager.

-- Place 4 spaces instead of tabs
-- (do `:set shiftwidth=2` if you need to change amount of spaces)
vim.opt.shiftwidth = 4
vim.opt.tabstop = 8
vim.opt.softtabstop = 0

vim.opt.expandtab = true
vim.opt.smarttab = true

-- Relative numbers view
vim.opt.number = true
vim.opt.relativenumber = true

-- Avoid Ctrl-A / Ctrl-X inversing in cases like "2026-05-31"
vim.opt.nrformats:append("blank")
