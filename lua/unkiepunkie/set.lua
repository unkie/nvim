-- █▀ █▀▀ ▀█▀ ▀█▀ █ █▄░█ █▀▀ █▀ --
-- ▄█ ██▄ ░█░ ░█░ █ █░▀█ █▄█ ▄█ --

-- settings loosely based on kickstart.nvim

-- Set <space> as the leader key
-- See `:help mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
-- I prefer FiraCode Nerd: https://github.com/ryanoasis/nerd-fonts
vim.g.have_nerd_font = true

-- Make line numbers enabled by default and show relative line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
--vim.schedule(function()
--  vim.opt.clipboard = 'unnamedplus'
--end)

-- Enable break indent, and smart indenting when pressing <enter>
vim.opt.breakindent = true
vim.opt.smartindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Update the swap file after this many milliseconds of inactivity.
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
-- vim.opt.list = true
vim.opt.listchars = { tab = '»·', trail = '·', space = '⎵', eol = '↴' }

-- Preview substitutions live, as you type!
vim.opt.inccommand = 'split'

-- Jump to the next match when searching as you type
vim.opt.incsearch = true

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 8

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.opt.confirm = true


-- A tab is shown as this many spaces.
vim.opt.tabstop = 4

-- Enabled line wrapping. And if a line is wrapped
-- show the wrapped line prefixed with this.
vim.opt.wrap = true
vim.opt.showbreak = ">   "

-- Enable 24-bit RGB colors in the TUI.
vim.opt.termguicolors = true

-- Highlight this column in the editor for easier max-line-length.
--vim.opt.colorcolumn = "80"

-- When detecting filenames in text, also consider the at-sign.
vim.opt.isfname:append("@-@")

-- Use these LSPs. This is used by mason.lua and lsp.lua
lsp_list = {
	"clangd",
	"gopls",
	"html",
	"jsonls",
	"lua_ls",
	"pylsp",
	"yamlls",
	"bashls",
}
