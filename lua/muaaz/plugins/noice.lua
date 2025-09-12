return {
	"folke/noice.nvim",
	event = "VeryLazy",
	opts = {
		notify = {
			enabled = true,
		},
	},
	dependencies = {
		"MunifTanjim/nui.nvim",
		{
			"rcarriga/nvim-notify",
			config = function()
				require("notify").setup({
					timeout = 1000, -- notification disappears after 1 seconds
					background_colour = "#000000",
				})
				vim.notify = require("notify")
			end,
		},
	},
}
