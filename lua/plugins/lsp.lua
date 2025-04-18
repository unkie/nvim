-- █░░ █▀ █▀█ --
-- █▄▄ ▄█ █▀▀ --

return {
	{
		-- default nvim LSP client configurations
		-- :help lspconfig-all
		"neovim/nvim-lspconfig",
		dependencies = {
			'williamboman/mason.nvim',
			'williamboman/mason-lspconfig.nvim',
			"folke/lazydev.nvim",
			"saghen/blink.cmp",
			"j-hui/fidget.nvim"
		},
		opts = {},
		config = function ()
			local capabilities = require('blink.cmp').get_lsp_capabilities()
			require("lspconfig").lua_ls.setup { capabilities }
		end
	},
	{
		-- configure luals for editing neovim config
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				-- See the configuration section for more details
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	}
}
