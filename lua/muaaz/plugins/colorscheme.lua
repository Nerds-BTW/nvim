return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			transparent_background = true, -- set to true if you want transparency
			integrations = {
				nvimtree = true,
				treesitter = true,
				lualine = true,
			},
		})

		vim.cmd.colorscheme("catppuccin")
	end,
}
