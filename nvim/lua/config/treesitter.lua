local parsers = {
    "c",
    "python",
    "lua",
    "vim",
    "vimdoc",
    "query",
    "markdown",
    "markdown_inline",
    "bash",
    "json",
    "sql",
}

require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)

        if lang then
            pcall(vim.treesitter.start, args.buf, lang)
        end
    end,
})
