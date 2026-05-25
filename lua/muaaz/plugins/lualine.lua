return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status")

		lualine.setup({
			options = {
				-- theme = "catppuccin",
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
						color = { fg = "#f5a97f" }, -- catppuccin peach
					},
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = "#f5a97f" },
						icon = "󰚰",
					},
					{
						function()
							return " "
						end,
						color = function()
							local status = require("sidekick.status").get()
							if not status then
								return { fg = "#6e738d" }
							end
							local fg = status.kind == "Error" and "#ed8796" or status.busy and "#f5a97f" or "#a6da95"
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
