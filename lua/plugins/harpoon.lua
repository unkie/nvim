return {
	'theprimeagen/harpoon',
	branch = "harpoon2",
	dependencies = {
		"nvim-lua/plenary.nvim",
		'nvim-telescope/telescope.nvim',
	},
	config = function()
		local harpoon = require("harpoon")

		vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
		vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

		vim.keymap.set("n", "<C-S-p>", function() harpoon:list():prev() end)
		vim.keymap.set("n", "<C-S-n>", function() harpoon:list():next() end)
	end
}
