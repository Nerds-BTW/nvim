-- return {
-- 	priority = 1000, -- Make sure to load this before all the other start plugins.
-- 	config = function()
-- 		local transparent = true
-- 		vim.cmd.colorscheme("onedark")
-- 	end,
-- }

return {
	"olimorris/onedarkpro.nvim",
	priority = 1000,
	config = function()
		local transparent = true -- set to true if you would like to enable transparency

		require("onedarkpro").setup({
			colors = {
				bg = "#282c34",
				bg_dark = "#21252b",
				bg_highlight = "#2c313c",
				bg_search = "#3e4451",
				bg_visual = "#3e4451",
				fg = "#abb2bf",
				fg_dark = "#979eab",
				fg_gutter = "#4b5263",
				border = "#3e4451",
			},
			options = {
				transparency = transparent,
			},
		})

		vim.cmd.colorscheme("onedark")
	end,
}
