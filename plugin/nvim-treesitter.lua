vim.pack.add({
    "https://github.com/nvim-treesitter/nvim-treesitter"
})

-- Install the language parsers you need
require("nvim-treesitter").install({ 
    "c", "lua", "javascript", "dart", "gdscript", "typescript" 
})

-- Start treesitter when the filetype is detected
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "javascript", "dart", "gdscript", "typescript" },
    callback = function()
        vim.treesitter.start()
    end,
})

-- A C compiler is required for nvim-treesitter
-- Use the command :echo executable('cl') to see if there is a C compiler on PATH
-- Use the command :echo executable('clang') for Linux
