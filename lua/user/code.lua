-- @brief Code user config for hammerill.nvim
--
-- Loads plugins that increase developer experience.
--
-- Assumes the plugin manager was loaded.

-- Load Git signs on the left
require("gitsigns").setup()

-- Load file tree on the left
require("nvim-tree").setup()

-- Load Treesitter syntax highlighter
-- (`main` branch: installs parsers with the `tree-sitter` CLI, highlighting
-- is Neovim's own and must be started per buffer)
require("nvim-treesitter").install({
  "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
  "bash", "cpp", "cmake", "python", "html", "css", "javascript", "typescript",
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
  callback = function(args)
    -- Fails quietly for filetypes without a parser, which keep regex syntax
    pcall(vim.treesitter.start, args.buf)
  end,
})

-- Load autocompletion plugin
-- (assuming LSP source was configured elsewhere)
local cmp = require("cmp")
local keymaps = require("user.keymaps")

cmp.setup({
  sources = {
    { name = "nvim_lsp" },
  },
  mapping = keymaps.exportCmpMapping(cmp),
})
