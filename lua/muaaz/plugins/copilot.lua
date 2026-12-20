return {
	"github/copilot.vim",
	-- Copilot's language server is expensive (~2.7s warm-up) and slows insert
	-- mode. Only pay for it once you actually enter insert mode.
	event = { "InsertEnter" },
	cmd = "Copilot",
}
