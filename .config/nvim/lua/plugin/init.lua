local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
    {
        'EdenEast/nightfox.nvim',
        priority = 1000,
        lazy = false,
        config = function()
            require('plugin.config.nightfox')
        end,
    },
    {
        'folke/snacks.nvim',
        priority = 1000,
        lazy = false,
        config = function()
            require('plugin.config.snacks')
        end,
    },
    {
        'akinsho/bufferline.nvim',
        version = '*',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {},
    },
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {},
    },
    {
        'zbirenbaum/copilot.lua',
        cmd = 'Copilot',
        event = 'InsertEnter',
        opts = {
            suggestion = { auto_trigger = true },
        },
    },
    {
        'CopilotC-Nvim/CopilotChat.nvim',
        dependencies = {
            { 'nvim-lua/plenary.nvim', branch = 'master' },
            { 'zbirenbaum/copilot.lua' },
        },
        build = 'make tiktoken',
        cmd = {
            'CopilotChat',
            'CopilotChatClose',
            'CopilotChatCommit',
            'CopilotChatDocs',
            'CopilotChatExplain',
            'CopilotChatFix',
            'CopilotChatLoad',
            'CopilotChatModels',
            'CopilotChatOpen',
            'CopilotChatOptimize',
            'CopilotChatPrompts',
            'CopilotChatReset',
            'CopilotChatReview',
            'CopilotChatSave',
            'CopilotChatStop',
            'CopilotChatTests',
            'CopilotChatToggle',
        },
        opts = {},
    },
})
