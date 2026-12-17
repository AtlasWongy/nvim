local ADDRESS = "127.0.0.1:7777"
local LOCK_PATH = vim.fn.stdpath("cache") .. "/godot_launcher.lock"
local LOCK_TIMEOUT = 30
local file = arg[1]

if not file then
    error("No file provided")
end

local function is_neovim_running()
    local result = vim.system({
        "nvim",
        "--server", ADDRESS,
        "--remote-expr", "1"
    }):wait()

    return result.code == 0
end

local function launch_neovim(file)
    local project_path = vim.fs.root(file, "project.godot")

    if not project_path then
        error("Godot project root not found")
    end

    local cmd

    if vim.fn.has("win32") == 1 then
        cmd = {
            "cmd.exe", "/c",
            "wt.exe",
            "-d", project_path,
            "powershell.exe",
            "-NoLogo",
            "-NoExit",
            "-Command",
            "nvim --listen " .. ADDRESS .. " '" .. file .. "'"
        }
    elseif vim.fn.has("linux") == 1 then
        cmd = {
            "foot",
            "--working-directory=" .. project_path,
            "nvim", "--listen", ADDRESS, file
        }
    else
        error("Unsupported operating system")
    end

    local job = vim.fn.jobstart(cmd, {
        detach = true
    })

    if job <= 0 then
        error("Failed to launch Neovim")
    end
end

local function open_file(file)
    local expression = "execute('edit ' . fnameescape("
        .. "'" .. file:gsub("'", "''") .. "'))"

    local result = vim.system({
        "nvim",
        "--server", ADDRESS,
        "--remote-expr", expression
    }):wait()

    if result.code ~= 0 then
        error("Failed to open file: " .. file)
    end
end

local function acquire_lock()
    local fd = vim.uv.fs_open(LOCK_PATH, "wx", 384)

    if not fd then
        return false
    end

    vim.uv.fs_close(fd)
    return true
end

local function release_lock()
    vim.uv.fs_unlink(LOCK_PATH)
end

local function is_lock_stale()
    local stat = vim.uv.fs_stat(LOCK_PATH)

    if not stat then
        return false
    end

    local age = os.time() - stat.mtime.sec

    return age > LOCK_TIMEOUT
end

if is_neovim_running() then
    open_file(file)
    return
end

if acquire_lock() then
    local ok, err = pcall(function()
        if is_neovim_running() then
            open_file(file)
            return
        end

        launch_neovim(file)

        if not vim.wait(10000, is_neovim_running, 100) then
            error("Neovim startup timed out")
        end
    end)

    release_lock()

    if not ok then
        error(err)
    end
else
    if is_lock_stale() then
        error("Stale startup lock detected: " .. LOCK_PATH)
    end

    if vim.wait(10000, is_neovim_running, 100) then
        open_file(file)
    else
        error("Timed out waiting for Neovim")
    end
end
