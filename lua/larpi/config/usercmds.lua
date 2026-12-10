local fn = require('larpi.utils.fn')
-- In init.lua or via vim.cmd in vimrc
vim.api.nvim_create_user_command('Reverse', function(opts)
    local start_line, end_line

    -- When invoked from visual/select mode, use current visual anchor (v) and cursor (.)
    -- The '< and '> marks are only set AFTER leaving visual mode
    local mode = vim.fn.mode()
    if mode == 'v' or mode == 'V' or mode == '\22' then -- \22 is Ctrl-V (visual block)
        local v_pos = vim.fn.getpos('v')
        local dot_pos = vim.fn.getpos('.')
        start_line = v_pos[2]
        end_line = dot_pos[2]
    elseif opts.range == 2 then
        start_line = opts.line1
        end_line = opts.line2
    else
        start_line = 1
        end_line = vim.fn.line('$')
    end

    fn.reverse_lines(start_line, end_line)
end, { range = '%', bang = true })
