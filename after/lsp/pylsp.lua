-- https://github.com/python-lsp/python-lsp-server
return {
	cmd = { "pylsp" },
	filetypes = {
		"python",
	},
	root_markers = {
		"pyproject.toml",
		"setup.py",
		"setup.cfg",
		"requirements.txt",
		"Pipfile",
		".git",
	},
	settings = {
		pylsp = {
			configurationSources = {},
			plugins = {
				rope_autoimport = { enabled = false },
				ruff = {
					enabled = true,
					formatEnabled = true,
					executable = "ruff",
					args = {
						"--ignore=E501,E211,E303,W391",
					}
				},
				pycodestyle = {
					enabled = true,
					ignore = {
						"E501", "E211", "E303", "E128",
						"W391", "W503",
					},
					maxLineLength = 100,
				},
				mccabe = {
					enabled = false,
				},
				pyflakes = {
					enabled = false,
				},
				autopep8 = {
					enabled = false,
				},
				black = {
					enabled = false,
				},
				flake8 = {
					enabled = false,
				},
				yapf = {
					enabled = false,
				},
			},
		},
	},
}
