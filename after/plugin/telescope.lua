
local builtin = require('telescope.builtin')

-- fyi: go back to file explorer (netrw) using :Ex
vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<leader>gf', builtin.git_files, {})
vim.keymap.set('n', '<leader>of', function()
    builtin.buffers({ sort_mru = true })
end)
vim.keymap.set('n', '<leader>ps', function()
	builtin.grep_string({ search = vim.fn.input("Grep > ")})
end)
vim.keymap.set('n', '<leader>ls', builtin.live_grep, {})

