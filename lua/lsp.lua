-- LSP keymaps
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local opts = { buffer = args.buf }
        
        -- LSP
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gd", function()
            vim.cmd("vsplit")
            vim.lsp.buf.definition()
        end, opts) 
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

        -- Diagnostics
        vim.keymap.set("n", "[d", function() 
            vim.diagnostic.jump({ count = -1 })
        end, opts)
        vim.keymap.set("n", "]d", function() 
            vim.diagnostic.jump({ count = 1 })
        end, opts)
        vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)

    end,
})

vim.lsp.enable({
    "clangd",
    "vtsls",
    "dart",
    "ruff",
    "ty",
    "gdscript"
})
