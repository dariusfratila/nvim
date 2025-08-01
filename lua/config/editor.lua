-- core options (prime‑style)
local opt = vim.opt

-- line numbers
opt.number         = true
opt.relativenumber = true
opt.signcolumn     = 'yes:1'

-- tabs / indent
opt.tabstop     = 4
opt.shiftwidth  = 4
opt.expandtab   = true
opt.smartindent = true

-- search
opt.ignorecase = true
opt.smartcase  = true

-- visuals
opt.colorcolumn   = '100'
opt.termguicolors = true
opt.showmode      = false
opt.scrolloff     = 10

-- perf
opt.updatetime = 250
opt.timeoutlen = 300

-- clipboard WSL -> Windows
opt.clipboard = 'unnamedplus' -- needs win32yank.exe in PATH

-- files
opt.swapfile = false
opt.backup   = false
opt.undodir  = vim.fn.expand '~/.vim/undodir'
opt.undofile = true

-- minimal netrw fallback
vim.g.netrw_keepdir  = 0
vim.g.netrw_winsize  = 30
vim.g.netrw_liststyle = 3

-- terse startup
opt.shortmess = 'I'
