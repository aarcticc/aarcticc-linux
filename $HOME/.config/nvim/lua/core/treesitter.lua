-- ============================================================
--  core/treesitter.lua — Syntax highlighting & text objects
-- ============================================================

local ok, configs = pcall(require, "nvim-treesitter.configs")
if not ok then
  vim.notify("nvim-treesitter not installed — run :PackerSync", vim.log.levels.WARN)
  return
end

configs.setup({

  -- Languages to install automatically
  -- Add/remove any languages you need
  ensure_installed = {
    "lua", "vim", "vimdoc",        -- Neovim itself
    "python", "javascript",
    "typescript", "tsx",
    "html", "css", "json", "yaml",
    "markdown", "markdown_inline",
    "bash", "regex",
  },

  -- Install missing parsers automatically when opening a file
  auto_install = true,

  -- ── Highlighting ──────────────────────────────────────────
  highlight = {
    enable = true,
    -- Disable for very large files (performance)
    disable = function(_, buf)
      local max_filesize = 100 * 1024 -- 100 KB
      local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
      if ok and stats and stats.size > max_filesize then
        return true
      end
    end,
    -- Also use vim's legacy highlighting (helps some filetypes)
    additional_vim_regex_highlighting = false,
  },

  -- ── Indentation ───────────────────────────────────────────
  indent = {
    enable = true,
  },

  -- ── Incremental selection ─────────────────────────────────
  -- <CR>        expand selection to enclosing node
  -- <BS>        shrink selection back
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection    = "<CR>",
      node_incremental  = "<CR>",
      node_decremental  = "<BS>",
      scope_incremental = "<S-CR>",
    },
  },
})
