
local mark = require("harpoon.mark")
local ui = require("harpoon.ui")

vim.keymap.set("n", "<leader>a", mark.add_file)
vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu)

vim.keymap.set("n", "<C-S-n>", function() ui.nav_next() end)
vim.keymap.set("n", "<C-S-p>", function() ui.nav_prev() end)
