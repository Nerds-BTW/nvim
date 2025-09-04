require("muaaz.config.keymap")
require("muaaz.config.option")

local augroup = vim.api.nvim_create_augroup

local autocmd = vim.api.nvim_create_autocmd
local yank_group = augroup("HighlightYank", { clear = true })

autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = yank_group,
	pattern = "*",
	callback = function()
		vim.hl.on_yank({
			timeout = 40,
		})
	end,
})
