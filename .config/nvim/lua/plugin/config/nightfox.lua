require('nightfox').setup({
    options = { transparent = true },
    groups = {
        carbonfox = {
            Visual = { fg = '#b3c3cc', bg = '#384851' },
        },
    },
})

vim.cmd.colorscheme('carbonfox')
