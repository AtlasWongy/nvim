-- Navigate between windows
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Open Dependency Handler
vim.api.nvim_create_user_command("Dependencies", function()
    require("dependency_handler.ui").open()
end, {})

vim.keymap.set("n", "<leader>dm", function()
    require("dependency_handler.ui").open()
end, { desc = "Open Dependency Manager" })
