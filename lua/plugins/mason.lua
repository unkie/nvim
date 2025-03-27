return {
	{
		'williamboman/mason.nvim',
		config = {
			-- Empty, but exists to ensure mason is configured
		}
	},
	{
		'williamboman/mason-lspconfig.nvim',
		dependencies = {
			'williamboman/mason.nvim'
		},
		config = {
			-- Replace the language servers listed here
			-- with the ones you want to install
			ensure_installed = {
				'bashls',
				'clangd',
				'cssls',
				'html',
				'jsonls',
				'lemminx',
				'lua_ls',
				'marksman',
				'pylsp',
				'vimls',
				'yamlls',
			}
		}
	}
}
