-- █░█ ▄▀█ █▀█ █▀█ █▀█ █▀█ █▄░█ --
-- █▀█ █▀█ █▀▄ █▀▀ █▄█ █▄█ █░▀█ --
return {
	'theprimeagen/harpoon',
	branch = "harpoon2",
	dependencies = {
		"nvim-lua/plenary.nvim",
		'nvim-telescope/telescope.nvim',
	},
	config = function()
		local harpoon = require("harpoon")

		vim.keymap.set("n", "<leader>a",
			function() harpoon:list():add() end,
			{ desc = "Add a file to the harpoon list" })
		vim.keymap.set("n", "<C-e>",
			function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,
			{ desc = "Show the harpoon list" })
		vim.keymap.set("n", "<C-S-p>",
			function() harpoon:list():prev() end,
			{ desc = "Go to the previous harpooned file" })
		vim.keymap.set("n", "<C-S-n>",
			function() harpoon:list():next() end,
			{ desc = "Go to the next harpooned file" })
	end
}
