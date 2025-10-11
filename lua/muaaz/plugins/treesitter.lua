return {
	"nvim-treesitter/nvim-treesitter",
	event = { "BufReadPre", "BufNewFile" },
	branch = "master",
	lazy = false,
	dependencies = {
		"windwp/nvim-ts-autotag",
		{
			"nvim-treesitter/nvim-treesitter-textobjects",
			after = "nvim-treesitter",
			requires = "nvim-treesitter/nvim-treesitter",
		},
	},
	build = ":TSUpdate",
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
	end,
}
