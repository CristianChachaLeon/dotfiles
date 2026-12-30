vim.pack.add({
	'https://github.com/stevearc/oil.nvim',
	'https://github.com/nvim-treesitter/nvim-treesitter',
	'https://github.com/nvim-telescope/telescope.nvim',
	'https://github.com/nvim-lua/plenary.nvim',
})

-- Oil 
require("oil").setup({
 skip_confirm_for_simple_edits = true,
 keymaps = {
	 ["<C-v>"] = { "actions.select", opts = { vertical = true } },
	 ["<C-s>"] = false 
  },
})

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Treesitter
-- require('nvim-treesitter').install({'c','cpp','make','bash'})

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'c', 'cpp', 'make', 'bash' },
  callback = function()
    pcall(vim.treesitter.start)
  end,
})


-- Telescope
vim.keymap.set("n", "<leader><leader>", function()
    require("telescope.builtin").buffers()
end, { desc = "Search buffers" })

vim.keymap.set("n", "<leader>ff", function()
    require("telescope.builtin").find_files()
end, { desc = "Find Files" })

vim.keymap.set("n", "<leader>fg", function()
    require("telescope.builtin").live_grep()
end, { desc = "Find with grep" })

vim.keymap.set("n", "<leader>fh", function()
    require("telescope.builtin").help_tags()
end, { desc = "Find Help" })
