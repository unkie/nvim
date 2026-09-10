-- ▀█▀ █▀█ █▀▀ █▀▀ █▀ █ ▀█▀ ▀█▀ █▀▀ █▀█ --
-- ░█░ █▀▄ ██▄ ██▄ ▄█ █ ░█░ ░█░ ██▄ █▀▄ --
return {
	'nvim-treesitter/nvim-treesitter',
	branch = 'main',
	version = '*',
	build = ':TSUpdate',
	dependencies = {
	},
	opts = {
		-- Install parsers synchronously (only applied to `ensure_installed`)
		sync_install = false,

		-- Automatically install missing parsers when entering buffer
		auto_install = true,

		highlight = {
			enable = true,
			-- Disable slow treesitter highlight for large files
			disable = function(lang, buf)
				local max_filesize = 1024 * 1024 -- 1 MiB
				local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
				if ok and stats and stats.size > max_filesize then
					return true
				end
			end,
		},
		indent = {
			enable = true,
		},
	}
}
