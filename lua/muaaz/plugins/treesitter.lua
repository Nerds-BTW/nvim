return {
	"nvim-treesitter/nvim-treesitter",
	-- The current nvim-treesitter rewrite must be available during startup.
	-- It replaces the old `nvim-treesitter.configs` module.
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	dependencies = {
		"windwp/nvim-ts-autotag",
		"nvim-treesitter/nvim-treesitter-textobjects",
		"nvim-treesitter/nvim-treesitter-context",
	},
	config = function()
		local languages = {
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
		}

		require("nvim-treesitter").setup({})
		require("nvim-treesitter").install(languages)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = languages,
			callback = function(args)
				pcall(vim.treesitter.start, args.buf)
				vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})

		require("nvim-ts-autotag").setup()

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
