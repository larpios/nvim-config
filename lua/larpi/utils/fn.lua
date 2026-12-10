local M = {}

---@param action function Action to perform
---@param timeout_ms? integer Timeout in milliseconds
---@return any ret Return value from the `action` function
function M.with_bash(action, timeout_ms)
    local new_shell = vim.fn.has('unix') == 1 and 'bash' or 'cmd.exe'
    local prev_shell = vim.o.shell

    if prev_shell == new_shell then
        return action()
    end

    timeout_ms = timeout_ms or 100

    vim.o.shell = new_shell
    local ret = action()

    vim.defer_fn(function()
        vim.o.shell = prev_shell
    end, timeout_ms)

    return ret
end

---Get highlighted text
---@return string text Highlighted text
function M.get_highlighted_text()
    local start_pos = vim.fn.getpos('v')
    local end_pos = vim.fn.getpos('.')

    local lines = vim.fn.getregion(start_pos, end_pos, { type = vim.fn.mode() })
    local text = table.concat(lines, '\n')

    return text
end

---Reverse lines
---@param start_line integer Index of the start line
---@param end_line integer Index of the end line
function M.reverse_lines(start_line, end_line)
    -- Ensure the lines exist
    if start_line < 1 or end_line < 1 or start_line > vim.fn.line('$') or end_line > vim.fn.line('$') then
        vim.notify('Reverse: invalid line range ' .. start_line .. '-' .. end_line, vim.log.levels.ERROR)
        return
    end

    -- Swap lines from start_line to end_line
    local t1, t2 = start_line, end_line
    if t1 > t2 then
        t1, t2 = t2, t1
    end

    local diff = t2 - t1 + 1
    local counter = math.floor(diff / 2)

    while counter > 0 do
        local text1 = vim.fn.getline(t1)
        local text2 = vim.fn.getline(t2)

        vim.fn.setline(t1, text2)
        vim.fn.setline(t2, text1)

        t1 = t1 + 1
        t2 = t2 - 1
        counter = counter - 1
    end
end

return M
