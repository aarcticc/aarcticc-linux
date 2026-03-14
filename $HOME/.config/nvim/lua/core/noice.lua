require("noice").setup({
  cmdline = {
    enabled = true,
    view = "cmdline_popup",   -- floating box instead of bottom bar
    opts = {},
    format = {
      cmdline     = { icon = ">" },
      search_down = { icon = "/" },
      search_up   = { icon = "?" },
      lua         = { icon = "☽" },
    },
  },
  messages   = { enabled = true },
  popupmenu  = { enabled = true, backend = "nui" },
  notify     = { enabled = true },
  lsp = {
    progress     = { enabled = true },
    hover        = { enabled = true },
    signature    = { enabled = true },
    message      = { enabled = true },
  },
  presets = {
    bottom_search        = false,  -- keep search in popup too
    command_palette      = true,   -- center the cmdline popup
    long_message_to_split = true,
    inc_rename           = false,
  },
})
