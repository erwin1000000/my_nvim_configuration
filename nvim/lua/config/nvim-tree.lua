require("nvim-tree").setup({
    view = {
        side = "left",
        width = 30,
    },

    renderer = {
        group_empty = true,
    },

    filters = {
        dotfiles = false,
    },
})

vim.keymap.set("n", "<leader>e", "<CMD>NvimTreeToggle<CR>", {
    desc = "Toggle file explorer",
})
