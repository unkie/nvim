-- https://github.com/hrsh7th/vscode-langservers-extracted
return {
	cmd = { "vscode-html-language-server", "--stdio" },
	filetypes = { "html", "htmldjango", "tmpl", "gotmpl", "templ", "template" },
	root_markers = { 'package.json', '.git' },
	settings = {},
	init_options = {
		provideFormatter = true,
		embeddedLanguages = { css = true, javascript = true },
		configurationSection = { "html", "css", "javascript" },
	},
}
