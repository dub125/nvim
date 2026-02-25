vim.opt.number = true
vim.opt.mouse = 'a'

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.hlsearch = false

vim.opt.wrap = true
vim.opt.breakindent = true

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = false

vim.wo.relativenumber = true

-- color scheme
vim.opt.termguicolors = true


-- Buffer-local LSP keymaps (Neovim 0.11)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(ev)
    local bufnr = ev.buf
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
    end

    -- Goto/peek
    map("n", "gd", vim.lsp.buf.definition,        "LSP: Go to definition")
    map("n", "gD", vim.lsp.buf.declaration,       "LSP: Go to declaration")
    map("n", "gi", vim.lsp.buf.implementation,    "LSP: Go to implementation")
    map("n", "gy", vim.lsp.buf.type_definition,   "LSP: Go to type definition")
    map("n", "gr", vim.lsp.buf.references,        "LSP: List references")

    -- Info
    map("n", "K",  vim.lsp.buf.hover,             "LSP: Hover")
    map("n", "gK", vim.lsp.buf.signature_help,    "LSP: Signature help")

    -- Refactor / actions
    map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "LSP: Code action")
    map("n", "<leader>rn", vim.lsp.buf.rename,               "LSP: Rename")

    -- Format
    map("n", "<leader>f", function() vim.lsp.buf.format({ async = true }) end, "LSP: Format")
    vim.bo[bufnr].formatexpr = "v:lua.vim.lsp.formatexpr()"

    -- Diagnostics
    map("n", "gl",  vim.diagnostic.open_float, "Diag: Line diagnostics")
    map("n", "[d",  vim.diagnostic.goto_prev,  "Diag: Prev")
    map("n", "]d",  vim.diagnostic.goto_next,  "Diag: Next")
    map("n", "<leader>q", vim.diagnostic.setloclist, "Diag: To loclist")

    -- Workspace (optional but handy)
    map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder,    "WS: Add folder")
    map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, "WS: Remove folder")
    map("n", "<leader>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, "WS: List folders")

    -- Inlay hints toggle (0.10+)
    map("n", "<leader>uh", function()
      local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
      vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
    end, "LSP: Toggle inlay hints")
  end,
})


-- Define custom diagnostic signs
local signs = {
  Error = " ",  -- or "✘"
  Warn  = " ",  -- or "▲"
  Hint  = " ",  -- or "💡"
  Info  = " ",  -- or ""
}

for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end


vim.diagnostic.config({
  virtual_text = true,   -- inline text
  signs = true,          -- W/E in sign column
  underline = true,      -- underline offending code
  update_in_insert = false,
  severity_sort = true,
})


-- copilot
-- Disable Copilot default <Tab> mapping so it doesn't fight Blink
vim.g.copilot_no_tab_map = true

-- Use <C-l> to accept Copilot suggestions in insert mode
vim.keymap.set('i', '<C-J>', 'copilot#Accept("\\<CR>")', {
          expr = true,
          replace_keycodes = false
})

vim.keymap.set("n", "<leader>cc", function()
  local status = vim.g.copilot_enabled

  if status == 1 then
    vim.cmd("Copilot disable")
    vim.g.copilot_enabled = 0
    print("Copilot OFF")
  else
    vim.cmd("Copilot enable")
    vim.g.copilot_enabled = 1
    print("Copilot ON")
  end
end, { desc = "Toggle Copilot" })


vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.textwidth = 0  -- Don't insert line breaks
    -- Movement by visual lines
    vim.keymap.set('n', 'j', 'gj', { buffer = true })
    vim.keymap.set('n', 'k', 'gk', { buffer = true })
  end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.typ",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    vim.opt_local.textwidth = 0
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "en_us"

    local opts = { buffer = true }
    vim.keymap.set("n", "j", "gj", opts)
    vim.keymap.set("n", "k", "gk", opts)
    vim.keymap.set("n", "0", "g0", opts)
    vim.keymap.set("n", "$", "g$", opts)
  end,
})
