-- ============================================================
--  core/theme.lua — vscode.nvim (dark) + lualine
-- ============================================================

-- ── vscode.nvim ──────────────────────────────────────────────
local ok, vscode = pcall(require, "vscode")
if not ok then
  vim.notify("vscode.nvim not installed — run :PackerSync", vim.log.levels.WARN)
  return
end

-- Dark theme
vim.o.background = "dark"

local c = require("vscode.colors").get_colors()

vscode.setup({
  -- ── Style ─────────────────────────────────────────────────
  style = "dark",

  -- ── Options ───────────────────────────────────────────────
  transparent         = false,   -- set true if your terminal is transparent
  italic_comments     = true,    -- italic comments ✓
  italic_inlayhints   = true,
  underline_links     = true,
  disable_nvimtree_bg = true,
  terminal_colors     = true,

  -- ── Color overrides ───────────────────────────────────────
  -- Uncomment and adjust to tweak individual palette colours.
  -- Full list: ~/.local/share/nvim/site/pack/packer/start/vscode.nvim/lua/vscode/colors.lua
  color_overrides = {
    -- vscLineNumber = "#858585",
  },

  -- ── Highlight group overrides ─────────────────────────────
  -- Uses the same table as vim.api.nvim_set_hl().
  -- Reference palette colours via `c.vsc*` variables above.
  group_overrides = {
    -- Example: custom cursor colours
    -- Cursor = { fg = c.vscDarkBlue, bg = c.vscLightGreen, bold = true },
  },
})

-- Apply the colorscheme
vim.cmd.colorscheme("vscode")

-- ── Lualine ──────────────────────────────────────────────────
local lualine_ok, lualine = pcall(require, "lualine")
if not lualine_ok then
  vim.notify("lualine not installed — run :PackerSync", vim.log.levels.WARN)
  return
end

lualine.setup({
  options = {
    theme                = "vscode",
    globalstatus         = true,       -- single bar at the very bottom ✓
    component_separators = { left = "", right = "" },  -- thin slant
    section_separators   = { left = "", right = "" },  -- filled slant ✓
  },

  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_c = { { "filename", path = 1 } },   -- relative path
    lualine_x = { "encoding", "fileformat", "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },

  inactive_sections = {
    lualine_c = { "filename" },
    lualine_x = { "location" },
  },

  extensions = { "nvim-tree", "trouble", "quickfix" },
})
