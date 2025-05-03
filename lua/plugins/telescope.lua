-- ▀█▀ █▀▀ █░░ █▀▀ █▀ █▀▀ █▀█ █▀█ █▀▀ --
-- ░█░ ██▄ █▄▄ ██▄ ▄█ █▄▄ █▄█ █▀▀ ██▄ --
return {
	{
		"nvim-telescope/telescope.nvim",
		version = "0.1.8", -- or branch = "0.1.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-fzf-native.nvim",
			'nvim-telescope/telescope-ui-select.nvim',
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons"
		},
		config = function()
			local telescope = require('telescope')

			telescope.setup({
				extensions = {
					['ui-select'] = { require('telescope.themes').get_dropdown() }
				}
			})

			-- Enable Telescope extensions if they are installed
			pcall(telescope.load_extension, 'fzf')
			pcall(telescope.load_extension, 'ui-select')
			pcall(telescope.load_extension, 'which-keyh')
			pcall(telescope.load_extension, 'todo-comments')

			-- Load keymaps
			telescope_keymap()
		end
	},
	{
		"nvim-telescope/telescope-fzf-native.nvim",
		build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release"
	}
}
