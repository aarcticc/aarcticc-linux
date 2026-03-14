-- ============================================================
--  init.lua — Neovim entry point
-- ============================================================

require("core.options")
require("core.keymaps")
require("plugins")          -- packer bootstrap + plugin list

-- UI
require("core.theme")       -- vscode.nvim + lualine
require("core.noice")       -- commandline pop up

-- Editor features (order matters: treesitter → lsp → cmp)
require("core.treesitter")
require("core.lsp")
require("core.cmp")
require("core.nvimtree")
