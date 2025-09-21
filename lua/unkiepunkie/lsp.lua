-- █░░ █▀ █▀█ --
-- █▄▄ ▄█ █▀▀ --

-- 
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities({}, true),
})

-- Enable these lsps, defined in set.lua
-- for _, name in ipairs(lsp_list) do
--   vim.lsp.config(name, {})
-- end
vim.lsp.enable(lsp_list)
