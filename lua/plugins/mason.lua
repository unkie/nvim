-- █▀▄▀█ ▄▀█ █▀ █▀█ █▄░█ --
-- █░▀░█ █▀█ ▄█ █▄█ █░▀█ --
return {
	{
		"williamboman/mason.nvim",
		opts = {}
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = {
			"williamboman/mason.nvim"
		},
		opts = {
			-- Replace the language servers listed here
			-- with the ones you want to install
			ensure_installed = lsp_list,
		}
	}
}
