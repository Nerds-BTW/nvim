return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status")
		local C = require("catppuccin.palettes").get_palette()

		lualine.setup({
			options = {
				theme = "catppuccin-nvim",
				icons_enabled = true,
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
				globalstatus = true,
			},
			sections = {
				lualine_a = {
					{ "mode", icon = "" },
				},
				lualine_b = {
					{ "branch", icon = "" },
					{ "diff" },
					{ "diagnostics" },
				},
				lualine_c = {
					{ "filename", path = 1, symbols = { modified = "●", readonly = "" } },
				},
				lualine_x = {
					{
						require("noice").api.statusline.mode.get,
						cond = require("noice").api.statusline.mode.has,
						color = { fg = C.peach },
					},
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = C.peach },
						icon = "󰚰",
					},
					{
						function()
							return " "
						end,
						color = function()
							local status = require("sidekick.status").get()
							if not status then
								return { fg = C.overlay0 }
							end
							local fg = status.kind == "Error" and C.red or status.busy and C.peach or C.green
							return { fg = fg }
						end,
						cond = function()
							local status = require("sidekick.status")
							return status.get() ~= nil
						end,
					},
					"encoding",
					"filetype",
				},
				lualine_y = {
					{ "progress", separator = "", padding = { left = 1, right = 1 } },
				},
				lualine_z = {
					{ "location", icon = "" },
				},
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
		})
	end,
}
