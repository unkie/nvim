-- █▀▀ █ ▀█▀ --
-- █▄█ █ ░█░ --

return {
	{
		"kdheepak/lazygit.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		lazy = true,
		cmd = {
			"LazyGit",
			"LazyGitConfig",
			"LazyGitCurrentFile",
			"LazyGitFilter",
			"LazyGitFilterCurrentFile",
		},
		config = function()
			vim.g.lazygit_floating_window_scaling_factor = 1.0
		end,
		-- setting the keybinding for LazyGit with 'keys' is recommended in
		-- order to load the plugin when the command is run for the first time
		keys = {
			{ "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" }
		}
	},
	{
		-- Adds git related signs to the gutter,
		-- as well as utilities for managing changes.
		'lewis6991/gitsigns.nvim',
		opts = {
			signs = {
				add          = { text = "" },
				change       = { text = "" },
				delete       = { text = "" },
				topdelete    = { text = "" },
				changedelete = { text = "" },
				untracked    = { text = "" },
			},
		},
	}
}
