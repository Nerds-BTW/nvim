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

		-- Only invoke the installer when a parser is actually missing. Calling
		-- install() every launch re-checks every language and adds startup work.
		local installed = {}
		for _, parser in ipairs(require("nvim-treesitter").get_installed()) do
			installed[parser] = true
		end
		local missing = vim.tbl_filter(function(lang)
			return not installed[lang]
		end, languages)
		if #missing > 0 then
			require("nvim-treesitter").install(missing)
		end

		local function is_big_file(bufnr)
			if vim.b[bufnr].bigfile then
				return true
			end
			local name = vim.api.nvim_buf_get_name(bufnr)
			local stat = name ~= "" and vim.uv.fs_stat(name) or nil
			if stat and stat.size > 1024 * 1024 then
				vim.b[bufnr].bigfile = true
				return true
			end
			return vim.api.nvim_buf_line_count(bufnr) > 5000
				and (stat and stat.size or 0) > 200 * 1024
		end

		vim.api.nvim_create_autocmd("FileType", {
			pattern = languages,
			callback = function(args)
				-- Skip syntax parsing on very large files; it is the main
				-- source of scroll/typing lag there. (snacks.bigfile also
				-- catches >1.5MB files by setting filetype to "bigfile".)
				if is_big_file(args.buf) then
					vim.b[args.buf].bigfile = true
					pcall(vim.treesitter.stop, args.buf)
					return
				end

				pcall(vim.treesitter.start, args.buf)
				vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})

		-- If snacks.bigfile (or anything else) marks a buffer as "bigfile",
		-- make sure treesitter is stopped for it.
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "bigfile",
			callback = function(args)
				vim.b[args.buf].bigfile = true
				pcall(vim.treesitter.stop, args.buf)
			end,
		})

		require("nvim-ts-autotag").setup()

		require("treesitter-context").setup({
			enable = true,
			max_lines = 5,
			trim_scope = "outer",
			-- "cursor" recalculates context on every scroll; "topline" only
			-- updates when the top of the window changes.
			mode = "topline",
			separator = nil,
			zindex = 20,
		})
	end,
}
