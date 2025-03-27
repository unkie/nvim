
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- paste over text, without losing the copy buffer
vim.keymap.set("x", "<leader>p", [["_dP]])

-- yank into the clipboard, not nvim internal buffer
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

vim.keymap.set("n", "Q", "<nop>")

-- format buffer (same as :gg=g)
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

vim.keymap.set("n", "<F4>", "<cmd>make<CR>")
vim.keymap.set("n", "<F5>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<F6>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

vim.keymap.set("n", "<C-n>", "<cmd>bnext<CR>zz")
vim.keymap.set("n", "<C-p>", "<cmd>bprev<CR>zz")

-- replace a word: opens :%s/<word>/<word>/gI for the word under the cursor
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

vim.keymap.set("n", "<F51>", "<cmd>set invlist<CR>") -- F51=A-F3

-- Show/hide indentation guides
vim.keymap.set("n", "<F3>", "<cmd>IBLToggle<CR>")

--vim.keymap.set("n", "<F11>", "<cmd>set invpaste<CR>")
