local telescope = require("telescope")
local builtin = require("telescope.builtin")

telescope.setup({
    defaults = {
        sorting_strategy = "ascending",
        layout_config = {
            prompt_position = "top",
        },
    },
})

vim.keymap.set("n", "<leader>ff", builtin.find_files, {
    desc = "Find files",
})

vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
    desc = "Search text in files",
})

vim.keymap.set("n", "<leader>fb", builtin.buffers, {
    desc = "Find buffers",
})

vim.keymap.set("n", "<leader>fh", builtin.help_tags, {
    desc = "Search help",
})



vim.keymap.set("n", "<leader>fd", builtin.current_buffer_fuzzy_find, {
    desc = "Search in current file",
})

vim.keymap.set("n", "<leader>fD", function()
    builtin.live_grep({
        search_dirs = { vim.fn.expand("%:p") },
        prompt_title = "Grep in current file",
    })
end, {
    desc = "Grep in current file",
})
