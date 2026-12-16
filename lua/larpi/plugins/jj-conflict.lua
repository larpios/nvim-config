return {
    'larpios/jj-conflict.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
        'folke/snacks.nvim',
        {
            'nvim-lualine/lualine.nvim',
            optional = true,
            config = function()
                local lualine = require('lualine')
                local curr = lualine.get_config()
                table.insert(curr.sections.lualine_z, 1, require('jj-conflict.statusline').get_status)
                lualine.setup(curr)
            end,
        },
    },
    cmd = {
        'JjConflictList',
        'JjConflictChooseBoth',
        'JjConflictChooseNone',
        'JjConflictChooseOurs',
        'JjConflictChooseTheirs',
        'JjConflictNextConflict',
        'JjConflictPrevConflict',
        'JjConflictSquash',
        'JjConflictResolve',
        'JjConflictLog',
        'JjConflictStatus',
        'JjConflictDiff',
    },
    opts = {
        default_mappings = true,
        desc_prefix = '[JjConflict]',
    },
}
