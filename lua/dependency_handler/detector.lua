local M = {}

function M.is_installed(dependency)
    return vim.fn.executable(dependency.executable) == 1
end

return M
