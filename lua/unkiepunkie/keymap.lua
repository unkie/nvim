-- █▄▀ █▀▀ █▄█ █▀▄▀█ ▄▀█ █▀█ █▀
-- █░█ ██▄ ░█░ █░▀░█ █▀█ █▀▀ ▄█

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

-- Telescope keymaps. See telescope.lua
function telescope_keymap()
	local builtin = require("telescope.builtin")
	local worktree = require("telescope").load_extension("git_worktree")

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
	vim.keymap.set(
		"n", "<leader>ls", builtin.live_grep,
		{ desc = "[L]ive [S]earch: Seach for a string in the current working directory." })
	vim.keymap.set(
		"n", "gd", builtin.lsp_definitions,
		{ desc = "[G]oto [D]efinition. Press <C-o> to go back." })
	vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end,
		{ desc = "Show information about the symbol under the cursor" })
	--vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end,
	vim.keymap.set("n", "<leader>ws", function() builtin.lsp_workspace_symbols() end,
		{ desc = "[W]orkspace [S]ymbols: Lists LSP document symbols in the current workspace" })
	vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end,
		{ desc = "[V]iew [D]iagnostics: Show diagnostics" })
	vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = 1, float = true }) end,
		{ desc = "Jump to the next diagnostics item" })
	vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end,
		{ desc = "Jump to the previous diagnostics item" })
	vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end,
		{ desc = "Show the code actions for the symbol under the cursor" })
	vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end,
		{ desc = "View the references to the symbol under the cursor" })
	vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end,
		{ desc = "Rename the symbol under the cursor" })
	vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end,
		{ desc = "Show the signature of the callable under the cursor" })
	vim.keymap.set("n", "<leader>sh", function() builtin.help_tags() end,
		{ desc = "[S]earch [H]elp: Search through the help by keyword" })
end
