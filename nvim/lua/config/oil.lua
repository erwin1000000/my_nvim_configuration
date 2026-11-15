require("oil").setup({
    default_file_explorer = false,

    columns = {
        "icon",
    },

    view_options = {
        show_hidden = true,
    },

    float = {
        padding = 2,
        max_width = 60,
        max_height = 20,
        border = "rounded",
    },
})

-- Toggle Oil floating window with <leader>o
vim.keymap.set("n", "<leader>o", function()
    require("oil").toggle_float()
end, {
    desc = "Toggle Oil",
})
