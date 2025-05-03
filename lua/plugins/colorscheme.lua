-- █▀▀ █▀█ █░░ █▀█ █▀█ █▀ --
-- █▄▄ █▄█ █▄▄ █▄█ █▀▄ ▄█ --

return {
	{
		-- The colorscheme i like
		'rose-pine/neovim',
		priority = 1000, -- Make sure to load this before all the other start plugins.
		name = 'rose-pine',
		config = function()
			vim.cmd('colorscheme rose-pine')
		end
	},
	{
		-- Show the colors of some
		"NvChad/nvim-colorizer.lua",
		opts = {
			user_default_options = {
				mode = "virtualtext"
			},
			filetypes = { "*" },
			buftypes = {
				"*",
				-- exclude prompt and popup buftypes from highlight
				"!prompt",
				"!popup",
			}
		}
	},
	{
		'folke/todo-comments.nvim',
		dependencies = {
			'nvim-lua/plenary.nvim'
		},
		opts = {
			signs = true
		}
	},
}
