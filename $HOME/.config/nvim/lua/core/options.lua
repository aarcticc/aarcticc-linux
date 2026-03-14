-- ============================================================
--  core/options.lua — Global Neovim settings
-- ============================================================

local opt = vim.opt

-- UI
opt.number         = true          -- show line numbers
opt.relativenumber = true          -- relative line numbers
opt.cursorline     = true          -- highlight current line
opt.signcolumn     = "yes"         -- always show sign column
opt.scrolloff      = 8             -- keep 8 lines visible above/below cursor
opt.termguicolors  = true          -- 24-bit colour (required for theme)
opt.showmode       = false         -- mode shown by lualine instead
opt.cmdheight = 0                   -- hides the native command line row interily

-- Indentation
opt.tabstop        = 2
opt.shiftwidth     = 2
opt.expandtab      = true
opt.smartindent    = true

-- Search
opt.ignorecase     = true
opt.smartcase      = true
opt.hlsearch       = false         -- clear highlights after search

-- Files
opt.undofile       = true          -- persistent undo
opt.swapfile       = false
opt.backup         = false

-- Splits
opt.splitbelow     = true
opt.splitright     = true

-- Performance
opt.updatetime     = 250
opt.timeoutlen     = 300

-- Statusline — single bar pinned to the very bottom (required for lualine globalstatus)
opt.laststatus     = 3
