return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ pane = 1, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
				{ pane = 1, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
				{ section = "startup" },
				-- {
				-- 	section = "terminal",
				-- 	cmd = "pokemon-go-colorscripts -n charizard --form mega-x --no-title && sleep .1",
				-- 	random = 10,
				-- 	pane = 2,
				-- 	indent = 16,
				-- 	height = 18,
				-- },
				-- {
				-- 	section = "terminal",
				-- 	cmd = "pokemon-go-colorscripts -n charizard --form mega-y --no-title && sleep .1",
				-- 	random = 10,
				-- 	pane = 2,
				-- 	indent = 16,
				-- 	height = 17,
				-- },
			},
		},
		notifier = {
			enabled = false,
			timeout = 3000,
		},
		indent = {
			enabled = true,
			-- Animation forces extra redraws on every indent change.
			animate = { enabled = false },
		},
		input = { enabled = false },
		picker = { enabled = false },
		scope = { enabled = false },
		scroll = { enabled = false },
		explorer = { enabled = false },
		quickfile = { enabled = true },
		-- A Lua statuscolumn is recomputed for every visible line on each
		-- redraw. Native number/relativenumber (set in option.lua) is faster.
		statuscolumn = { enabled = false },
		-- Used by the ]] / [[ reference jumps below.
		words = { enabled = true },
		styles = {
			notification = {
				wo = { wrap = true },
			},
		},
	},
	keys = {
		{
			"<leader>mh",
			function()
				Snacks.notifier.hide()
			end,
			desc = "Dismiss All Notifications",
		},
		{
			"<leader>Gb",
			function()
				Snacks.git.blame_line()
			end,
			desc = "Git Blame Line",
		},
		{
			"<leader>GB",
			function()
				Snacks.gitbrowse()
			end,
			desc = "Git Browse",
		},
		{
			"<leader>cR",
			function()
				Snacks.rename.rename_file()
			end,
			desc = "Rename File",
		},
		{
			"<c-t>",
			function()
				Snacks.terminal()
			end,
			desc = "Toggle Terminal",
			mode = { "n", "t" },
		},
		{
			"]]",
			function()
				Snacks.words.jump(vim.v.count1)
			end,
			desc = "Next Reference",
			mode = { "n", "t" },
		},
		{
			"[[",
			function()
				Snacks.words.jump(-vim.v.count1)
			end,
			desc = "Prev Reference",
			mode = { "n", "t" },
		},
		{
			"<leader>n",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "Notification History",
		},
	},
	init = function()
		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				_G.dd = function(...)
					Snacks.debug.inspect(...)
				end
				_G.bt = function()
					Snacks.debug.backtrace()
				end
				vim.print = _G.dd
			end,
		})
	end,
}
