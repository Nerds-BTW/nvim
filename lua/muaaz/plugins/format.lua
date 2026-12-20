return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufWritePre", "BufNewFile" },
	cmd = { "ConformInfo" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				json = { "prettier" },
				php = { "php-cs-fixer" },
				blade = { "blade-formatter" },
				markdown = { "prettier" },
				lua = { "stylua" },
				python = { "isort", "black" },
			},
			-- Format after saving so the UI never blocks. conform only allows
			-- async formatting through format_after_save (format_on_save is
			-- always synchronous). Skip huge files to keep saves instant.
			format_after_save = function(bufnr)
				if vim.api.nvim_buf_line_count(bufnr) > 5000 then
					return nil
				end
				return {
					lsp_fallback = true,
					timeout_ms = 1000,
				}
			end,
			formatters = {
				["php-cs-fixer"] = {
					command = "php-cs-fixer",
					args = {
						"fix",
						"--rules=@PSR12", -- Formatting preset. Other presets are available, see the php-cs-fixer docs.
						"$FILENAME",
					},
					stdin = false,
				},
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>mf", function()
			conform.format({
				lsp_fallback = true,
				async = true,
				timeout_ms = 1000,
			})
		end, { desc = "Format file or range " })
	end,
}
