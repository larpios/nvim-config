vim.api.nvim_create_autocmd('TextPutPost', {
    group = vim.api.nvim_create_augroup('HightlightPutText', {}),
    desc = 'Highlight put text',
    callback = function()
        vim.hl.hl_op({ higroup = 'IncSearch', timeout = 200 })

        local ev = vim.v.event
        -- Notify when yanked to the clipboard
        if ev.regname == '+' then
            vim.notify('Yanked to the Clipboard')
        end
    end,
})

vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
    group = vim.api.nvim_create_augroup('KeymapRead', {}),
    desc = 'Recognize *.keymap files as C files',
    pattern = '*.keymap',
    callback = function()
        vim.bo.filetype = 'c'
    end,
})

vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile' }, {
    group = vim.api.nvim_create_augroup('MarkdownRead', {}),
    desc = 'Add useful keymaps for markdown files',
    pattern = { '*.markdown', '*.md', '*.txt' },
    callback = function()
        local get_selection_range = function()
            local pos1 = vim.list_slice(vim.fn.getpos('v'), 2, 3)
            local pos2 = vim.list_slice(vim.fn.getpos('.'), 2, 3)
            local start_tbl, end_tbl
            if pos1[1] < pos2[1] or (pos1[1] == pos2[1] and pos1[2] <= pos2[2]) then
                start_tbl = pos1
                end_tbl = pos2
            else
                start_tbl = pos2
                end_tbl = pos1
            end
            if vim.fn.mode() == 'V' then
                start_tbl[2] = 1
            end

            -- Append end_tbl to start_tbl
            for _, val in ipairs(end_tbl) do
                table.insert(start_tbl, val)
            end

            return start_tbl
        end

        local toggle_marker = function(sym)
            -- Get the current mode
            local mode = vim.api.nvim_get_mode().mode

            -- Check if we're in any visual mode
            if not (mode:sub(1, 1) == 'v' or mode:sub(1, 1) == 'V' or mode:sub(1, 1) == '\22') then
                return
            end

            -- Get the visual selection range
            local start_row, start_col, end_row, end_col = unpack(get_selection_range())

            -- Check if the entire selection is wrapped with the marker
            local first_char = vim.api.nvim_buf_get_text(0, start_row - 1, start_col - 1, start_row - 1, start_col - 1 + #sym, {})[1]
            local last_char = vim.api.nvim_buf_get_text(0, end_row - 1, end_col - #sym, end_row - 1, end_col, {})[1]

            local need_remove = first_char == last_char and first_char == sym

            if need_remove then
                -- Remove markers
                vim.api.nvim_buf_set_text(0, start_row - 1, start_col - 1, start_row - 1, start_col + #sym - 1, { '' })
                if start_row == end_row then
                    end_col = end_col - #sym
                end
                vim.api.nvim_buf_set_text(0, end_row - 1, end_col - #sym, end_row - 1, end_col, { '' })
                end_col = end_col - #sym
            else
                -- Add markers
                vim.api.nvim_buf_set_text(0, start_row - 1, start_col - 1, start_row - 1, start_col - 1, { sym })
                if start_row == end_row then
                    end_col = end_col + #sym
                end
                vim.api.nvim_buf_set_text(0, end_row - 1, end_col, end_row - 1, end_col, { sym })
                end_col = end_col + 1
            end

            -- Reselect the modified text
            local compensate = need_remove and 0 or (#sym - 1)
            vim.api.nvim_win_set_cursor(0, { start_row, start_col - 1 })
            vim.cmd('normal! \27')
            vim.cmd('normal! ' .. mode)
            vim.api.nvim_win_set_cursor(0, { end_row, end_col - 1 + compensate })
        end

        local marks = {
            { symbol = '**', key = 'b', name = 'Bold' },
            { symbol = '_', key = 'i', name = 'Italics' },
            { symbol = '~~', key = 't', name = 'Strikethrough' },
            { symbol = '`', key = 'c', name = 'Inline Code' },
            { symbol = '$', key = 'm', name = 'Math' },
        }

        for _, m in ipairs(marks) do
            vim.keymap.set('x', '<C-' .. m.key .. '>', function()
                toggle_marker(m.symbol)
            end, { desc = 'Toggle ' .. m.name })
        end

        ------------------

        -- Enable spell check for English
        --
        vim.o.spell = true
        vim.o.spelllang = 'en_us'
        vim.notify('Spell check enabled for English')
    end,
})

-- When a help window opens, force it to move to the right
vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('HelpPageRead', {}),
    desc = 'Move help window to the right',
    pattern = { 'help', 'man' },
    callback = function()
        vim.cmd('wincmd L')
    end,
})

vim.api.nvim_create_autocmd('BufWritePost', {
    group = vim.api.nvim_create_augroup('ReloadKitty', {}),
    desc = 'Automatically reload kitty config',
    pattern = '**/.config/kitty/*.conf',
    callback = function()
        vim.cmd('silent !bash -c "kitty @ load-config"')
        vim.notify('Reloaded Kitty config')
    end,
})

vim.api.nvim_create_autocmd({ 'VimEnter', 'VimResume' }, {
    group = vim.api.nvim_create_augroup('KittyFocus', {}),
    desc = 'Tell Kitty that Neovim has focus',
    callback = function()
        io.stdout:write('\x1b]22;IS_NVIM=1\x1b\\')
    end,
})

vim.api.nvim_create_autocmd({ 'VimLeave', 'VimSuspend' }, {
    group = vim.api.nvim_create_augroup('KittyFocus', {}),
    desc = 'Tell Kitty that Neovim has lost focus',
    callback = function()
        io.stdout:write('\x1b]22;IS_NVIM=\x1b\\')
    end,
})

vim.api.nvim_create_autocmd('BufReadPre', {
    group = vim.api.nvim_create_augroup('WrapText', {}),
    desc = 'Enable wrap for text files',
    pattern = { '*.md', '*.markdown', '*.txt' },
    callback = function()
        vim.o.wrap = true
    end,
})

vim.api.nvim_create_autocmd('VimEnter', {
    group = vim.api.nvim_create_augroup('CdIntoArg', {}),
    desc = "Change directory into the first argument if it's a directory",
    callback = function()
        if vim.fn.argc() > 0 then
            local arg = vim.fn.argv(0)
            if type(arg) ~= 'string' then
                return
            end

            if vim.fn.isdirectory(arg) == 1 then
                vim.api.nvim_set_current_dir(arg)
            end
        end
    end,
})

vim.api.nvim_create_autocmd('VimEnter', {
    group = vim.api.nvim_create_augroup('RemoveSessionFile', {}),
    desc = 'Remove remnant Session.vim',
    callback = function()
        local session_file = 'Session.vim'

        if vim.fn.filereadable(session_file) == 1 then
            vim.fn.delete(session_file)
        end
    end,
})

vim.api.nvim_create_autocmd('BufWritePost', {
    group = vim.api.nvim_create_augroup('BufWritePostGroup', {}),
    desc = 'Notify after writing to a buffer',
    callback = function(ev)
        vim.notify('Written to the file `' .. vim.api.nvim_buf_get_name(ev.buf) .. '`.')
    end,
})

local last ---@type vim.event.cmdatom.data?
vim.api.nvim_create_autocmd('CmdAtom', {
    callback = function(ev)
        local is_redo_or_undo = ev.data.changed and (ev.data.undoseq or 0) <= (vim.b[ev.buf].maxseq or 0)
        vim.b[ev.buf].maxseq = math.max(vim.b[ev.buf].maxseq or 0, ev.data.undoseq or 0)
        if ev.data.changed and not is_redo_or_undo and ev.data.lhs ~= '.' then
            last = ev.data
        end
    end,
})
vim.keymap.set('n', '.', function()
    -- Multicursors: degrade to builtin "." (cascades).
    local mc = vim.api.nvim_create_namespace('nvim.multicursor')
    if #vim.api.nvim_buf_get_extmarks(0, mc, 0, -1, { limit = 1 }) > 0 then
        vim.api.nvim_feedkeys('.', 'n', false)
        return
    end
    -- CmdAtom is deferred; schedule the replay, in case "." follows an edit.
    vim.schedule(function()
        if last then
            vim.api.nvim_feedkeys(last.keys or last.lhs, last.keys and 'n' or 'm', false)
        end
    end)
end)
