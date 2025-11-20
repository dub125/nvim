return {
  'stevearc/oil.nvim',
  opts = {},
  -- Optional dependencies
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,

	-- setup keymap
	config = function()
		local oil = require("oil")
		oil.setup()

		vim.keymap.set("n", "-", oil.open, { desc = "Open Oil" })
	end,

}
