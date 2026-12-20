return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	-- harpoon is one of the heavier plugins on startup; load it on first use.
	keys = {
		"<leader>a",
		"<leader>hc",
		"<leader>e",
		"<leader>j",
		"<leader>k",
		"<leader>l",
		"<leader>;",
		"<C-e>",
	},
	config = function()
		local harpoon = require("harpoon")

		-- REQUIRED
		harpoon:setup()
		-- REQUIRED

		vim.keymap.set("n", "<leader>a", function()
			harpoon:list():add()
		end, { desc = "Add to harpoon menu" })
		vim.keymap.set("n", "<leader>hc", function()
			harpoon:list():clear()
		end, { desc = "Clear harpoon menu" })
		vim.keymap.set("n", "<leader>e", function()
			harpoon.ui:toggle_quick_menu(harpoon:list())
		end, { desc = "Open harpoon menu" })

		vim.keymap.set("n", "<leader>j", function()
			harpoon:list():select(1)
		end, { desc = "Open harpoon file 1" })
		vim.keymap.set("n", "<leader>k", function()
			harpoon:list():select(2)
		end, { desc = "Open harpoon file 2" })
		vim.keymap.set("n", "<leader>l", function()
			harpoon:list():select(3)
		end, { desc = "Open harpoon file 3" })
		vim.keymap.set("n", "<leader>;", function()
			harpoon:list():select(4)
		end, { desc = "Open harpoon file 4" })

		-- Toggle previous & next buffers stored within Harpoon list
		-- vim.keymap.set("n", "<leader><S-N>", function()
		-- 	harpoon:list():prev()
		-- end)
		-- vim.keymap.set("n", "<leader>n", function()
		-- 	harpoon:list():next()
		-- end)

		local conf = require("telescope.config").values
		local function toggle_telescope(harpoon_files)
			local file_paths = {}
			for _, item in ipairs(harpoon_files.items) do
				table.insert(file_paths, item.value)
			end

			require("telescope.pickers")
				.new({}, {
					prompt_title = "Harpoon",
					finder = require("telescope.finders").new_table({
						results = file_paths,
					}),
					previewer = conf.file_previewer({}),
					sorter = conf.generic_sorter({}),
				})
				:find()
		end

		vim.keymap.set("n", "<C-e>", function()
			toggle_telescope(harpoon:list())
		end, { desc = "Open harpoon window" })
	end,
}
