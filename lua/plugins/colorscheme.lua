return {
	{
		'rose-pine/neovim',
		name = 'rose-pine',
		config = function()
			vim.cmd('colorscheme rose-pine')
		end
	},	{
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
	},	{
		'rrethy/vim-hexokinase',
		build = 'make hexokinase',
		enabled = false,
		setup = function()
			vim.g.Hexokinase_highlighters = { 'virtual' }
		end,
	}
}
