local confirmation = require("dependency_handler.confirmation")

local M = {}

-- Only for linux
local function install_uv(on_success)
    vim.notify("Installing uv...")

    vim.system({
        "sh",
        "-c",
        "curl -LsSf https://astral.sh/uv/install.sh | sh",
    }, { text = true }, function(result)
        vim.schedule(function()
            if result.code ~= 0 then
                vim.notify(
                    "uv installation failed: \n" .. (result.stderr or ""),
                    vim.log.levels.ERROR
                )
                return
            end
            
            local bin_path = vim.fn.expand("~/.local/bin")
            vim.env.PATH = bin_path .. ":" .. vim.env.PATH

            if vim.fn.executable("uv") ~= 1 then
                vim.notify(
                    "Cannot locate uv",
                    vim.log.levels.ERROR
                )
                return
            end

            vim.notify("uv installed successfully")
            on_success()
        end)
    end)
end

function M.ensure_uv(on_ready)
    if vim.fn.executable("uv") == 1 then
        on_ready()
        return true
    end

    confirmation.open("Install uv first?", function()
        install_uv(on_ready) 
    end)
end

function M.install_uv_tool(tool)
    if vim.fn.executable(tool) == 1 then
        vim.notify(tool .. " is already installed")
        return
    end

    M.ensure_uv(function()
        vim.notify("Installing " .. tool .. "...")

        vim.system({
            "uv", "tool", "install", tool,
        }, { text = true }, function(result)
            vim.schedule(function()
                if result.code ~= 0 then
                    vim.notify(
                        result.stderr or "Installation failed",
                        vim.log.levels.ERROR
                    )
                    return
                end

                vim.notify(tool .. " installed successfully")
            end)
        end)
    end)
end

return M
