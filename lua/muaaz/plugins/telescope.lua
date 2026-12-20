return {
	"nvim-telescope/telescope.nvim",
	-- Telescope is only needed once you actually search.
	cmd = "Telescope",
	keys = {
		"<leader>hf",
		"<leader>hs",
		"<leader>hg",
		"<leader>hb",
		"<leader>hk",
		"<leader>hq",
		"<leader>hws",
		"<leader>hWs",
		"<leader>vh",
		"<leader>ho",
		"<leader>h.",
		"<leader>ht",
		"<leader>/",
		"<leader>h/",
		"<leader>hn",
	},
	-- branch = "0.1.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		"nvim-tree/nvim-web-devicons",
		{ "nvim-telescope/telescope-ui-select.nvim" },
	},
	config = function()
		local builtin = require("telescope.builtin")
		local telescope = require("telescope")

		telescope.setup({
			defaults = {
				path_display = { "smart" },
			},
			extensions = {
				["ui-select"] = {
					require("telescope.themes").get_dropdown(),
				},
				-- ["fzf"] = {},
			},
		})

		-- NOTE:
		-- Lists all branches with log preview, checkout action <cr>, track action <C-t>, rebase action<C-r>, create action <C-a>, switch action <C-s>, delete action <C-d> and merge action <C-y>

		-- telescope.load_extension("fzf")
		telescope.load_extension("ui-select")
		vim.keymap.set("n", "<leader>hf", builtin.find_files, { desc = "Telescope find files" })
		vim.keymap.set("n", "<leader>hs", builtin.live_grep, { desc = "Telescope search in files" })
		vim.keymap.set("n", "<leader>hg", builtin.git_files, { desc = "Telescope find git files" })
		vim.keymap.set("n", "<leader>hb", builtin.git_branches, { desc = "Telescope find git branches" })
		vim.keymap.set("n", "<leader>hk", builtin.keymaps, { desc = "Telescope find keymaps" })
		vim.keymap.set("n", "<leader>hq", builtin.builtin, { desc = "Telescope select search" })
		vim.keymap.set("n", "<leader>hws", function()
			local word = vim.fn.expand("<cword>")
			builtin.grep_string({ search = word })
		end, { desc = "Telescope word grep" })
		vim.keymap.set("n", "<leader>hWs", function()
			local word = vim.fn.expand("<cWORD>")
			builtin.grep_string({ search = word })
		end, { desc = "Telescope continuous word grep" })
		vim.keymap.set("n", "<leader>vh", builtin.help_tags, { desc = "Telescope Help tags" })
		vim.keymap.set("n", "<leader>ho", builtin.buffers, { desc = "Telescope buffers" })
		vim.keymap.set("n", "<leader>h.", builtin.oldfiles, { desc = 'Telescope search Recent Files ("." for repeat)' })
		vim.keymap.set("n", "<leader>ht", "<cmd>TodoTelescope<cr>", { desc = "Find todos" })
		vim.keymap.set("n", "<leader>/", function()
			builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
				winblend = 10,
				previewer = false,
			}))
		end, { desc = "[/] Fuzzily search in current buffer" })
		vim.keymap.set("n", "<leader>h/", function()
			builtin.live_grep({
				grep_open_files = true,
				prompt_title = "Live Grep in Open Files",
			})
		end, { desc = "Telescope search [/] in Open Files" })

		vim.keymap.set("n", "<leader>hn", function()
			builtin.find_files({ cwd = vim.fn.stdpath("config") })
		end, { desc = "Telescope search neovim files" })
	end,
}
