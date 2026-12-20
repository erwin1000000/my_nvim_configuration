local lint = require("lint")

lint.linters_by_ft = {
  python = { "flake8", "mypy" },
}

local group = vim.api.nvim_create_augroup("nvim-lint", { clear = true })

-- all linters (flake8 + mypy) when opening and saving a file
vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
  group = group,
  callback = function()
    lint.try_lint()
  end,
})

-- only the fast one while you're editing
vim.api.nvim_create_autocmd("InsertLeave", {
  group = group,
  callback = function()
    if vim.bo.filetype == "python" then
      lint.try_lint("flake8")
    end
  end,
})
