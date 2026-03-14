-- ============================================================
--  plugins.lua — Packer bootstrap + plugin declarations
-- ============================================================

local install_path = vim.fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"

if vim.fn.empty(vim.fn.glob(install_path)) > 0 then
  vim.notify("Bootstrapping packer.nvim…", vim.log.levels.INFO)
  PACKER_BOOTSTRAP = vim.fn.system({
    "git", "clone", "--depth", "1",
    "https://github.com/wbthomason/packer.nvim",
    install_path,
  })
  vim.cmd("packadd packer.nvim")
end

vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "plugins.lua",
  command = "source <afile> | PackerSync",
  desc    = "Auto-sync packer when plugins.lua is saved",
})

local ok, packer = pcall(require, "packer")
if not ok then
  vim.notify("packer.nvim not found — run :PackerSync", vim.log.levels.WARN)
  return
end

packer.startup({
  function(use)

    use "wbthomason/packer.nvim"

    -- ── Theme ────────────────────────────────────────────────
    use "Mofiqul/vscode.nvim"

    -- ── Status line ──────────────────────────────────────────
    use {
      "nvim-lualine/lualine.nvim",
      requires = { "nvim-tree/nvim-web-devicons", opt = true },
    }

    use {
      "folke/noice.nvim",       -- pop-up vommand line
      requires = {
        "MunifTanjim/nui.nvim",
        "rcarriga/nvim-notify", }, -- notification
    }

    -- ── Treesitter ───────────────────────────────────────────
    use {
      "nvim-treesitter/nvim-treesitter",
      run = ":TSUpdate",
    }

    -- ── LSP ──────────────────────────────────────────────────
    use "neovim/nvim-lspconfig"             -- LSP configurations
    use "williamboman/mason.nvim"           -- LSP server installer UI
    use "williamboman/mason-lspconfig.nvim" -- bridges mason ↔ lspconfig

    -- ── Completion ───────────────────────────────────────────
    use "hrsh7th/nvim-cmp"             -- completion engine
    use "hrsh7th/cmp-nvim-lsp"         -- LSP source for cmp
    use "hrsh7th/cmp-buffer"           -- buffer words source
    use "hrsh7th/cmp-path"             -- filesystem path source
    use "hrsh7th/cmp-cmdline"          -- command-line source
    use "L3MON4D3/LuaSnip"             -- snippet engine
    use "saadparwaiz1/cmp_luasnip"     -- snippet source for cmp
    use "rafamadriz/friendly-snippets" -- VS Code snippet collection

    -- ── File tree ────────────────────────────────────────────
    use {
      "nvim-tree/nvim-tree.lua",
      requires = { "nvim-tree/nvim-web-devicons" },
    }

    if PACKER_BOOTSTRAP then
      require("packer").sync()
    end
  end,

  config = {
    display = {
      open_fn = function()
        return require("packer.util").float({ border = "rounded" })
      end,
    },
  },
})
