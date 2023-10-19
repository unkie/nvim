require('mason').setup {
}

require('mason-lspconfig').setup {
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
	},
}

