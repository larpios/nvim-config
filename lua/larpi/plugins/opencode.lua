return {
    'nickjvandyke/opencode.nvim',
    dependencies = {
        {
            -- `snacks.nvim` integration is recommended, but optional
            ---@module "snacks" <- Loads `snacks.nvim` types for configuration intellisense
            'folke/snacks.nvim',
            optional = true,
            opts = {
                input = {}, -- Enhances `ask()`
                picker = { -- Enhances `select()`
                    actions = {
                        opencode_send = function(...)
                            return require('opencode').snacks_picker_send(...)
                        end,
                    },
                    win = {
                        input = {
                            keys = {
                                ['<a-a>'] = { 'opencode_send', mode = { 'n', 'i' } },
                            },
                        },
                    },
                },
            },
        },
        {
            'nvim-lualine/lualine.nvim',
            optional = true,
            config = function()
                local lualine = require('lualine')
                local curr = lualine.get_config()
                table.insert(curr.sections.lualine_z, 1, require('opencode').statusline)
                lualine.setup(curr)
            end,
        },
    },
    keys = {
        -- Recommended/example keymaps
        {
            '<Leader>aoa',
            function()
                require('opencode').ask('@this: ')
            end,
            mode = { 'n', 'x' },
            desc = '[Opencode] Ask opencode…',
        },
        {
            '<Leader>aox',
            function()
                require('opencode').select()
            end,
            mode = { 'n', 'x' },
            desc = '[Opencode] Execute opencode action…',
        },
        {
            'go',
            function()
                return require('opencode').operator('@this')
            end,
            mode = { 'n', 'x' },
            expr = true,
            desc = '[Opencode] Add range to opencode',
        },
        {
            'goo',
            function()
                return require('opencode').operator('@this ') .. '_'
            end,
            mode = 'n',
            expr = true,
            desc = '[Opencode] Add line to opencode',
        },
    },
    init = function()
        vim.g.opencode_opts = {
            events = {
                permissions = {
                    edits = {
                        enabled = false,
                    },
                },
            },
        }
    end,
}
