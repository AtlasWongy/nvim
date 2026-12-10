local function select_textobject(target_capture)
    local parser = vim.treesitter.get_parser(0, "c")
    local tree = parser:parse()[1]
    local root = tree:root()

    local query = vim.treesitter.query.get("c", "textobjects")

    local cursor = vim.api.nvim_win_get_cursor(0)
    local cursor_row = cursor[1] - 1
    local cursor_col = cursor[2]

    for id, node in query:iter_captures(root, 0) do
        local capture = query.captures[id]
        print("FOUND:", capture)

        if capture == target_capture then
            local sr, sc, er, ec = node:range()

            local after_start =
                cursor_row > sr or
                (cursor_row == sr and cursor_col >= sc)

            local before_end =
                cursor_row < er or
                (cursor_row == er and cursor_col < ec)

            if after_start and before_end then

                if target_capture == "function.inner" then
                    if sr == er then
                        sc = sc + 1
                        ec = ec - 1
                    else
                        sr = sr + 1
                        sc = 0

                        er = er - 1
                        local line = vim.api.nvim_buf_get_lines(0, er, er + 1, false)[1]
                        ec = #line
                    end
                end

                vim.api.nvim_buf_set_mark(0, "<", sr + 1, sc, {})
                vim.api.nvim_buf_set_mark(0, ">", er + 1, ec - 1, {})

                vim.cmd("normal! gv")
                break
            end
        end
    end
end

-- Sementic textobject keymapping

-- Around Function Key Mapping
vim.keymap.set({ "x", "o" }, "af", function()
    select_textobject("function.outer")
end)

-- In Function Key Mapping
vim.keymap.set({ "x", "o" }, "if", function()
    select_textobject("function.inner")
end)
