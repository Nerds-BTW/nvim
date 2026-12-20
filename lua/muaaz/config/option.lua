vim.g.have_nerd_font = true

-- Mason installs LSP servers into its own bin directory, and mason.nvim normally
-- adds that directory to PATH when it is set up. But mason.nvim is lazy-loaded
-- here (it only loads on :Mason commands), so that never happens before
-- nvim-lspconfig tries to start servers. Add it up front so servers installed by
-- Mason (pyright, lua_ls, ts_ls, ...) can be found.
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if vim.fn.isdirectory(mason_bin) == 1 and not vim.env.PATH:find(mason_bin, 1, true) then
	vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
end

-- Don't load the optional Python/Perl/Ruby remote-plugin providers. They add
-- startup work and this config doesn't use them. Remove a line to re-enable.
vim.g.loaded_python3_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

local opt = vim.opt

opt.clipboard = "unnamedplus"
opt.showmode = false

opt.relativenumber = true
opt.number = true

-- tabs & indentation
opt.tabstop = 4 -- 4 spaces for tabs (prettier default)
opt.shiftwidth = 4 -- 4 spaces for indent width
opt.softtabstop = 4
opt.expandtab = true -- expand tab to spaces
opt.autoindent = true -- copy indent from current line when starting new one
opt.smartindent = true
opt.breakindent = true

opt.swapfile = false
opt.backup = false

vim.opt.undodir = "/home/maaza/.vim/undodir"
vim.opt.undofile = true

-- backspace
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position

-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom

opt.cursorline = true

opt.termguicolors = true
opt.background = "dark" -- colorschemes that can be light or dark will be made dark
opt.signcolumn = "yes" -- show sign column so that text doesn't shift

opt.mouse = "a"

-- search settings
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true -- if you include mixed case in your search, assumes you want case-sensitive

opt.timeoutlen = 300

opt.updatetime = 300

opt.scrolloff = 5
opt.hlsearch = false

opt.fillchars:append({ eob = " " })

-- opt.winborder = "rounded"

opt.fileformat = "unix"

opt.shell = "/usr/bin/zsh"
