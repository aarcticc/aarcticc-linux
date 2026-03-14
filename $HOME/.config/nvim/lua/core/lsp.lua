-- ============================================================
--  core/lsp.lua — LSP servers + Mason (auto-installer)
-- ============================================================

local ok_mason,     mason           = pcall(require, "mason")
local ok_mlsp,      mason_lspconfig = pcall(require, "mason-lspconfig")
local ok_lspconfig, lspconfig       = pcall(require, "lspconfig")
local ok_cmp,       cmp_nvim_lsp    = pcall(require, "cmp_nvim_lsp")

if not ok_mason then
  vim.notify("mason.nvim not installed — run :PackerSync", vim.log.levels.WARN)
  return
end
if not ok_mlsp then
  vim.notify("mason-lspconfig not installed — run :PackerSync", vim.log.levels.WARN)
  return
end
if not ok_lspconfig then
  vim.notify("nvim-lspconfig not installed — run :PackerSync", vim.log.levels.WARN)
  return
end

-- ── Mason: installs & manages LSP servers ────────────────────
mason.setup({
  ui = {
    border = "rounded",
    icons = {
      package_installed   = "✓",
      package_pending     = "➜",
      package_uninstalled = "✗",
    },
  },
})

-- ── Shared on_attach ─────────────────────────────────────────
local on_attach = function(_, buf)
  local map = function(keys, func, desc)
    vim.keymap.set("n", keys, func, { buffer = buf, desc = "LSP: " .. desc })
  end

  map("gd",         vim.lsp.buf.definition,     "Go to definition")
  map("gD",         vim.lsp.buf.declaration,    "Go to declaration")
  map("gr",         vim.lsp.buf.references,     "Go to references")
  map("gi",         vim.lsp.buf.implementation, "Go to implementation")
  map("K",          vim.lsp.buf.hover,          "Hover docs")
  map("<C-k>",      vim.lsp.buf.signature_help, "Signature help")
  map("<leader>rn", vim.lsp.buf.rename,         "Rename symbol")
  map("<leader>ca", vim.lsp.buf.code_action,    "Code action")
  map("<leader>f",  function()
    vim.lsp.buf.format({ async = true })
  end, "Format buffer")

  map("<leader>d", vim.diagnostic.open_float, "Show diagnostic")
  map("[d",        vim.diagnostic.goto_prev,  "Prev diagnostic")
  map("]d",        vim.diagnostic.goto_next,  "Next diagnostic")
end

-- ── Capabilities (falls back gracefully if cmp isn't ready) ──
local capabilities = ok_cmp
  and cmp_nvim_lsp.default_capabilities()
  or vim.lsp.protocol.make_client_capabilities()

-- ── Diagnostic display ───────────────────────────────────────
vim.diagnostic.config({
  virtual_text     = { prefix = "●" },
  signs            = true,
  underline        = true,
  update_in_insert = false,
  severity_sort    = true,
  float            = { border = "rounded", source = "always" },
})

-- ── Per-server custom settings ───────────────────────────────
local server_settings = {
  lua_ls = {
    settings = {
      Lua = {
        runtime     = { version = "LuaJIT" },
        diagnostics = { globals = { "vim" } },
        workspace   = {
          library         = vim.api.nvim_get_runtime_file("", true),
          checkThirdParty = false,
        },
        telemetry = { enable = false },
      },
    },
  },
  pyright = {
    settings = {
      python = { analysis = { typeCheckingMode = "basic" } },
    },
  },
}

-- ── mason-lspconfig: bridges mason ↔ lspconfig ───────────────
-- NOTE: setup_handlers() was removed in mason-lspconfig v1.
--       Handlers must be passed inside setup() so that on_attach
--       and capabilities are already defined when they are called.
mason_lspconfig.setup({
  ensure_installed = {
    "lua_ls",    -- Lua
    "pyright",   -- Python
    "ts_ls",     -- TypeScript / JavaScript
    "html",      -- HTML
    "cssls",     -- CSS
    "jsonls",    -- JSON
    "bashls",    -- Bash
  },
  automatic_installation = true,
  handlers = {
    -- Default handler — called for every installed server
    function(server_name)
      local config = vim.tbl_deep_extend(
        "force",
        { on_attach = on_attach, capabilities = capabilities },
        server_settings[server_name] or {}
      )
      lspconfig[server_name].setup(config)
    end,
  },
})
