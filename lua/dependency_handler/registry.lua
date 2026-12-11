local installer = require("dependency_handler.installer")

local M = {
    {
        name = "Treesitter",
        dependencies = {
            {
                name = "clang",
                executable = "clang",
            },
            {
                name = "tree-sitter-cli",
                executable = "tree-sitter",
                minimum_version = "0.26.1",
            },
        },
    },
    {
        name = "Language Server",
        dependencies = {
            {
                name = "C",
                executable = "clangd",
            },
            {
                name = "Dart",
                executable = "dart",
            },
            {
                name = "ruff",
                executable = "ruff",
                requires = { "uv" },
            },
            {
                name = "ty",
                executable = "ty",
                requires = { "uv" }
            }
        },
    },
}

return M
