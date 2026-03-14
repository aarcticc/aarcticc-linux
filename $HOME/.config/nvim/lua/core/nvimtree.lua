-- ============================================================
--  core/nvimtree.lua — File explorer (nvim-tree)
-- ============================================================

-- Disable netrw (nvim's built-in explorer) — must be at the top
vim.g.loaded_netrw       = 1
vim.g.loaded_netrwPlugin = 1

require("nvim-tree").setup({

  -- ── Behaviour ─────────────────────────────────────────────
  hijack_cursor       = true,   -- keep cursor on first letter of filename
  sync_root_with_cwd  = true,   -- tree root follows your :cd changes
  reload_on_bufenter  = true,

  -- ── View ──────────────────────────────────────────────────
  view = {
    width            = 32,
    side             = "left",
    preserve_window_proportions = true,
  },

  -- ── Look ──────────────────────────────────────────────────
  renderer = {
    group_empty   = true,       -- collapse single-child folders
    highlight_git = true,
    indent_markers = {
      enable = true,
    },
    icons = {
      show = {
        file        = true,
        folder      = true,
        folder_arrow = true,
        git         = true,
      },
    },
  },

  -- ── Filters ───────────────────────────────────────────────
  filters = {
    dotfiles = false,           -- show dotfiles (toggle with H)
    custom   = { "^.git$" },    -- always hide .git folder
  },

  -- ── Git integration ───────────────────────────────────────
  git = {
    enable  = true,
    ignore  = false,            -- show git-ignored files (dimmed)
    timeout = 400,
  },

  -- ── Diagnostics (LSP) ─────────────────────────────────────
  diagnostics = {
    enable = true,
    show_on_dirs = true,
    icons = {
      error   = "",
      warning = "",
      hint    = "",
      info    = "",
    },
  },

  -- ── Actions ───────────────────────────────────────────────
  actions = {
    open_file = {
      quit_on_open    = false,  -- keep tree open when opening a file
      resize_window   = true,
      window_picker = {
        enable = true,
      },
    },
  },

  -- ── Update focused file ───────────────────────────────────
  -- Highlights and expands to the file you're currently editing
  update_focused_file = {
    enable     = true,
    update_root = false,
  },
})

-- ── Keymaps ───────────────────────────────────────────────────
local map = vim.keymap.set

map("n", "<leader>e",  "<cmd>NvimTreeToggle<CR>",   { desc = "Toggle file tree" })
map("n", "<leader>ef", "<cmd>NvimTreeFindFile<CR>", { desc = "Find current file in tree" })
map("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file tree" })
