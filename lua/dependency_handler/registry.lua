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
                install_method = "package_manager",
                packages = {
                    pacman = "tree-sitter-cli",
                }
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
                install_method = "uv",
            },
            {
                name = "ty",
                executable = "ty",
                requires = { "uv" },
                install_method = "uv",
            }
        },
    },
}

return M
