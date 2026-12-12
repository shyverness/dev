---@diagnostic disable: undefined-global
require "citron.autocmds"
-- require "citron.buffers"
require "citron.colors"
require "citron.set-colors"
require "citron.lsp"
require "citron.mappings"
require "citron.plugins"
require "citron.settings"
require "citron.filetypes"
-- require "citron.findfile"

vim.api.nvim_create_autocmd("FileType", {
	pattern = "c",
	callback = function()
		vim.bo.include = [[^\s*#\s*include]]
		vim.opt.textwidth = 0
		vim.opt_local.complete:append("i")
		vim.opt_local.path:append("/usr/include")
		vim.opt_local.foldmethod = "syntax"
	end,
})

vim.opt.path:append({ ".", "**" })
