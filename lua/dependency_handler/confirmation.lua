local M = {}

function M.open(message, on_confirm)
    local width = 40
    local height = 5

    local buf = vim.api.nvim_create_buf(false, true)

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, {
        "",
        "  " .. message,
        "",
        "        [Yes]        [N]o",
        "",
    })

    vim.bo[buf].modifiable = false
    vim.bo[buf].bufhidden = "wipe"

    local original_cursor = vim.o.guicursor

    local hl = vim.api.nvim_get_hl(0, {
        name = "NormalFloat",
        link = false,
    })

    vim.api.nvim_set_hl(0, "DependencyHiddenCursor", {
        fg = hl.bg,
        bg = hl.bg,
        blend = 100,
    })

    vim.o.guicursor = "a:DependencyHiddenCursor"

    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
        style = "minimal",
        border = "rounded",
        title = " Confirmation ",
        title_pos = "center",
        zindex = 100,
    })

    vim.api.nvim_create_autocmd("WinClosed", {
        pattern = tostring(win),
        once = true,
        callback = function()
            vim.o.guicursor = original_cursor
        end
    })

    vim.keymap.set("n", "y", function()
        vim.api.nvim_win_close(win, true)
        on_confirm()
    end, { buffer = buf })
    
    for _, key in ipairs({ "n", "q", "<Esc>" }) do
        vim.keymap.set("n", key, function()
            vim.api.nvim_win_close(win, true)
        end, { buffer = buf })
    end

end

return M
