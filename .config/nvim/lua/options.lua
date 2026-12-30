vim.o.signcolumn = "yes"
vim.o.laststatus = 0 
vim.opt.shortmess:remove('F') -- Show file name when switching buffer

vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.expandtab = true
vim.o.textwidth = 100 
vim.o.breakindent = true
vim.o.scrolloff = 4
vim.o.mousescroll = 'ver:2,hor:2'
vim.o.smoothscroll = true

vim.o.clipboard = 'unnamedplus' -- Use system clipboard

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.undofile = true
vim.o.winborder = 'rounded'

vim.opt.formatoptions:remove("o")

vim.opt.completeopt = {'fuzzy', 'menuone', 'noinsert', 'popup', }
vim.opt.timeout = true
vim.opt.timeoutlen = 250

  vim.g.c_syntax_for_h = true

-- Theme
vim.pack.add {'https://github.com/folke/tokyonight.nvim'}

require('tokyonight').setup({
	style = 'night',
	transparent = true,
	styles = {floats = 'transparent'},
})

vim.cmd.colorscheme('tokyonight')

