return {
	"folke/todo-comments.nvim",
	-- Highlighting can wait until after the UI is up; the commands/keys below
	-- let us load it on demand as well.
	event = "VeryLazy",
	cmd = { "TodoTelescope", "TodoQuickFix", "TodoLocList", "TodoTrouble" },
	keys = { "]t", "[t" },
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local todo_comments = require("todo-comments")

		-- set keymaps
		local keymap = vim.keymap -- for conciseness

		keymap.set("n", "]t", function()
			todo_comments.jump_next()
		end, { desc = "Next todo comment" })
		keymap.set("n", "[t", function()
			todo_comments.jump_prev()
		end, { desc = "Previous todo comment" })
		todo_comments.setup()
	end,
}
