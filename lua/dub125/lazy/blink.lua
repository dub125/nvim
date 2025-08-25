return {
  "saghen/blink.cmp",
  version = "v1.2.0",
  event = "InsertEnter",
  dependencies = {
    -- Snippet engine + community snippets
    { "L3MON4D3/LuaSnip", build = "make install_jsregexp", version = "v2.*" },
    { "rafamadriz/friendly-snippets" },
  },
  opts = {
    keymap = {
      ["<Tab>"]   = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      ["<CR>"]    = { "accept", "fallback" },
      ["<C-Space>"] = { "show" },
      ["<C-e>"]     = { "hide" },
    },
    completion = {
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
        treesitter_highlighting = true,
      },
      list = {
        selection = { preselect = false, auto_insert = true },
      },
    },
    signature = { enabled = true }, -- uses Blink’s built-in UI
    snippets = {
      expand = function(snip) require("luasnip").lsp_expand(snip) end,
    },
    sources = {
      -- no copilot here
      default = { "lsp", "path", "snippets", "buffer" },
    },
  },
  opts_extend = { "sources.default" },
}
