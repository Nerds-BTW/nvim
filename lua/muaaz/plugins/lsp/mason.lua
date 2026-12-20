return {
	"williamboman/mason.nvim",
	-- Nothing here is needed until you open the Mason UI or install tools.
	cmd = { "Mason", "MasonInstall", "MasonLog", "MasonToolsInstall", "MasonToolsUpdate" },
	dependencies = {
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		local mason = require("mason")
		local mason_lspconfig = require("mason-lspconfig")
		local mason_tool_installer = require("mason-tool-installer")

		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})

		mason_lspconfig.setup({
			-- Servers are enabled explicitly in lspconfig.lua. Without this,
			-- Mason also enables every installed server (including unrelated ones).
			automatic_enable = false,
			ensure_installed = {
				"ts_ls",
				"html",
				"cssls",
				"tailwindcss",
				"lua_ls",
				"pyright",
				"eslint",
				"intelephense",

				-- Go
				"gopls",
			},
		})

		mason_tool_installer.setup({
			-- Don't re-check/install every tool on every launch. Use
			-- `:MasonToolsInstall` when you actually want to update them.
			run_on_start = false,
			ensure_installed = {
				"prettier",
				"stylua",
				"isort",
				"black",
				"pylint",
				"eslint_d",
				"blade-formatter",
				"php-cs-fixer",

				-- Go tools
				"goimports",
				"gofumpt",
				"golangci-lint",
				"delve",
			},
		})
	end,
}
