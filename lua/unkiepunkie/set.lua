vim.opt.guicursor = ""

vim.opt.number = true
--vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
--vim.opt.expandtab = true
vim.opt.listchars = "tab:»·,trail:·,space:⎵,eol:↴"
vim.opt.showbreak = ">   "
vim.api.nvim_set_hl(0, 'SpecialKey', { ctermfg = "DarkGray" })

vim.opt.smartindent = true
vim.opt.wrap = true

--vim.opt.swapfile = false
--vim.opt.backup = false
--vim.opt.undodir = os.getenv("HOME") .. "/.cache/nvim/undodir"
vim.opt.undofile = true

--vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.termguicolors = true
vim.opt.colorcolumn = "80"

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

vim.g.mapleader = " "
