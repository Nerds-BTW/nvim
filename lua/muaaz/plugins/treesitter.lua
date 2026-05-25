return {
	"nvim-treesitter/nvim-treesitter",
	event = { "BufReadPre", "BufNewFile" },
	branch = "master",
	build = ":TSUpdate",
	dependencies = {
		"windwp/nvim-ts-autotag",
		"nvim-treesitter/nvim-treesitter-textobjects",
		"nvim-treesitter/nvim-treesitter-context",
	},
	config = function()
		require("nvim-treesitter.install").compilers = { "gcc" }

		require("nvim-treesitter.configs").setup({
			ensure_installed = {
				"c",
				"vim",
				"vimdoc",
				"bash",
				"regex",
				"cpp",
				"lua",
				"html",
				"javascript",
				"python",
				"blade",
				"css",
				"php",
				"toml",
				"go",
				"gomod",
				"gowork",
				"gosum",
			},
			highlight = {
				enable = true,
			},
			indent = {
				enable = true,
			},
			autotag = {
				enable = true,
			},
		})

		require("treesitter-context").setup({
			enable = true,
			max_lines = 5,
			trim_scope = "outer",
			mode = "cursor",
			separator = nil,
			zindex = 20,
		})
	end,
}
