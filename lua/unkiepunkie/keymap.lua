-- █▄▀ █▀▀ █▄█ █▀▄▀█ ▄▀█ █▀█ █▀
-- █░█ ██▄ ░█░ █░▀░█ █▀█ █▀▀ ▄█

-- TIP: Disable arrow keys in normal mode
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Open netrw
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "Open netrw" })

-- Move the selection down/up while fixing the indent.
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move seletion up while fixing the indent" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move seletion down while fixing the indent" })

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Split, but move to the new window
vim.api.nvim_create_user_command("Split", "split | wincmd j", {})
vim.api.nvim_create_user_command("Vsplit", "vsplit | wincmd l", {})

-- paste over text, without losing the copy buffer
vim.keymap.set("x", "<leader>p", [["_dP]])

-- copy/paste to/from the system clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Paste from system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", [["+p]], { desc = "Paste from system clipboard" })
vim.keymap.set("n", "<leader>P", [["+P]], { desc = "Paste from system clipboard" })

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
vim.keymap.set(
	"n", "<leader>s",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
	{ desc = 'Replace al occurrences of the word under the cursor, in this buffer.' })

vim.keymap.set("n", "<F3>", "<cmd>set invlist<CR>")

--vim.keymap.set("n", "<F11>", "<cmd>set invpaste<CR>")

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>',
	{ desc = 'Exit terminal mode' })

--
-- Coding keymaps
--

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float,
	{ desc = 'Show diagnostic [E]rror messages under the cursor' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
--vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = 'Jump to the previous diagnostics item' })
--vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = 'Jump to the next diagnostics item' })

vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end,
	{ desc = "Rename the symbol under the cursor" })
vim.keymap.set("i", "<C-h>", vim.lsp.buf.signature_help,
	{ desc = "Show the signature of the callable under the cursor" })
vim.keymap.set("n", "K", vim.lsp.buf.hover,
	{ desc = "Show information about the symbol under the cursor" })
vim.keymap.set("n", "<leader>vca", vim.lsp.buf.code_action,
	{ desc = "Show the code actions for the symbol under the cursor" })
vim.keymap.set("n", "gD", vim.lsp.buf.declaration,
	{ desc = "Goto Declaration. Press <C-o> to go back" })

-- Telescope keymaps are coding keymaps. See telescope.lua
function telescope_keymap()
	local builtin = require("telescope.builtin")

	vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find,
		{ desc = "[/] Fuzzily search in current buffer" })
	vim.keymap.set("n", "<leader>pf", builtin.find_files,
		{ desc = "[P]roject [F]iles: list files in current working directory.project" })
	vim.keymap.set("n", "<leader>gf", builtin.git_files,
		{ desc = "[G]it [F]iles: Search the output of `git ls-files`." })
	vim.keymap.set("n", "<leader>of", function() builtin.buffers({ sort_mru = true }) end,
		{ desc = "[O]pen [F]iles: List open buffers." })
	vim.keymap.set("n", "<leader>ps", function()
			builtin.grep_string({ search = vim.fn.input("Grep > ") })
		end,
		{ desc = "[P]roject [S]earch: Type a search term and search that in the current working directory" })
	vim.keymap.set("n", "<leader>ls", builtin.live_grep,
		{ desc = "[L]ive [S]earch: Seach for a string in the current working directory." })
	vim.keymap.set('n', '<leader>rs', builtin.resume, { desc = '[R]esume [S]earch with the last used picker' })
	vim.keymap.set("n", "gd", builtin.lsp_definitions,
		{ desc = "Goto definition. Press <C-o> to go back" })
	vim.keymap.set("n", "<leader>ws", builtin.lsp_dynamic_workspace_symbols,
		{ desc = "Workspace symbols" })
	vim.keymap.set("n", "<leader>vd", builtin.diagnostics,
		{ desc = "View diagnostics" })
	vim.keymap.set("n", "<leader>vrr", builtin.lsp_references,
		{ desc = "View references" })
	vim.keymap.set("n", "<leader>vi", builtin.lsp_implementations,
		{ desc = "View implementation" })
	vim.keymap.set("n", "<leader>vt", builtin.lsp_type_definitions,
		{ desc = "View type definition" })
	vim.keymap.set("n", "<leader>sh", builtin.help_tags,
		{ desc = "Search help by keyword" })
	vim.keymap.set("n", "<leader>wk", builtin.keymaps,
		{ desc = "Search the keymaps" })
	vim.keymap.set("n", "<leader>td", "<cmd>TodoTelescope<CR>",
		{ desc = "Find TODOs" })
	vim.keymap.set("n", "<leader>vj", builtin.jumplist,
		{ desc = "View jump list" })
end
