local registry = require("dependency_handler.registry")
local detector = require("dependency_handler.detector")
local installer = require("dependency_handler.installer")

local M = {}
local ns = vim.api.nvim_create_namespace("dependency_handler")

local function generate_lines(width)
    local lines = {}
    local row_mapping = {}

    for _,category in ipairs(registry) do
        table.insert(lines, category.name)

        for _,dependency in ipairs(category.dependencies) do
            local installed = detector.is_installed(dependency)
            local status = installed and "[OK]" or "[MISSING]"

            local label = "  •  " .. dependency.name

            local spacing = width
                - vim.fn.strdisplaywidth(label)
                - vim.fn.strdisplaywidth(status)
                - 2

            table.insert(lines,
                label
                .. string.rep(" ", math.max(1, spacing))
                .. status
            )
            row_mapping[#lines] = dependency
        end

        table.insert(lines, "")
    end

    return lines, row_mapping
end

local function apply_highlights(buf)
    vim.api.nvim_set_hl(0, "DependencyCategory", {
        fg = "#7FBBB3",
        bold = true,
    })

    vim.api.nvim_set_hl(0, "DependencyInstalled", {
        fg = "#A7C080",
    })

    vim.api.nvim_set_hl(0, "DependencyMissing", {
        fg = "#E67E80",
    })

    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)

    for i, line in ipairs(lines) do
        local start_col, end_col = line:find("%[OK%]")
        local hl_group = "DependencyInstalled"

        if not start_col then
            start_col, end_col = line:find("%[MISSING%]")
            hl_group = "DependencyMissing"
        end

        if start_col then
            vim.api.nvim_buf_set_extmark(buf, ns, i - 1, start_col - 1, {
                end_col = end_col,
                hl_group = hl_group,
            })
        elseif line ~= "" then
            vim.api.nvim_buf_set_extmark(buf, ns, i - 1, 0, {
                end_col = #line,
                hl_group = "DependencyCategory",
            })
        end
        
    end

end

local function select_dependency(win, row, dependency)
    local start_col = #"  •  " 

    vim.api.nvim_win_set_cursor(win, { row, start_col })
end

function M.open()
    local width = math.floor(vim.o.columns * 0.7)
    local height = math.floor(vim.o.lines * 0.7)

    local buf = vim.api.nvim_create_buf(false, true)

    local lines, row_mapping = generate_lines(width)

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
    
    apply_highlights(buf)

    vim.bo[buf].modifiable = false

    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
        style = "minimal",
        border = "rounded",
        title = "Dependency Manager",
        title_pos = "center",
    })

    vim.keymap.set("n", "q", function() 
        vim.api.nvim_win_close(0, true)
    end, { buffer = buf })

    vim.keymap.set("n", "<CR>", function()
        local row = vim.api.nvim_win_get_cursor(0)[1]
        local dependency = row_mapping[row]

        if not dependency then
            return
        end

        if detector.is_installed(dependency) then
            vim.notify(
                dependency.name .. "is already installed",
                vim.log.levels.INFO
            )
            return
        end

        installer.install(dependency)
    end, { buffer = buf })

    for row = 1, #lines do
        local dependency = row_mapping[row]

        if dependency then
            select_dependency(win, row)
            break
        end
    end
end

return M
