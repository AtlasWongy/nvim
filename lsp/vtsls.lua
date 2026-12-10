return {
    cmd = { "vtsls.cmd", "--stdio" },

    filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
    },

    root_markers = {
        "package.json",
        "jsconfig.json",
        "tsconfig.json",
        ".git",
    },

    settings = {
        typescript = {
            suggest = {
                completeFunctionCalls = true,
            },
        },

        javascript = {
            suggest = {
                completeFunctionCalls = true,
            },
        },
    },
}
