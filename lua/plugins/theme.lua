return {
    "ellisonleao/gruvbox.nvim",
    config = function()
        local gruvbox = require('gruvbox')
        gruvbox.setup({
            terminal_colors = true,
            undercurl = true,
            underline = false,
            bold = true,
            italic = {
                strings = false,
                emphasis = false,
                comments = false,
                operators = false,
                folds = false,
            },
            strikethrough = false,
            invert_selection = false,
            invert_signs = false,
            invert_tabline = false,
            inverse = true,
            contrast = "hard",
            palette_overrides = {},
            overrides = {
                CursorLine = { underline = true, bg = "NONE" },
                CursorLineNr = { underline = true, bg = "NONE" },
                SignColumn = { bg = "NONE" },
                LineNr = { bg = "NONE" },
                FloatBorder = { bg = "NONE" },
            },
            dim_inactive = false,
            transparent_mode = false,
        })

        vim.o.background = "light"
        vim.cmd([[colorscheme gruvbox]])
    end
}

