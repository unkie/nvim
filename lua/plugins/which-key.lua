-- █░▄░█ █░█ █ █▀▀ █░█   █▄▀ █▀▀ █▄█ ▀█ --
-- ▀▄▀▄▀ █▀█ █ █▄▄ █▀█   █░█ ██▄ ░█░  ▄ --
return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
      -- "classic" | "modern" | "helix"
      preset = "modern",
      -- delay between pressing a key and opening which-key (milliseconds)
      -- this setting is independent of vim.opt.timeoutlen
      delay = 1000,
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			{ desc = "Buffer Local Keymaps (which-key)" },
		},
	},
}
