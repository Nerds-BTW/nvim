return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		opts = {
			flavour = "mocha", -- latte, frappe, macchiato, mocha
			transparent_background = true,
			integrations = {
				lualine = {
					all = function(colors)
						return {
							normal = { c = { bg = colors.base } },
							inactive = {
								a = { bg = colors.base },
								b = { bg = colors.base },
								c = { bg = colors.base },
							},
						}
					end,
				},
			},
		},
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "catppuccin",
		},
	},
}
