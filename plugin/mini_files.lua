vim.pack.add({
    "https://github.com/nvim-mini/mini.files"
})

require("mini.files").setup({
    windows = {
        preview = true,
        width_focus = 30,
        width_nofocus = 20,
        width_preview = 50,
    }
})

vim.keymap.set("n", "<leader>mf", function()
    MiniFiles.open(vim.api.nvim_buf_get_name(0))
end, { desc = "Open file explorer" })
