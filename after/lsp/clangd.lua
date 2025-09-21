return {
	cmd = { "clangd", "--clang-tidy" },
	filetypes = {
		"c",
		"cpp",
		"cuda",
		"m",
		"mm",
		"objc",
		"objcpp",
		"proto",
	},
	root_markers = {
		".clang",
		".clang-tidy",
		".clang-format",
		"compile_commands.json",
		"compile_flags.txt",
		"configure.ac",
		".git",
	},
  capabilities = {
    textDocument = {
      completion = {
        editsNearCursor = true,
      },
    },
    offsetEncoding = { 'utf-8', 'utf-16' },
  },
}
