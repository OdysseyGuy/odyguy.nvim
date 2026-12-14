return {
    'nvim-tree/nvim-tree.lua',
    dependencies = {
        'nvim-tree/nvim-web-devicons'
    },
    config = function()
        require("nvim-tree").setup({
            sort = {
                sorter = "case_sensitive",
            },
            view = {
                width = 30,
            },
            renderer = {
                group_empty = true,
            },
            filters = {
                dotfiles = true,
                git_ignored = false
            },
        })

        local function open_nvim_tree(data)
            if vim.fn.isdirectory(data.file) == 1 then
                require("nvim-tree.api").tree.open()
            end
        end
        vim.api.nvim_create_autocmd("VimEnter", { callback = open_nvim_tree })
        
        vim.keymap.set('n', '<leader>fv', ":NvimTreeToggle<CR>", { desc = "Open Explorer" })
    end
}
