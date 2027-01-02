vim.g.mapleader = ' '

local map = vim.keymap.set

-- Command line (Emacs-style cursor movement)
map('c', '<C-a>', '<Home>', { desc = 'Move to Start of Line' })
map('c', '<C-b>', '<Left>', { desc = 'Move Left' })
map('c', '<C-e>', '<End>', { desc = 'Move to End of Line' })
map('c', '<C-f>', '<Right>', { desc = 'Move Right' })

-- Windows
map('n', '<C-h>', '<C-w>h', { desc = 'Go to Left Window' })
map('n', '<C-j>', '<C-w>j', { desc = 'Go to Lower Window' })
map('n', '<C-k>', '<C-w>k', { desc = 'Go to Upper Window' })
map('n', '<C-l>', '<C-w>l', { desc = 'Go to Right Window' })

-- Tab pages
map('n', '<leader>tH', '<Cmd>tabfirst<CR>', { desc = 'First Tab' })
map('n', '<leader>tL', '<Cmd>tablast<CR>', { desc = 'Last Tab' })
map('n', '<leader>th', '<Cmd>tabprevious<CR>', { desc = 'Previous Tab' })
map('n', '<leader>tl', '<Cmd>tabnext<CR>', { desc = 'Next Tab' })

-- Save & quit
map('n', '<leader>q', '<Cmd>q<CR>', { desc = 'Quit' })
map('n', '<leader>w', '<Cmd>w<CR>', { desc = 'Save' })
-- Not <leader>wq: sharing a prefix with <leader>w would delay saving by 'timeoutlen'
map('n', '<leader>x', '<Cmd>wq<CR>', { desc = 'Save and Quit' })

-- Other
map('n', 'q', '<Nop>', { desc = 'Disabled (Macro Recording)' })
map('t', '<C-]>', '<C-\\><C-n>', { desc = 'Leave Terminal Mode' })
