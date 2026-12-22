vim.pack.add({
    { src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("1.*") },
    { src = "https://github.com/rafamadriz/friendly-snippets" },
})

require("blink.cmp").setup({
    enabled = function()
        return vim.bo.filetype ~= "minifiles"
            and vim.bo.buftype ~= "prompt"
            and vim.b.completion ~= false
    end,
    keymap = {
        preset = "super-tab",
    },
    appearance = {
        nerd_font_variant = "mono",
    },
    completion = {
        documentation = {
            auto_show = true,
        },
        menu = {
            draw = {
                columns = {
                    { "kind_icon" },
                    { "label", "label_description", gap = 1 },
                    { "source_name" },
                },
                components = {
                    label = {
                        width = { max = 40 },
                    },
                    label_description = {
                        width = { max = 30 },
                    },
                },
            },
        },
    },
    sources = {
        default = {
            "lsp",
            "path",
            "snippets",
            "buffer",
        },
        providers = {
            snippets = {
                opts = {
                    search_paths = {
                        vim.fn.stdpath("config") .. "/snippets",
                    },
                },
            },
        },
    },
    fuzzy = {
        implementation = "prefer_rust_with_warning",
    },
})
