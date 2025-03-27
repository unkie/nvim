return {
	'akinsho/bufferline.nvim',
	version = "*",
	dependencies = {
		'nvim-tree/nvim-web-devicons'
	},
	init = function()
		vim.opt.termguicolors = true
	end,
	opts = {
		options = {
			separator_style = { "", "" },
			themable = true,
		}
	}
}
