return {
    { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
    {
        "junegunn/vim-easy-align",
        name = "vim-easy-align",
        config = function()
            vim.api.nvim_set_keymap("x", "ga", "<Plug>(EasyAlign)", {})
            vim.api.nvim_set_keymap("n", "ga", "<Plug>(EasyAlign)", {})
        end,
    },
}
