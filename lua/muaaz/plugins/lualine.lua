return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status")

		-- One Dark Pro inspired palette
		local colors = {
			bg = "#1e222a",
			fg = "#abb2bf",
			gray = "#5c6370",
			blue = "#61afef",
			green = "#98c379",
			cyan = "#56b6c2",
			red = "#e06c75",
			orange = "#d19a66",
			yellow = "#e5c07b",
			purple = "#c678dd",
			inactive_bg = "#2c323c",
		}

		-- Stylish One Dark theme for lualine
		local onedark_theme = {
			normal = {
				a = { bg = colors.blue, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.blue },
				c = { bg = colors.bg, fg = colors.fg },
			},
			insert = {
				a = { bg = colors.green, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.green },
				c = { bg = colors.bg, fg = colors.fg },
			},
			visual = {
				a = { bg = colors.purple, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.purple },
				c = { bg = colors.bg, fg = colors.fg },
			},
			replace = {
				a = { bg = colors.red, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.red },
				c = { bg = colors.bg, fg = colors.fg },
			},
			command = {
				a = { bg = colors.orange, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.orange },
				c = { bg = colors.bg, fg = colors.fg },
			},
			inactive = {
				a = { bg = colors.inactive_bg, fg = colors.gray, gui = "bold" },
				b = { bg = colors.inactive_bg, fg = colors.gray },
				c = { bg = colors.inactive_bg, fg = colors.gray },
			},
		}

		lualine.setup({
			options = {
				theme = onedark_theme,
				icons_enabled = true,
				-- curved and modern separators
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
				globalstatus = true,
				-- disabled_filetypes = { "dashboard", "alpha" },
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
						color = { fg = colors.orange },
					},
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = colors.orange },
					},
					{
						function()
							return " "
						end,
						color = function()
							local status = require("sidekick.status").get()
							if not status then
								return { fg = colors.gray, bg = colors.bg }
							end
							local fg = status.kind == "Error" and colors.red
								or status.busy and colors.yellow
								or colors.green
							return { fg = fg, bg = colors.bg }
						end,
						cond = function()
							local status = require("sidekick.status")
							return status.get() ~= nil
						end,
					},
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = colors.orange },
						icon = "󰚰",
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
