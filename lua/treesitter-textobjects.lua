local M = {}

function M.select(target_capture)
    local parser = vim.treesitter.get_parser(0, nil, {
        error = false,
    })

    if not parser then
        return
    end

    local lang = parser:lang()
    local tree = parser:parse()[1]
    local root = tree:root()

    local query = vim.treesitter.query.get(lang, "textobjects")

    if not query then
        return
    end 
    
    local cursor = vim.api.nvim_win_get_cursor(0)
    local cursor_row = cursor[1] - 1
    local cursor_col = cursor[2]

    for id, node, metadata in query:iter_captures(root, 0) do
        local capture = query.captures[id]

        if capture == target_capture then
            local range = vim.treesitter.get_range(
                node,
                0,
                metadata[id]
            )

            local sr, sc = range[1], range[2]
            local er, ec = range[4], range[5]

            local after_start =
                cursor_row > sr or
                (cursor_row == sr and cursor_col >= sc)

            local before_end =
                cursor_row < er or
                (cursor_row == er and cursor_col < ec)

            if after_start and before_end then

                vim.api.nvim_buf_set_mark(0, "<", sr + 1, sc, {})
                vim.api.nvim_buf_set_mark(0, ">", er + 1, ec - 1, {})

                vim.cmd("normal! gv")

                break
            end
        end
    end
end


-- Semantic textobject keymappings

-- Around Function
vim.keymap.set({ "x", "o" }, "af", function()
    M.select("function.outer")
end)

-- Inside Function
vim.keymap.set({ "x", "o" }, "if", function()
    M.select("function.inner")
end)

return M
