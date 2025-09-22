vim.g.have_nerd_font = true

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

vim.opt.undodir = "D:/.vim/undodir"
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

opt.timeoutlen = 1000

opt.updatetime = 100

opt.scrolloff = 5
opt.hlsearch = false

opt.fillchars:append({ eob = " " })

-- opt.winborder = "rounded"

opt.fileformat = "unix"

opt.shell = "C:\\Windows\\System32\\cmd.exe"
