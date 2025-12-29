require("muaaz.config.keymap")
require("muaaz.config.option")

local augroup = vim.api.nvim_create_augroup

local autocmd = vim.api.nvim_create_autocmd
local yank_group = augroup("HighlightYank", { clear = true })

vim.opt.guicursor = {
	"n-v-c:block", -- normal/visual/command mode: block
	"i-ci-ve:ver25", -- insert modes: vertical bar (25% height)
	"r-cr:hor20", -- replace modes: horizontal bar
	"o:hor50", -- operator pending
}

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
