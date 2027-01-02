require('snacks').setup({
    explorer = { enabled = true },
    indent = {
        enabled = true,
        animate = { enabled = false },
    },
    picker = {
        sources = {
            -- Show dotfiles, but keep gitignored files hidden (toggle with H / I in the explorer)
            explorer = {
                hidden = true,
                exclude = { '.git', '.DS_Store' },
            },
            files = { hidden = true },
            grep = { hidden = true },
        },
    },
    terminal = {
        -- Stay in normal mode when moving into a terminal window (toggling it open still starts in terminal mode)
        auto_insert = false,
        -- Pass <Esc> straight through to the program; use <C-]> to leave terminal mode
        win = { keys = { term_normal = false } },
    },
})

-- Top Pickers & Explorer
vim.keymap.set('n', '<leader>,', function() Snacks.picker.buffers() end)
vim.keymap.set('n', '<leader>/', function() Snacks.picker.grep() end)
vim.keymap.set('n', '<leader>e', function() Snacks.picker.explorer() end)
-- find
vim.keymap.set('n', '<leader>ff', function() Snacks.picker.files() end)
-- Other
vim.keymap.set('n', '<leader>.', function() Snacks.scratch() end)
vim.keymap.set('n', '<leader>bd', function() Snacks.bufdelete() end)
-- Terminal
local function toggle_terminal() Snacks.terminal() end
vim.keymap.set({ 'n', 't' }, '<C-/>', toggle_terminal, { desc = 'Toggle Terminal' })
vim.keymap.set({ 'n', 't' }, '<C-_>', toggle_terminal, { desc = 'Toggle Terminal' })
vim.keymap.set('n', '<leader>tt', toggle_terminal, { desc = 'Toggle Terminal' })
