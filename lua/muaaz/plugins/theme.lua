return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = false,
		priority = 1000,
		opts = {
			flavour = "mocha", -- latte, frappe, macchiato, mocha
			transparent_background = true,
			-- Skip scanning every installed plugin at startup. Explicitly list
			-- the integrations we actually use so highlighting stays the same.
			auto_integrations = false,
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
				cmp = true,
				copilot_vim = true,
				gitsigns = true,
				harpoon = true,
				mason = true,
				neogit = true,
				nvimtree = true,
				snacks = { enabled = true },
				telescope = { enabled = true },
				treesitter_context = true,
				which_key = true,
			},
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd.colorscheme("catppuccin")
		end,
	},
}
