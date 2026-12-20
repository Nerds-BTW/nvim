return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "-" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},

			on_attach = function(bufnr)
				-- Gitsigns computes diffs for the whole buffer. Skip it on very
				-- large files; return false prevents the attach.
				local name = vim.api.nvim_buf_get_name(bufnr)
				local stat = name ~= "" and vim.uv.fs_stat(name) or nil
				if stat and stat.size > 1024 * 1024 then
					return false
				end

				local gs = package.loaded.gitsigns

				local function map(mode, l, r, desc)
					vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
				end

				-- Navigation
				map("n", "]h", gs.next_hunk, "Next Hunk")
				map("n", "[h", gs.prev_hunk, "Prev Hunk")

				-- Actions
				map("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
				map("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
				map("v", "<leader>gs", function()
					gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Stage hunk")
				map("v", "<leader>gr", function()
					gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Reset hunk")

				map("n", "<leader>gS", gs.stage_buffer, "Stage buffer")
				map("n", "<leader>gR", gs.reset_buffer, "Reset buffer")

				map("n", "<leader>gu", gs.undo_stage_hunk, "Undo stage hunk")

				map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")

				map("n", "<leader>gB", function()
					gs.blame_line({ full = true })
				end, "Blame line")
				map("n", "<leader>gb", gs.toggle_current_line_blame, "Toggle line blame")

				map("n", "<leader>gd", gs.diffthis, "Diff this")
				map("n", "<leader>gD", function()
					gs.diffthis("~")
				end, "Diff this ~")

				-- Text object
				-- map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Gitsigns select hunk")
			end,
		},
	},
	{
		"NeogitOrg/neogit",
		cmd = "Neogit",
		keys = {
			"<leader>ng",
			"<leader>nc",
			"<leader>nb",
			"<leader>nP",
			"<leader>np",
			"<leader>nd",
		},
		dependencies = {
			"nvim-lua/plenary.nvim", -- required
			"sindrets/diffview.nvim", -- optional - Diff integration
			"nvim-telescope/telescope.nvim", -- optional
		},
		config = function()
			local neogit = require("neogit")

			neogit.setup({
				kind = "floating",
				commit_editor = {
					kind = "floating",
					staged_diff_split_kind = "floating",
				},
				commit_select_view = {
					kind = "floating",
				},
				commit_view = {
					kind = "floating",
				},
				log_view = {
					kind = "floating",
				},
				rebase_editor = {
					kind = "floating",
				},
				reflog_view = {
					kind = "floating",
				},
				merge_editor = {
					kind = "floating",
				},
				preview_buffer = {
					kind = "floating_console",
				},
				popup = {
					kind = "floating",
				},
				stash = {
					kind = "floating",
				},
				refs_view = {
					kind = "floating",
				},
				integration = {
					diffview = true,
					telescope = true,
				},
			})

			vim.keymap.set("n", "<leader>ng", neogit.open, { silent = true, desc = "Open Neogit" })
			vim.keymap.set("n", "<leader>nc", ":Neogit commit<CR>", { silent = true, desc = "Open Neogit Commit" })
			vim.keymap.set("n", "<leader>nb", ":Neogit branch<CR>", { silent = true, desc = "Open Neogit Branch" })
			vim.keymap.set("n", "<leader>nP", ":Neogit push<CR>", { silent = true, desc = "Neogit Pull" })
			vim.keymap.set("n", "<leader>np", ":Neogit pull<CR>", { silent = true, desc = "Neogit Push" })

			vim.keymap.set("n", "<leader>nd", ":DiffviewOpen<CR>", { silent = true, desc = "View Git Diff" })
		end,
	},
}
