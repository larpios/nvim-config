return {
    'mrjones2014/smart-splits.nvim',
    dependencies = {
        {
            'smart-splits-nvim/backend-wezterm',
            opts = {
                -- name/path of the wezterm binary; used only by :checkhealth's diagnostic version probe,
                -- never on any hot path (see "How it works")
                cli_path = 'wezterm',
            },
        },
        {
            'adriankarlen/smart-splits-backend-herdr',
            main = 'smart-splits-backend-herdr',
            opts = {},
        },
    },
    opts = {
        mux = { backend = { 'smart-splits-backend-herdr', 'smart-splits-backend-wezterm' } },
    },

    keys = {
        {
            '<A-h>',
            function()
                require('smart-splits').resize_left()
            end,
        },
        {
            '<A-j>',
            function()
                require('smart-splits').resize_down()
            end,
        },
        {
            '<A-k>',
            function()
                require('smart-splits').resize_up()
            end,
        },
        {
            '<A-l>',
            function()
                require('smart-splits').resize_right()
            end,
        },
        {
            '<C-h>',
            function()
                require('smart-splits').move_cursor_left()
            end,
        },
        {
            '<C-j>',
            function()
                require('smart-splits').move_cursor_down()
            end,
        },
        {
            '<C-k>',
            function()
                require('smart-splits').move_cursor_up()
            end,
        },
        {
            '<C-l>',
            function()
                require('smart-splits').move_cursor_right()
            end,
        },
        {
            '<C-\\>',
            function()
                require('smart-splits').move_cursor_previous()
            end,
        },
        {
            '<Leader><Leader>h',
            function()
                require('smart-splits').swap_buf_left()
            end,
        },
        {
            '<Leader><Leader>j',
            function()
                require('smart-splits').swap_buf_down()
            end,
        },
        {
            '<Leader><Leader>k',
            function()
                require('smart-splits').swap_buf_up()
            end,
        },
        {
            '<Leader><Leader>l',
            function()
                require('smart-splits').swap_buf_right()
            end,
        },
    },
}
