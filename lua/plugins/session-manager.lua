-- █▀ █▀▀ █▀ █▀ █ █▀█ █▄░█   █▀▄▀█ ▄▀█ █▄░█ ▄▀█ █▀▀ █▀▀ █▀█ --
-- ▄█ ██▄ ▄█ ▄█ █ █▄█ █░▀█   █░▀░█ █▀█ █░▀█ █▀█ █▄█ ██▄ █▀▄ --

return {
	'shatur/neovim-session-manager',
	enabled = true,
	dependencies = {
		"nvim-lua/plenary.nvim",
		'nvim-telescope/telescope.nvim',
	},
	opts = {
	},
	config = function(_, opts)
		local session_manager = require("session_manager")
		local config = require("session_manager.config")

		session_manager.setup(vim.tbl_deep_extend("force", {
			autoload_mode = config.AutoloadMode.CurrentDir,
			autosave_last_session = true,
			autosave_ignore_dirs = { "~/" },
			autosave_ignore_filetypes = {
				"gitcommit",
				"gitrebase",
				"hgcommit",
			},
			autosave_ignore_buftypes = {
				"nofile",
				"prompt",
				"help",
				"quickfix",
			},
			autosave_only_in_session = false,
		}, opts or {}))

		vim.api.nvim_create_autocmd("BufWritePost", {
			callback = function()
				session_manager.save_current_session()
			end,
		})
	end,
}
