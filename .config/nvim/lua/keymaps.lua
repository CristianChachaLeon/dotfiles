-- Keymaps --
vim.g.mapleader = ' '
vim.keymap.set('n','<leader>w', '<cmd>wall<CR>', {desc ='Save all modified buffers'})
vim.keymap.set('n','<Esc>', '<cmd>nohlsearch<CR>', {desc ='Clear search highlight'})

vim.keymap.set('n', 'n' , 'nzz', { desc= 'Center cursor while jumping next'})
vim.keymap.set('n', 'N' , 'Nzz', { desc= 'Center cursor while jumping next'})

vim.keymap.set('n', 'J', 'mzJ`z', { desc = 'Keep cursor location while joining lines' })

vim.keymap.set('n', 'c*', '*Ncgn', { desc = 'Change all occurrences of a word' })

vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move selected lines down' })
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move selected lines up' })

-- Minimal build system
local function build(cmd_make, cmd_cmake)
    local system = vim.fn.filereadable('Makefile') == 1 and 'make'
        or vim.fn.filereadable('CMakeLists.txt') == 1 and 'cmake'

    local cmd = { make = cmd_make,cmake = cmd_cmake}

    if not cmd or cmd == '' then
      vim.notify(
            system == 'make' and 'Makefile does not require configuration'
                or 'No build system found', vim.log.levels.INFO)
      return
    end

    vim.cmd('!' .. cmd[system])
end

vim.keymap.set('n', '<leader>m', function() build('make', 'cmake --build build') end, { desc = 'Build project' })
vim.keymap.set('n', '<leader>r', function() build('make run', 'cmake --build build && ./build/app') end, { desc = 'Run project' })
vim.keymap.set('n', '<leader>c', function() build('', 'cmake -S . -B build') end, { desc = 'Configure project' })
