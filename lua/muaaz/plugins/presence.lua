return {
	-- Presence (Discord Rich Presence)
	{
		"andweeb/presence.nvim",
		-- Load lazily so it never affects startup. Set NVIM_DISCORD=0 to
		-- disable it entirely.
		cond = vim.env.NVIM_DISCORD ~= "0",
		event = "VeryLazy",
		config = function()
			local presence = require("presence")

			-- presence.nvim only checks a few env vars for the Discord IPC
			-- socket and misses the Flatpak path. It also skips the initial
			-- FocusGained update inside tmux, which can leave it idle until
			-- another event fires. Fix both.
			local orig_get_socket = presence.get_discord_socket_path
			presence.get_discord_socket_path = function(self)
				local path = orig_get_socket(self)
				if path and vim.uv.fs_stat(path) then
					return path
				end

				local sock = "discord-ipc-0"
				local candidates = {
					(path or ""),
					(vim.env.XDG_RUNTIME_DIR or "") .. "/" .. sock,
					(vim.env.XDG_RUNTIME_DIR or "") .. "/app/com.discordapp.Discord/" .. sock,
					"/run/user/" .. tostring(vim.uv.getuid()) .. "/" .. sock,
					"/run/user/" .. tostring(vim.uv.getuid()) .. "/app/com.discordapp.Discord/" .. sock,
					(vim.env.TMPDIR or "/tmp") .. "/" .. sock,
				}
				for _, candidate in ipairs(candidates) do
					if candidate ~= "" and candidate ~= "/" .. sock and vim.uv.fs_stat(candidate) then
						return candidate
					end
				end
				return path
			end

			local orig_focus = presence.handle_focus_gained
			presence.handle_focus_gained = function(self)
				-- In tmux the first FocusGained is swallowed by the plugin,
				-- so presence never sends an initial activity. Trigger an
				-- update instead when we have no activity yet.
				if next(self.last_activity) == nil and vim.env.TMUX then
					self.log:debug("TMUX initial FocusGained: forcing presence update")
					self:update()
					return
				end
				return orig_focus(self)
			end

			presence:setup({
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

			-- If we started inside tmux, make sure an initial activity is sent
			-- even when FocusGained was already consumed.
			if vim.env.TMUX then
				vim.defer_fn(function()
					if next(presence.last_activity) == nil then
						presence:update()
					end
				end, 1500)
			end
		end,
	},
}
