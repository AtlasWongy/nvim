vim.pack.add({
    "https://github.com/nvim-telescope/telescope.nvim"
})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fu", function()
    require("telescope.builtin").find_files({
        cwd = "..",
    })
end, {
    desc = "Telescope find files in parent directory"
})
