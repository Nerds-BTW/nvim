return {
	-- Presence (Discord Rich Presence)
	{
		"andweeb/presence.nvim",
		event = "VeryLazy",
		config = function()
			require("presence").setup({
				-- Basic
				auto_update = true,
				neovim_image_text = "Neovim",
				main_image = "neovim", -- "neovim" | "file"
				debounce_timeout = 10,
				enable_line_number = false,

				-- Text shown in Discord
				editing_text = "Editing %s",
				file_explorer_text = "Browsing %s",
				git_commit_text = "Committing changes",
				plugin_manager_text = "Managing plugins",
				reading_text = "Reading %s",
				workspace_text = "Working on %s",
				line_number_text = "Line %s out of %s",

				-- Buttons
				buttons = {
					{ label = "GitHub", url = "https://github.com/Muaaz1802" },
					-- { label = "My Website", url = "https://your-site.com" },
				},

				-- Behavior
				show_time = true,
				-- global_timer = true, -- optional: same timer across all files
			})
		end,
	},
}
