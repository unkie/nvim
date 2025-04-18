-- █▀▀ █▀█ █▀▄▀█ █▀█ █░░ █▀▀ ▀█▀ █ █▀█ █▄░█ --
-- █▄▄ █▄█ █░▀░█ █▀▀ █▄▄ ██▄ ░█░ █ █▄█ █░▀█ --

return {
	-- completion plugin
	'saghen/blink.cmp',
	dependencies = { 'rafamadriz/friendly-snippets' },
	version = '1.*',
	opts = {
		-- see :help ins-completion
		keymap = { preset = 'default' },
		appearance = {
			nerd_font_variant = 'mono'
		},
		completion = {
			documentation = { auto_show = false }
		},
		fuzzy = { implementation = "prefer_rust_with_warning" },
		signature = { enabled = true }
	},
	opts_extend = { "sources.default" }
}
