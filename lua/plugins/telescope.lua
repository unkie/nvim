return {
	'nvim-telescope/telescope.nvim',
	version = '0.1.8', -- or branch = '0.1.x',
	dependencies = {
		'nvim-lua/plenary.nvim',
		'nvim-treesitter/nvim-treesitter',
		'nvim-tree/nvim-web-devicons'
	},
	config = function()
		local builtin = require('telescope.builtin')
		local worktree = require('telescope').load_extension('git_worktree')

		-- fyi: go back to file explorer (netrw) using :Ex
		vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
		vim.keymap.set('n', '<leader>gf', builtin.git_files, {})
		vim.keymap.set('n', '<leader>gw', worktree.git_worktrees, {})
		vim.keymap.set('n', '<leader>of', function()
			builtin.buffers({ sort_mru = true })
		end)
		vim.keymap.set('n', '<leader>ps', function()
			builtin.grep_string({ search = vim.fn.input("Grep > ") })
		end)
		vim.keymap.set('n', '<leader>ls', builtin.live_grep, {})
	end
}
