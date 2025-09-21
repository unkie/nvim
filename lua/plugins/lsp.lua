-- █░░ █▀ █▀█ --
-- █▄▄ ▄█ █▀▀ --

return {
	{
		-- package manager for lsps
		'williamboman/mason.nvim',
	},
	{
		-- configure luals for editing neovim config
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		-- Allows extra capabilities provided by blink.cmp
		"saghen/blink.cmp",
		opts = {},
	},
	{
		-- Useful status updates for LSP.
		"j-hui/fidget.nvim",
		opts = {},
	},
}
