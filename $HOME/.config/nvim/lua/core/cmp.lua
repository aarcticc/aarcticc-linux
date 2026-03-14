-- ============================================================
--  core/cmp.lua — Autocompletion (nvim-cmp)
-- ============================================================

local cmp     = require("cmp")
local luasnip = require("luasnip")

-- Load friendly-snippets (VS Code style snippet collection)
require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
  -- ── Snippet engine ──────────────────────────────────────
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },

  -- ── Window style ────────────────────────────────────────
  window = {
    completion    = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },

  -- ── Key mappings ────────────────────────────────────────
  mapping = cmp.mapping.preset.insert({
    ["<C-k>"]   = cmp.mapping.select_prev_item(),   -- prev item
    ["<C-j>"]   = cmp.mapping.select_next_item(),   -- next item
    ["<C-b>"]   = cmp.mapping.scroll_docs(-4),
    ["<C-f>"]   = cmp.mapping.scroll_docs(4),
    ["<C-Space>"] = cmp.mapping.complete(),         -- force open menu
    ["<C-e>"]   = cmp.mapping.abort(),              -- close menu
    ["<CR>"]    = cmp.mapping.confirm({ select = false }), -- confirm selection

    -- <Tab> / <S-Tab>: cycle items OR jump through snippet placeholders
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),

    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),

  -- ── Sources (order = priority) ──────────────────────────
  sources = cmp.config.sources({
    { name = "nvim_lsp" },   -- LSP completions
    { name = "luasnip"  },   -- Snippets
    { name = "buffer"   },   -- Words from current buffer
    { name = "path"     },   -- File system paths
  }),

  -- ── Entry formatting ────────────────────────────────────
  formatting = {
    format = function(entry, item)
      -- Source label shown on the right side of the menu
      local source_labels = {
        nvim_lsp = "[LSP]",
        luasnip  = "[Snip]",
        buffer   = "[Buf]",
        path     = "[Path]",
      }
      item.menu = source_labels[entry.source.name] or ""
      return item
    end,
  },
})

-- ── Completions in command-line mode ────────────────────────
-- '/' search
cmp.setup.cmdline({ "/", "?" }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = { { name = "buffer" } },
})

-- ':' command mode
cmp.setup.cmdline(":", {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources(
    { { name = "path" } },
    { { name = "cmdline" } }
  ),
})
