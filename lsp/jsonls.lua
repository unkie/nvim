-- https://github.com/hrsh7th/vscode-langservers-extracted
return {
	cmd = { "vscode-json-language-server", "--stdio" },
  init_options = {
    provideFormatter = true,
  },
	filetypes = {
		"json",
		"jsonc",
	},
	root_markers = {
		".git",
	},
	settings = {
		jsonls = {
		}
	},
}
