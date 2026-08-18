return {
	{
		"shaunsingh/nord.nvim",
		lazy = false,
		priority = 1000,

		config = function()
			-- Nord options
			vim.g.nord_contrast = true
			vim.g.nord_borders = false
			vim.g.nord_disable_background = true
			vim.g.nord_cursorline_transparent = true
			vim.g.nord_italic = true
			vim.g.nord_bold = true

			-- Load Nord
			vim.cmd.colorscheme("nord")
		end,
	},
}
