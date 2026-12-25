local confirmation = require("dependency_handler.confirmation")

local M = {}

local function detect_package_manager()
    if vim.fn.executable("pacman") == 1 then
        return "pacman"
    end

    return nil
end

local function run_terminal(cmd, on_exit)
    local buf = vim.api.nvim_create_buf(false, true)

    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.8)

    vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
        border = "rounded",
        style = "minimal",
        title = "Installing Dependency",
        title_pos = "center",
        zindex = 60,
    })

    local job = vim.fn.jobstart(cmd, {
        term = true,
        on_exit = function(_, exit_code)
            vim.schedule(function()
                on_exit(exit_code)
            end)
        end,
    })

    if job <= 0 then
        vim.notify(
            "Failed to start installation",
            vim.log.levels.ERROR
        )
        return
    end

    vim.cmd("startinsert")
end

function M.install_package(dependency)
    local manager = detect_package_manager()

    if not manager then
        vim.notify(
            "No supported package manager found",
            vim.log.levels.ERROR
        )
        return
    end

    local package = dependency.packages
        and dependency.packages[manager]

    if not package then
        vim.notify(
            "No package configured for " .. manager,
            vim.log.levels.ERROR
        )
        return
    end

    local cmd

    if manager == "pacman" then
        cmd = {
            "sudo",
            "pacman",
            "-S",
            "--needed",
            package,
        }
    end

    run_terminal(cmd, function(exit_code)
        if exit_code == 0 then
            vim.notify(dependency.name .. " installed successfully")
        else
            vim.notify(
                dependency.name .. " installation failed",
                vim.log.levels.ERROR
            )
        end
    end)
end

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

function M.install(dependency)
    if dependency.install_method == "uv" then
        M.install_uv_tool(dependency.executable)

    elseif dependency.install_method == "package_manager" then
        M.install_package(dependency)

    else
        vim.notify(
            "No installer configured for " .. dependency.name,
            vim.log.levels.WARN
        )
    end
end

return M
