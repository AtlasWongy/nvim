local M = {}

function M.if_statement()
    local start_line = vim.fn.line("'<")
    local end_line = vim.fn.line("'>")

    local condition = vim.fn.input("Condition: ")

    if condition == "" then
        return
    end

    local lines = vim.api.nvim_buf_get_lines(
        0,
        start_line - 1,
        end_line,
        false
    )

    -- Preserve the indentation level of the selected block
    local indent = lines[1]:match("^%s*") or ""

    -- Move the existing code one indentation level deeper
    local shift = string.rep(" ", vim.bo.shiftwidth)

    for i, line in ipairs(lines) do
        lines[i] = shift .. line
    end

    -- Add our preferred C-style conditional
    table.insert(lines, 1, indent .. "if (" .. condition .. ")")
    table.insert(lines, 2, indent .. "{")
    table.insert(lines, indent .. "}")

    vim.api.nvim_buf_set_lines(
        0,
        start_line - 1,
        end_line,
        false,
        lines
    )
end

function M.for_loop()
    local start_line = vim.fn.line("'<")
    local end_line = vim.fn.line("'>")

    local expression = vim.fn.input("For: ")

    if expression == "" then
        return
    end

    local lines = vim.api.nvim_buf_get_lines(
        0,
        start_line - 1,
        end_line,
        false
    )

    -- Preserve indentation of selected block
    local indent = lines[1]:match("^%s*") or ""

    -- Push existing code one indentation level deeper
    local shift = string.rep(" ", vim.bo.shiftwidth)

    for i, line in ipairs(lines) do
        lines[i] = shift .. line
    end

    -- Add for loop
    table.insert(lines, 1, indent .. "for (" .. expression .. ")")
    table.insert(lines, 2, indent .. "{")
    table.insert(lines, indent .. "}")

    vim.api.nvim_buf_set_lines(
        0,
        start_line - 1,
        end_line,
        false,
        lines
    )
end


function M.wrap_class()
    local start_line = vim.fn.line("'<")
    local end_line = vim.fn.line("'>")

    local name = vim.fn.input("Class name: ", "SampleClass")

    if name == "" then
        return
    end

    local lines = vim.api.nvim_buf_get_lines(
        0,
        start_line - 1,
        end_line,
        false
    )

    if #lines == 0 then
        return
    end

    local indent = lines[1]:match("^%s*") or ""
    local shift = string.rep(" ", vim.bo.shiftwidth)

    for i, line in ipairs(lines) do
        lines[i] = shift .. line
    end

    table.insert(lines, 1, indent .. "class " .. name)
    table.insert(lines, 2, indent .. "{")
    table.insert(lines, indent .. "}")

    vim.api.nvim_buf_set_lines(
        0,
        start_line - 1,
        end_line,
        false,
        lines
    )
end


function M.wrap_class()
    local start_line = vim.fn.line("'<")
    local end_line = vim.fn.line("'>")

    local name = vim.fn.input("Class name: ", "SampleClass")

    if name == "" then
        return
    end

    local lines = vim.api.nvim_buf_get_lines(
        0,
        start_line - 1,
        end_line,
        false
    )

    if #lines == 0 then
        return
    end

    local indent = lines[1]:match("^%s*") or ""
    local shift = string.rep(" ", vim.bo.shiftwidth)

    for i, line in ipairs(lines) do
        lines[i] = shift .. line
    end

    table.insert(lines, 1, indent .. "class " .. name)
    table.insert(lines, 2, indent .. "{")
    table.insert(lines, indent .. "}")

    vim.api.nvim_buf_set_lines(
        0,
        start_line - 1,
        end_line,
        false,
        lines
    )
end


function M.wrap_class()
    local start_line = vim.fn.line("'<")
    local end_line = vim.fn.line("'>")

    local name = vim.fn.input("Class name: ", "SampleClass")

    if name == "" then
        return
    end

    local lines = vim.api.nvim_buf_get_lines(
        0,
        start_line - 1,
        end_line,
        false
    )

    if #lines == 0 then
        return
    end

    local indent = lines[1]:match("^%s*") or ""
    local shift = string.rep(" ", vim.bo.shiftwidth)

    for i, line in ipairs(lines) do
        lines[i] = shift .. line
    end

    table.insert(lines, 1, indent .. "class " .. name)
    table.insert(lines, 2, indent .. "{")
    table.insert(lines, indent .. "}")

    vim.api.nvim_buf_set_lines(
        0,
        start_line - 1,
        end_line,
        false,
        lines
    )
end

function M.wrap_class()
    local start_line = vim.fn.line("'<")
    local end_line = vim.fn.line("'>")

    local name = vim.fn.input("Class name: ", "SampleClass")

    if name == "" then
        return
    end

    local lines = vim.api.nvim_buf_get_lines(
        0,
        start_line - 1,
        end_line,
        false
    )

    if #lines == 0 then
        return
    end

    local indent = lines[1]:match("^%s*") or ""
    local shift = string.rep(" ", vim.bo.shiftwidth)

    for i, line in ipairs(lines) do
        lines[i] = shift .. line
    end

    table.insert(lines, 1, indent .. "class " .. name)
    table.insert(lines, 2, indent .. "{")
    table.insert(lines, indent .. "}")

    vim.api.nvim_buf_set_lines(
        0,
        start_line - 1,
        end_line,
        false,
        lines
    )
end

function M.unwrap()
    local start_line = vim.fn.line("'<")
    local end_line = vim.fn.line("'>")

    local lines = vim.api.nvim_buf_get_lines(
        0,
        start_line - 1,
        end_line,
        false
    )

    -- Remove:
    -- if (...)
    -- {
    table.remove(lines, 1)
    table.remove(lines, 1)

    -- Remove closing }
    table.remove(lines, #lines)

    -- Put the contents back first
    vim.api.nvim_buf_set_lines(
        0,
        start_line - 1,
        end_line,
        false,
        lines
    )

    -- Shift the entire remaining block left exactly one level
    local new_end = start_line + #lines - 1

    vim.cmd(
        start_line .. "," .. new_end .. "normal! <<"
    )
end

-- Wrap if statement
vim.keymap.set("x", "<leader>i", function()
    vim.cmd("normal! \27")
    M.if_statement()
end, { desc = "Wrap selection in if statement" })

-- Wrap for loops
vim.keymap.set("x", "<leader>f", function()
    vim.cmd("normal! \27")
    M.for_loop()
end, { desc = "Wrap selection in for loop" })

-- Wrap classes
vim.keymap.set("x", "<leader>c", function()
    vim.cmd("normal! \27")
    M.wrap_class()
end, { desc = "Wrap selection in class" })

-- Unwrap
vim.keymap.set("x", "<leader>u", function()
    vim.cmd("normal! \27")
    M.unwrap()
end, { desc = "Unwrap selection" })

return M
