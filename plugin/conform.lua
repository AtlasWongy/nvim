vim.pack.add { "https://github.com/stevearc/conform.nvim" }

require("conform").setup({
    formatters_by_ft = {
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        html = { "prettier" },
        css = { "prettier" },
    },
})

vim.keymap.set("n", "<leader>f", function()
    require("conform").format({
        async = true,
        lsp_format = "fallback",
    })
end, { desc = "Format buffer" })
