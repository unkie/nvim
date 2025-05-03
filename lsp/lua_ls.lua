-- https://github.com/luals/lua-language-server
return {
	cmd = {"lua-language-server"},
	filetypes = {
		"lua",
	},
	root_markers = {
		".luarc.json",
		".luarc.jsonc",
		".luacheckrc",
		".stylua.toml",
		"stylua.toml",
		"selene.toml",
		"selene.yml",
		".git",
	},
	-- See https://github.com/LuaLS/lua-language-server/wiki/Settings
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			workspace = {
				library = {
					vim.env.VIMRUNTIME,
					"${3rd}/luv/library",
					"${3rd}/busted/library"
				}
			},
			telemetry = {
				enable = false,
			},
			diagnostics = {
				globals = { "vim" }
			},
			completion = {
				displayContext = 3,
				keywordSnippet = "Both",
			},
			format = {
				-- See https://github.com/CppCXY/EmmyLuaCodeStyle/blob/master/docs/format_config_EN.md
				defaultConfig = {
					continuation_indent = "4",
					space_around_table_field_list = "true",
					align_function_params = "false",
					align_continuous_rect_table_field = "false",
					align_array_table = "false",
				}
			}
		}
	}
}
